
#include "GMPlayFabParty_native.h"

using namespace gm::wire;
using namespace gm_structs;

#if !defined(_WIN32) && __has_include(<PartyPal.h>)
#include <PartyPal.h>   // SAL annotations and types the Party headers expect outside Windows (macOS, iOS, Linux)
#endif
#include <Party.h>     // the macOS SDK's PartyImpl.h does not include it itself (Windows' does)
#include <Party_c.h>
#include <PartyImpl.h>

#include <algorithm>
#include <atomic>
#include <chrono>
#include <mutex>
#include <thread>
#include <cstdint>
#include <cstring>
#include <deque>
#include <map>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

using namespace Party;

namespace
{
PartyNetwork* g_network = nullptr;
PartyLocalEndpoint* g_local_endpoint = nullptr;
PartyLocalChatControl* g_local_chat_control = nullptr;
PartyLocalUser* g_local_user = nullptr;
PartyInvitation* g_invitation = nullptr;

std::map<std::string, PartyChatControl*> g_chat_controls;
bool g_initialized = false;
PartyError g_last_error = c_partyErrorSuccess;

struct QueuedEndpoint
{
    std::uint16_t uid = 0;
    std::string entity_id;
};

struct QueuedMessage
{
    std::vector<std::uint8_t> data;
    std::uint16_t sender_uid = 0;
    std::string sender_entity_id;
    std::int32_t options = 0;
    std::vector<QueuedEndpoint> receivers;
};

std::deque<QueuedMessage> g_received_messages;

gm::wire::GMFunction g_callback_regions_changed = nullptr;
gm::wire::GMFunction g_callback_destroy_local_user_completed = nullptr;
gm::wire::GMFunction g_callback_create_new_network = nullptr;
gm::wire::GMFunction g_callback_connect_to_network_completed = nullptr;
gm::wire::GMFunction g_callback_create_endpoint_completed = nullptr;
gm::wire::GMFunction g_callback_endpoint_created = nullptr;
gm::wire::GMFunction g_callback_endpoint_destroyed = nullptr;
gm::wire::GMFunction g_callback_chat_text_received = nullptr;
gm::wire::GMFunction g_callback_authenticate_local_user_completed = nullptr;
gm::wire::GMFunction g_callback_local_user_removed = nullptr;
gm::wire::GMFunction g_callback_leave_network_completed = nullptr;
gm::wire::GMFunction g_callback_network_destroyed = nullptr;
gm::wire::GMFunction g_callback_network_configuration_made_available = nullptr;
gm::wire::GMFunction g_callback_remote_device_created = nullptr;
gm::wire::GMFunction g_callback_remote_device_joined_network = nullptr;
gm::wire::GMFunction g_callback_remote_device_destroyed = nullptr;
gm::wire::GMFunction g_callback_remote_device_left_network = nullptr;
gm::wire::GMFunction g_callback_chat_control_joined_network = nullptr;
gm::wire::GMFunction g_callback_chat_control_left_network = nullptr;
gm::wire::GMFunction g_callback_chat_control_destroyed = nullptr;
gm::wire::GMFunction g_callback_chat_control_created = nullptr;
gm::wire::GMFunction g_callback_connect_chat_control_completed = nullptr;
gm::wire::GMFunction g_callback_create_chat_control_completed = nullptr;
gm::wire::GMFunction g_callback_local_chat_audio_input_changed = nullptr;
gm::wire::GMFunction g_callback_set_chat_audio_input_completed = nullptr;
gm::wire::GMFunction g_callback_set_chat_audio_output_completed = nullptr;
gm::wire::GMFunction g_callback_local_chat_audio_output_changed = nullptr;
gm::wire::GMFunction g_callback_voice_chat_transcription_received = nullptr;
gm::wire::GMFunction g_callback_set_transcription_options_completed = nullptr;
gm::wire::GMFunction g_callback_synthesize_text_to_speech_completed = nullptr;
gm::wire::GMFunction g_callback_set_text_to_speech_profile_completed = nullptr;
gm::wire::GMFunction g_callback_set_language_completed = nullptr;
gm::wire::GMFunction g_callback_invitation_created = nullptr;
gm::wire::GMFunction g_callback_populate_available_text_to_speech_profiles_completed = nullptr;
gm::wire::GMFunction g_callback_unknown_state_change = nullptr;
gm::wire::GMFunction g_callback_endpoint_message_received = nullptr;


// Every exported function and the Party thread hold this lock: Party objects and the globals above are only touched
// under it. GMFunction::call() only queues (delivered next frame on the GML thread), so calling back under it is safe.
std::recursive_mutex g_mutex;
std::thread g_pump_thread;
std::atomic<bool> g_pump_running{false};

// Errors the extension reports itself (spec enum PartyExtensionError); Party SDK errors are positive.
constexpr std::int32_t GMP_NOT_INITIALIZED = -1;
constexpr std::int32_t GMP_NO_LOCAL_USER = -2;
constexpr std::int32_t GMP_NO_CHAT_CONTROL = -3;
constexpr std::int32_t GMP_NO_NETWORK = -4;
constexpr std::int32_t GMP_NO_ENDPOINT = -5;
constexpr std::int32_t GMP_NOT_FOUND = -6;
constexpr std::int32_t GMP_INVALID_ARGUMENT = -7;

bool set_error(PartyError error)
{
    g_last_error = error;
    return PARTY_SUCCEEDED(error);
}

bool fail(std::int32_t code)
{
    g_last_error = static_cast<PartyError>(code);
    return false;
}

const char* extension_error_message(std::int32_t code)
{
    switch (code)
    {
        case GMP_NOT_INITIALIZED: return "PlayFab Party is not initialized (call playfab_party_initialize)";
        case GMP_NO_LOCAL_USER: return "No local user (call playfab_party_create_local_user)";
        case GMP_NO_CHAT_CONTROL: return "No local chat control (call playfab_party_create_local_chat_control)";
        case GMP_NO_NETWORK: return "Not in a network (create or connect to one first)";
        case GMP_NO_ENDPOINT: return "No local endpoint (call playfab_party_network_create_endpoint)";
        case GMP_NOT_FOUND: return "Not found";
        case GMP_INVALID_ARGUMENT: return "Invalid argument";
        default: return nullptr;
    }
}

std::string error_text(std::int32_t code)
{
    if (code == 0)
        return {};
    if (const char* text = extension_error_message(code))
        return text;
    PartyString message = nullptr;
    PartyManager::GetSingleton().GetErrorMessage(static_cast<PartyError>(code), &message);
    return message ? std::string(message) : std::string();
}

// A PartyString that may be null, as a string_view ("" for null: string_view(nullptr) is undefined behaviour).
std::string_view sv(PartyString value)
{
    return value ? std::string_view(value) : std::string_view();
}

std::string party_string(PartyString value)
{
    return value ? std::string(value) : std::string();
}

PartyChatControl* find_chat_control(std::string_view entity_id)
{
    const auto it = g_chat_controls.find(std::string(entity_id));
    return it == g_chat_controls.end() ? nullptr : it->second;
}

void invoke_callback(
    const gm::wire::GMFunction& callback,
    gm::wire::StructStream& data)
{
    if (callback)
        callback.call(data);
}

// An async call that failed before Party took it: its completion callback still runs once, with success false.
void async_fail(const gm::wire::GMFunction& callback, const char* source)
{
    if (!callback)
        return;
    const std::int32_t code = static_cast<std::int32_t>(g_last_error);
    gm::wire::StructStream data = {};
    data.add("success", false);
    data.add("error", code);
    const std::string message = error_text(code);
    data.add("error_message", std::string_view(message));
    data.add("source", std::string_view(source));
    callback.call(data);
}

gm::wire::DataStream stream_result(gm::wire::StructStream& value)
{
    gm::wire::DataStream result;
    result << value;
    return result;
}

gm::wire::DataStream stream_result(gm::wire::ArrayStream& value)
{
    gm::wire::DataStream result;
    result << value;
    return result;
}

gm::wire::StructStream endpoint_stream(PartyEndpoint* endpoint)
{
    gm::wire::StructStream value;

    if (!endpoint)
        return value;

    std::uint16_t uid = 0;
    endpoint->GetUniqueIdentifier(&uid);
    value.add("uid", static_cast<std::uint32_t>(uid));

    PartyString entity_id = nullptr;
    if (PARTY_SUCCEEDED(endpoint->GetEntityId(&entity_id)))
        value.add("entity_id", sv((entity_id ? entity_id : "")));

    return value;
}

std::vector<std::uint16_t> uids_from_array(
    const gm::wire::GMArrayView& values)
{
    std::vector<std::uint16_t> output;
    output.reserve(values.size());

    for (const auto& item : values)
    {
        double number = 0.0;

        switch (item.kind())
        {
            case gm::wire::GMKind::Int32:
                number = static_cast<double>(item.as<std::int32_t>());
                break;

            case gm::wire::GMKind::Float:
                number = static_cast<double>(item.as<float>());
                break;

            case gm::wire::GMKind::Double:
                number = item.as<double>();
                break;

            default:
                continue;
        }

        if (number >= 0.0 && number <= 65535.0)
            output.push_back(static_cast<std::uint16_t>(number));
    }

    return output;
}

std::vector<std::string> strings_from_array(
    const gm::wire::GMArrayView& values)
{
    std::vector<std::string> output;
    output.reserve(values.size());

    for (const auto& item : values)
    {
        if (item.kind() == gm::wire::GMKind::String ||
            item.kind() == gm::wire::GMKind::Text)
        {
            output.emplace_back(item.as<std::string_view>());
        }
    }

    return output;
}

std::vector<PartyEndpoint*> endpoints_from_uids(
    const std::vector<std::uint32_t>& values)
{
    std::vector<PartyEndpoint*> output;

    if (!g_network)
        return output;

    for (std::uint32_t uid : values)
    {
        PartyEndpoint* endpoint = nullptr;
        const PartyError error =
            g_network->FindEndpointByUniqueIdentifier(static_cast<std::uint16_t>(uid), &endpoint);

        if (PARTY_SUCCEEDED(error) && endpoint)
            output.push_back(endpoint);
        else
            g_last_error = error;
    }

    return output;
}

template<typename Configuration>
void fill_audio_configuration(
    const gm_structs::PartyAudioFormatConfiguration& input,
    PartyAudioFormat& format,
    Configuration& configuration)
{
    format.samplesPerSecond = input.samples_per_second;
    format.channelMask = input.channel_mask;
    format.channelCount = input.channel_count;
    format.bitsPerSample = input.bits_per_sample;
    format.sampleType =
        static_cast<Party::PartyAudioSampleType>(
            static_cast<std::int32_t>(input.sample_type)
        );
    format.interleaved = input.interleaved;

    configuration.format = &format;
    configuration.maxTotalAudioBufferSizeInMilliseconds =
        input.max_total_audio_buffer_size_in_milliseconds;
}

void clear_callbacks()
{
    g_callback_regions_changed = nullptr;
    g_callback_destroy_local_user_completed = nullptr;
    g_callback_create_new_network = nullptr;
    g_callback_connect_to_network_completed = nullptr;
    g_callback_create_endpoint_completed = nullptr;
    g_callback_endpoint_created = nullptr;
    g_callback_endpoint_destroyed = nullptr;
    g_callback_chat_text_received = nullptr;
    g_callback_authenticate_local_user_completed = nullptr;
    g_callback_local_user_removed = nullptr;
    g_callback_leave_network_completed = nullptr;
    g_callback_network_destroyed = nullptr;
    g_callback_network_configuration_made_available = nullptr;
    g_callback_remote_device_created = nullptr;
    g_callback_remote_device_joined_network = nullptr;
    g_callback_remote_device_destroyed = nullptr;
    g_callback_remote_device_left_network = nullptr;
    g_callback_chat_control_joined_network = nullptr;
    g_callback_chat_control_left_network = nullptr;
    g_callback_chat_control_destroyed = nullptr;
    g_callback_chat_control_created = nullptr;
    g_callback_connect_chat_control_completed = nullptr;
    g_callback_create_chat_control_completed = nullptr;
    g_callback_local_chat_audio_input_changed = nullptr;
    g_callback_set_chat_audio_input_completed = nullptr;
    g_callback_set_chat_audio_output_completed = nullptr;
    g_callback_local_chat_audio_output_changed = nullptr;
    g_callback_voice_chat_transcription_received = nullptr;
    g_callback_set_transcription_options_completed = nullptr;
    g_callback_synthesize_text_to_speech_completed = nullptr;
    g_callback_set_text_to_speech_profile_completed = nullptr;
    g_callback_set_language_completed = nullptr;
    g_callback_invitation_created = nullptr;
    g_callback_populate_available_text_to_speech_profiles_completed = nullptr;
    g_callback_unknown_state_change = nullptr;
    g_callback_endpoint_message_received = nullptr;
}

} // namespace

// =============================================================================
// Core
// =============================================================================

static std::int32_t impl_last_error()
{
    return static_cast<std::int32_t>(g_last_error);
}

static std::string impl_get_error_message(std::int32_t error)
{
    return error_text(error);
}

static bool pump_once();

// Party's state changes are processed on this thread (every ~10 ms) and reach GML through the callbacks, queued by
// GMFunction::call() to the next frame. GML never has to pump (playfab_party_processing_state_changes is a no-op).
static void pump_loop()
{
    while (g_pump_running.load())
    {
        {
            std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
            if (g_initialized)
                pump_once();
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(10));
    }
}

static void stop_pump()
{
    g_pump_running.store(false);
    if (g_pump_thread.joinable() && g_pump_thread.get_id() != std::this_thread::get_id())
        g_pump_thread.join();
}

bool playfab_party_initialize(std::string_view title_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (g_initialized)
        return true;
    if (title_id.empty())
        return fail(GMP_INVALID_ARGUMENT);

    const std::string title(title_id);
    if (!set_error(PartyManager::GetSingleton().Initialize(title.c_str())))
        return false;

    g_initialized = true;
    if (!g_pump_running.load())
    {
        g_pump_running.store(true);
        g_pump_thread = std::thread(pump_loop);
    }
    return true;
}

static void cleanup_now()
{
    stop_pump();// outside the lock: the thread takes it every round
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (g_initialized)
        PartyManager::GetSingleton().Cleanup();

    g_initialized = false;
    g_network = nullptr;
    g_local_endpoint = nullptr;
    g_local_chat_control = nullptr;
    g_local_user = nullptr;
    g_invitation = nullptr;
    g_chat_controls.clear();
    g_received_messages.clear();
    clear_callbacks();
    g_last_error = c_partyErrorSuccess;
}

void playfab_party_cleanup()
{
    cleanup_now();
}

bool playfab_party_is_initialized()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    return g_initialized;
}

void playfab_party_extension_finish()
{
    cleanup_now();
}

// Older API: GML called this every step. The Party thread does it now; kept so games keep working.
bool playfab_party_processing_state_changes()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized)
        return fail(GMP_NOT_INITIALIZED);
    return true;
}

static std::vector<gm_structs::PartyRegionInfo> impl_get_regions()
{
    std::vector<gm_structs::PartyRegionInfo> output;

    std::uint32_t count = 0;
    const PartyRegion* regions = nullptr;

    if (!set_error(
        PartyManager::GetSingleton().GetRegions(&count, &regions)
    ))
    {
        return output;
    }

    for (std::uint32_t i = 0; i < count; ++i)
    {
        gm_structs::PartyRegionInfo region;
        region.region_name = regions[i].regionName ? regions[i].regionName : "";
        region.round_trip_latency_in_milliseconds = regions[i].roundTripLatencyInMilliseconds;
        output.push_back(region);
    }

    return output;
}

// =============================================================================
// Local user
// =============================================================================

static bool impl_create_local_user(
    std::string_view entity_id,
    std::string_view entity_token)
{
    if (g_local_user)
        return true;

    const std::string id(entity_id);
    const std::string token(entity_token);

    return set_error(
        PartyManager::GetSingleton().CreateLocalUser(
            id.c_str(),
            token.c_str(),
            &g_local_user
        )
    );
}

static std::string impl_local_user_get_entity_id()
{
    if (!g_local_user)
        { fail(GMP_NO_LOCAL_USER); return {}; }

    PartyString value = nullptr;
    return set_error(g_local_user->GetEntityId(&value))
        ? party_string(value)
        : std::string();
}

static bool impl_local_user_update_entity_token(
    std::string_view entity_token)
{
    if (!g_local_user)
        return fail(GMP_NO_LOCAL_USER);

    const std::string token(entity_token);
    return set_error(g_local_user->UpdateEntityToken(token.c_str()));
}

// =============================================================================
// Local chat control
// =============================================================================

static bool impl_create_local_chat_control(std::string_view language_code)
{
    if (!g_local_user)
        return fail(GMP_NO_LOCAL_USER);

    PartyLocalDevice* local_device = nullptr;

    if (!set_error(
        PartyManager::GetSingleton().GetLocalDevice(&local_device)
    ) || !local_device)
    {
        return false;
    }

    const std::string language(language_code);

    return set_error(
        local_device->CreateChatControl(
            g_local_user,
            language.c_str(),
            nullptr,
            &g_local_chat_control
        )
    );
}

static bool impl_destroy_local_chat_control()
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyLocalDevice* local_device = nullptr;

    if (!set_error(
        PartyManager::GetSingleton().GetLocalDevice(&local_device)
    ) || !local_device)
    {
        return false;
    }

    return set_error(
        local_device->DestroyChatControl(
            g_local_chat_control,
            nullptr
        )
    );
}

static std::string impl_local_chat_control_get_entity_id()
{
    if (!g_local_chat_control)
        { fail(GMP_NO_CHAT_CONTROL); return {}; }

    PartyString value = nullptr;

    return set_error(g_local_chat_control->GetEntityId(&value))
        ? party_string(value)
        : std::string();
}

static bool impl_local_chat_control_synthesize_text_to_speech(
    gm_enums::PartySynthesizeTextToSpeechType type,
    std::string_view text)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    const std::string value(text);

    return set_error(
        g_local_chat_control->SynthesizeTextToSpeech(
            static_cast<Party::PartySynthesizeTextToSpeechType>(
                static_cast<std::int32_t>(type)
            ),
            value.c_str(),
            nullptr
        )
    );
}

static bool impl_local_chat_control_set_audio_input(
    gm_enums::PartyAudioDeviceSelectionType selection_type,
    std::string_view device_id)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    const std::string device(device_id);
    const char* device_ptr = device.empty() ? nullptr : device.c_str();

    return set_error(
        g_local_chat_control->SetAudioInput(
            static_cast<Party::PartyAudioDeviceSelectionType>(
                static_cast<std::int32_t>(selection_type)
            ),
            device_ptr,
            nullptr
        )
    );
}

static bool impl_local_chat_control_set_audio_output(
    gm_enums::PartyAudioDeviceSelectionType selection_type,
    std::string_view device_id)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    const std::string device(device_id);
    const char* device_ptr = device.empty() ? nullptr : device.c_str();

    return set_error(
        g_local_chat_control->SetAudioOutput(
            static_cast<Party::PartyAudioDeviceSelectionType>(
                static_cast<std::int32_t>(selection_type)
            ),
            device_ptr,
            nullptr
        )
    );
}

static bool impl_local_chat_control_populate_available_text_to_speech_profiles()
{
    return g_local_chat_control &&
        set_error(
            g_local_chat_control->
                PopulateAvailableTextToSpeechProfiles(nullptr)
        );
}

static bool impl_local_chat_control_set_text_chat_options(
    gm_enums::PartyTextChatOptions options)
{
    return g_local_chat_control &&
        set_error(
            g_local_chat_control->SetTextChatOptions(
                static_cast<Party::PartyTextChatOptions>(
                    static_cast<std::int32_t>(options)
                ),
                nullptr
            )
        );
}

static bool impl_local_chat_control_set_voice_audio_options(
    gm_enums::PartyVoiceAudioOptions options)
{
    return g_local_chat_control &&
        set_error(
            g_local_chat_control->SetVoiceAudioOptions(
                static_cast<Party::PartyVoiceAudioOptions>(
                    static_cast<std::int32_t>(options)
                )
            )
        );
}

static bool impl_local_chat_control_set_language(
    std::string_view language_code)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    const std::string language(language_code);

    return set_error(
        g_local_chat_control->SetLanguage(language.c_str(), nullptr)
    );
}

static bool impl_local_chat_control_set_audio_encoder_bitrate(
    std::uint32_t bitrate)
{
    return g_local_chat_control &&
        set_error(
            g_local_chat_control->SetAudioEncoderBitrate(
                bitrate,
                nullptr
            )
        );
}

static bool impl_local_chat_control_set_incoming_audio_muted(
    std::string_view chat_control_entity_id,
    bool muted)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    return g_local_chat_control && control &&
        set_error(
            g_local_chat_control->SetIncomingAudioMuted(
                control,
                muted
            )
        );
}

static bool impl_local_chat_control_get_incoming_audio_muted(
    std::string_view chat_control_entity_id)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!g_local_chat_control || !control)
        return false;

    PartyBool muted = false;

    return set_error(
        g_local_chat_control->GetIncomingAudioMuted(
            control,
            &muted
        )
    ) && muted;
}

static bool impl_local_chat_control_set_incoming_text_muted(
    std::string_view chat_control_entity_id,
    bool muted)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    return g_local_chat_control && control &&
        set_error(
            g_local_chat_control->SetIncomingTextMuted(
                control,
                muted
            )
        );
}

static bool impl_local_chat_control_get_incoming_text_muted(
    std::string_view chat_control_entity_id)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!g_local_chat_control || !control)
        return false;

    PartyBool muted = false;

    return set_error(
        g_local_chat_control->GetIncomingTextMuted(
            control,
            &muted
        )
    ) && muted;
}

static bool impl_local_chat_control_set_permissions(
    std::string_view chat_control_entity_id,
    gm_enums::PartyChatPermissionOptions options)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    return g_local_chat_control && control &&
        set_error(
            g_local_chat_control->SetPermissions(
                control,
                static_cast<Party::PartyChatPermissionOptions>(
                    static_cast<std::int32_t>(options)
                )
            )
        );
}

static std::int32_t impl_local_chat_control_get_permissions(
    std::string_view chat_control_entity_id)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!g_local_chat_control || !control)
        return 0;

    Party::PartyChatPermissionOptions options{};

    return set_error(
        g_local_chat_control->GetPermissions(control, &options)
    )
        ? static_cast<std::int32_t>(options)
        : 0;
}

static bool impl_local_chat_control_set_audio_input_muted(bool muted)
{
    return g_local_chat_control &&
        set_error(g_local_chat_control->SetAudioInputMuted(muted));
}

static bool impl_local_chat_control_get_audio_input_muted()
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyBool muted = false;

    return set_error(
        g_local_chat_control->GetAudioInputMuted(&muted)
    ) && muted;
}

static bool impl_local_chat_control_set_text_to_speech_profile(
    gm_enums::PartySynthesizeTextToSpeechType type,
    std::string_view profile_identifier)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    const std::string profile(profile_identifier);

    return set_error(
        g_local_chat_control->SetTextToSpeechProfile(
            static_cast<Party::PartySynthesizeTextToSpeechType>(
                static_cast<std::int32_t>(type)
            ),
            profile.c_str(),
            nullptr
        )
    );
}

static bool impl_local_chat_control_set_transcription_options(
    gm_enums::PartyVoiceChatTranscriptionOptions options)
{
    return g_local_chat_control &&
        set_error(
            g_local_chat_control->SetTranscriptionOptions(
                static_cast<Party::PartyVoiceChatTranscriptionOptions>(
                    static_cast<std::int32_t>(options)
                ),
                nullptr
            )
        );
}

static bool impl_local_chat_control_send_text(
    const std::vector<std::string_view>& target_chat_control_entity_ids,
    std::string_view text)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    std::vector<PartyChatControl*> controls;

    for (std::string_view entity_id : target_chat_control_entity_ids)
    {
        if (PartyChatControl* control =
            find_chat_control(entity_id))
        {
            controls.push_back(control);
        }
    }

    const std::string value(text);

    return set_error(
        g_local_chat_control->SendText(
            static_cast<std::uint32_t>(controls.size()),
            controls.empty() ? nullptr : controls.data(),
            value.c_str(),
            0,
            nullptr
        )
    );
}

static bool impl_local_chat_control_configure_audio_manipulation_voice_stream(
    const gm_structs::PartyAudioFormatConfiguration& input)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyAudioFormat format{};
    PartyAudioManipulationSourceStreamConfiguration configuration{};
    fill_audio_configuration(input, format, configuration);

    return set_error(
        g_local_chat_control->
            ConfigureAudioManipulationVoiceStream(
                &configuration,
                nullptr
            )
    );
}

static bool impl_local_chat_control_configure_audio_manipulation_capture_stream(
    const gm_structs::PartyAudioFormatConfiguration& input)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyAudioFormat format{};
    PartyAudioManipulationSinkStreamConfiguration configuration{};
    fill_audio_configuration(input, format, configuration);

    return set_error(
        g_local_chat_control->
            ConfigureAudioManipulationCaptureStream(
                &configuration,
                nullptr
            )
    );
}

static bool impl_local_chat_control_configure_audio_manipulation_render_stream(
    const gm_structs::PartyAudioFormatConfiguration& input)
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyAudioFormat format{};
    PartyAudioManipulationSinkStreamConfiguration configuration{};
    fill_audio_configuration(input, format, configuration);

    return set_error(
        g_local_chat_control->
            ConfigureAudioManipulationRenderStream(
                &configuration,
                nullptr
            )
    );
}

static bool impl_local_chat_control_get_audio_manipulation_voice_stream()
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyAudioManipulationSourceStream* stream = nullptr;

    return set_error(
        g_local_chat_control->
            GetAudioManipulationVoiceStream(&stream)
    ) && stream;
}

static bool impl_local_chat_control_get_audio_manipulation_capture_stream()
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyAudioManipulationSinkStream* stream = nullptr;

    return set_error(
        g_local_chat_control->
            GetAudioManipulationCaptureStream(&stream)
    ) && stream;
}

static bool impl_local_chat_control_get_audio_manipulation_render_stream()
{
    if (!g_local_chat_control)
        return fail(GMP_NO_CHAT_CONTROL);

    PartyAudioManipulationSinkStream* stream = nullptr;

    return set_error(
        g_local_chat_control->
            GetAudioManipulationRenderStream(&stream)
    ) && stream;
}

static gm_structs::PartyAudioDeviceSelection impl_local_chat_control_get_audio_input()
{
    gm_structs::PartyAudioDeviceSelection output{};

    if (!g_local_chat_control)
        return output;

    Party::PartyAudioDeviceSelectionType selection_type{};
    PartyString selection_context = nullptr;
    PartyString device_id = nullptr;

    if (set_error(
        g_local_chat_control->GetAudioInput(
            &selection_type,
            &selection_context,
            &device_id
        )
    ))
    {
        output.selection_type = static_cast<gm_enums::PartyAudioDeviceSelectionType>(
            static_cast<std::int32_t>(selection_type)
        );
        output.selection_context = selection_context ? selection_context : "";
        output.device_id = device_id ? device_id : "";
    }

    return output;
}

static gm_structs::PartyAudioDeviceSelection impl_local_chat_control_get_audio_output()
{
    gm_structs::PartyAudioDeviceSelection output{};

    if (!g_local_chat_control)
        return output;

    Party::PartyAudioDeviceSelectionType selection_type{};
    PartyString selection_context = nullptr;
    PartyString device_id = nullptr;

    if (set_error(
        g_local_chat_control->GetAudioOutput(
            &selection_type,
            &selection_context,
            &device_id
        )
    ))
    {
        output.selection_type = static_cast<gm_enums::PartyAudioDeviceSelectionType>(
            static_cast<std::int32_t>(selection_type)
        );
        output.selection_context = selection_context ? selection_context : "";
        output.device_id = device_id ? device_id : "";
    }

    return output;
}

static bool impl_local_chat_control_set_audio_render_volume(
    std::string_view chat_control_entity_id,
    double volume)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    return g_local_chat_control && control &&
        set_error(
            g_local_chat_control->SetAudioRenderVolume(
                control,
                static_cast<float>(volume)
            )
        );
}

static double impl_local_chat_control_get_audio_render_volume(
    std::string_view chat_control_entity_id)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!g_local_chat_control || !control)
        return 0.0;

    float volume = 0.0f;

    return set_error(
        g_local_chat_control->GetAudioRenderVolume(
            control,
            &volume
        )
    )
        ? static_cast<double>(volume)
        : 0.0;
}

static std::uint32_t impl_local_chat_control_get_available_text_to_speech_profiles_count()
{
    if (!g_local_chat_control)
        return 0;

    std::uint32_t profile_count = 0;
    PartyTextToSpeechProfileArray profiles = nullptr;

    return set_error(
        g_local_chat_control->GetAvailableTextToSpeechProfiles(
            &profile_count,
            &profiles
        )
    )
        ? profile_count
        : 0;
}

static gm_structs::PartyTextToSpeechProfileInfo impl_local_chat_control_get_available_text_to_speech_profiles(
    std::uint32_t index)
{
    gm_structs::PartyTextToSpeechProfileInfo output{};

    if (!g_local_chat_control)
        return output;

    std::uint32_t profile_count = 0;
    PartyTextToSpeechProfileArray profiles = nullptr;

    if (!set_error(
        g_local_chat_control->GetAvailableTextToSpeechProfiles(
            &profile_count,
            &profiles
        )
    ) || index >= profile_count)
    {
        return output;
    }

    Party::PartyGender gender{};
    PartyString identifier = nullptr;
    PartyString language_code = nullptr;
    PartyString name = nullptr;

    profiles[index]->GetGender(&gender);
    profiles[index]->GetIdentifier(&identifier);
    profiles[index]->GetLanguageCode(&language_code);
    profiles[index]->GetName(&name);

    output.gender = static_cast<gm_enums::PartyGender>(gender);
    output.identifier = identifier ? identifier : "";
    output.language_code = language_code ? language_code : "";
    output.name = name ? name : "";

    return output;
}

static std::string impl_local_chat_control_get_language()
{
    if (!g_local_chat_control)
        { fail(GMP_NO_CHAT_CONTROL); return {}; }

    PartyString language = nullptr;

    return set_error(
        g_local_chat_control->GetLanguage(&language)
    )
        ? party_string(language)
        : std::string();
}

static std::int32_t impl_local_chat_control_get_local_chat_indicator()
{
    if (!g_local_chat_control)
        return 0;

    Party::PartyLocalChatControlChatIndicator indicator{};

    return set_error(
        g_local_chat_control->GetLocalChatIndicator(&indicator)
    )
        ? static_cast<std::int32_t>(indicator)
        : 0;
}

static std::int32_t impl_local_chat_control_get_chat_indicator(
    std::string_view chat_control_entity_id)
{
    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!g_local_chat_control || !control)
        return 0;

    Party::PartyChatControlChatIndicator indicator{};

    return set_error(
        g_local_chat_control->GetChatIndicator(control, &indicator)
    )
        ? static_cast<std::int32_t>(indicator)
        : 0;
}

static std::uint32_t impl_local_chat_control_get_audio_encoder_bitrate()
{
    if (!g_local_chat_control)
        return 0;

    std::uint32_t bitrate = 0;

    return set_error(
        g_local_chat_control->GetAudioEncoderBitrate(&bitrate)
    )
        ? bitrate
        : 0;
}

// =============================================================================
// Network
// =============================================================================

static bool impl_create_new_network(
    const gm_structs::PartyInvitationConfiguration&
        invitation_input,
    const gm_structs::PartyNetworkConfiguration&
        network_input)
{
    if (!g_local_user)
        return fail(GMP_NO_LOCAL_USER);

    std::vector<std::string> entity_storage =
        invitation_input.entity_ids;
    std::vector<PartyString> entity_ids;
    entity_ids.reserve(entity_storage.size());

    for (const std::string& entity : entity_storage)
        entity_ids.push_back(entity.c_str());

    Party::PartyInvitationConfiguration invitation{};
    invitation.identifier =
        invitation_input.identifier.c_str();
    invitation.revocability =
        static_cast<Party::PartyInvitationRevocability>(
            static_cast<std::int32_t>(
                invitation_input.revocability
            )
        );
    invitation.entityIdCount =
        static_cast<std::uint32_t>(entity_ids.size());
    invitation.entityIds =
        entity_ids.empty() ? nullptr : entity_ids.data();

    Party::PartyNetworkConfiguration network{};
    network.maxUserCount = network_input.max_user_count;
    network.maxDeviceCount = network_input.max_device_count;
    network.maxUsersPerDeviceCount =
        network_input.max_users_per_device_count;
    network.maxDevicesPerUserCount =
        network_input.max_devices_per_user_count;
    network.maxEndpointsPerDeviceCount =
        network_input.max_endpoints_per_device_count;
    network.directPeerConnectivityOptions =
        static_cast<Party::PartyDirectPeerConnectivityOptions>(
            static_cast<std::int32_t>(
                network_input.direct_peer_connectivity_options
            )
        );

    PartyNetworkDescriptor descriptor{};

    return set_error(
        PartyManager::GetSingleton().CreateNewNetwork(
            g_local_user,
            &network,
            0,
            nullptr,
            &invitation,
            nullptr,
            &descriptor,
            nullptr
        )
    );
}

static bool impl_connect_to_network(
    std::string_view serialized_network_descriptor)
{
    PartyNetworkDescriptor descriptor{};
    const std::string serialized(
        serialized_network_descriptor
    );

    if (!set_error(
        PartyManager::DeserializeNetworkDescriptor(
            serialized.c_str(),
            &descriptor
        )
    ))
    {
        return false;
    }

    g_received_messages.clear();

    return set_error(
        PartyManager::GetSingleton().ConnectToNetwork(
            &descriptor,
            nullptr,
            &g_network
        )
    );
}

static bool impl_network_remove_local_user()
{
    return g_network && g_local_user &&
        set_error(
            g_network->RemoveLocalUser(g_local_user, nullptr)
        );
}

static bool impl_network_create_invitation(
    std::string_view identifier,
    gm_enums::PartyInvitationRevocability revocability,
    const std::vector<std::string_view>& entity_ids)
{
    if (!g_network || !g_local_user)
        return false;

    std::vector<std::string> entity_storage;
    std::vector<PartyString> entity_ptr_list;
    entity_ptr_list.reserve(entity_ids.size());

    for (std::string_view entity : entity_ids) {
        entity_storage.emplace_back(entity);
        entity_ptr_list.push_back(entity_storage.back().c_str());
    }

    const std::string invitation_identifier(identifier);

    Party::PartyInvitationConfiguration configuration{};
    configuration.identifier =
        invitation_identifier.c_str();
    configuration.revocability =
        static_cast<Party::PartyInvitationRevocability>(
            static_cast<std::int32_t>(revocability)
        );
    configuration.entityIdCount =
        static_cast<std::uint32_t>(entity_ptr_list.size());
    configuration.entityIds =
        entity_ptr_list.empty() ? nullptr : entity_ptr_list.data();

    return set_error(
        g_network->CreateInvitation(
            g_local_user,
            &configuration,
            nullptr,
            &g_invitation
        )
    );
}

static bool impl_network_revoke_invitation()
{
    return g_network && g_local_user && g_invitation &&
        set_error(
            g_network->RevokeInvitation(
                g_local_user,
                g_invitation,
                nullptr
            )
        );
}

static std::vector<gm_structs::PartyInvitationInfo> impl_network_get_invitations()
{
    std::vector<gm_structs::PartyInvitationInfo> output;

    if (!g_network)
        return output;

    std::uint32_t invitation_count = 0;
    PartyInvitationArray invitations = nullptr;

    if (!set_error(
        g_network->GetInvitations(
            &invitation_count,
            &invitations
        )
    ))
    {
        return output;
    }

    for (std::uint32_t i = 0; i < invitation_count; ++i)
    {
        gm_structs::PartyInvitationInfo invitation_info{};

        PartyString creator_entity_id = nullptr;
        if (PARTY_SUCCEEDED(
            invitations[i]->GetCreatorEntityId(
                &creator_entity_id
            )
        ))
        {
            invitation_info.creator_entity_id =
                creator_entity_id ? creator_entity_id : "";
        }

        const Party::PartyInvitationConfiguration* configuration =
            nullptr;

        if (PARTY_SUCCEEDED(
            invitations[i]->GetInvitationConfiguration(
                &configuration
            )
        ) && configuration)
        {
            for (std::uint32_t entity_index = 0;
                 entity_index < configuration->entityIdCount;
                 ++entity_index)
            {
                invitation_info.entity_ids.push_back(
                    configuration->entityIds[entity_index]
                        ? configuration->entityIds[entity_index]
                        : ""
                );
            }

            invitation_info.identifier =
                configuration->identifier
                    ? configuration->identifier
                    : "";
            invitation_info.revocability =
                static_cast<gm_enums::PartyInvitationRevocability>(
                    static_cast<std::int32_t>(
                        configuration->revocability
                    )
                );
        }

        output.push_back(invitation_info);
    }

    return output;
}

static bool impl_network_destroy_endpoint()
{
    return g_network && g_local_endpoint &&
        set_error(
            g_network->DestroyEndpoint(
                g_local_endpoint,
                nullptr
            )
        );
}

static bool impl_network_leave_network()
{
    return g_network &&
        set_error(g_network->LeaveNetwork(nullptr));
}

static std::vector<gm_structs::PartyEndpointInfo> impl_network_get_endpoints()
{
    std::vector<gm_structs::PartyEndpointInfo> output;

    if (!g_network)
        return output;

    std::uint32_t endpoint_count = 0;
    PartyEndpointArray endpoints = nullptr;

    if (!set_error(
        g_network->GetEndpoints(
            &endpoint_count,
            &endpoints
        )
    ))
    {
        return output;
    }

    for (std::uint32_t i = 0; i < endpoint_count; ++i)
    {
        gm_structs::PartyEndpointInfo endpoint_info;
        std::uint16_t uid = 0;
        if (PARTY_SUCCEEDED(endpoints[i]->GetUniqueIdentifier(&uid)))
        {
            endpoint_info.uid = uid;
            PartyString entity_id = nullptr;
            if (PARTY_SUCCEEDED(endpoints[i]->GetEntityId(&entity_id)))
                endpoint_info.entity_id = entity_id ? entity_id : "";
            output.push_back(endpoint_info);
        }
    }

    return output;
}

static std::string impl_network_get_network_descriptor()
{
    if (!g_network)
        { fail(GMP_NO_NETWORK); return {}; }

    PartyNetworkDescriptor descriptor{};

    if (!set_error(
        g_network->GetNetworkDescriptor(&descriptor)
    ))
    {
        return {};
    }

    char serialized[
        c_maxSerializedNetworkDescriptorStringLength + 1
    ] = {};

    return set_error(
        PartyManager::SerializeNetworkDescriptor(
            &descriptor,
            serialized
        )
    )
        ? std::string(serialized)
        : std::string();
}

static gm_structs::PartyNetworkConfigurationInfo impl_network_get_network_configuration()
{
    gm_structs::PartyNetworkConfigurationInfo output{};

    if (!g_network)
        return output;

    const Party::PartyNetworkConfiguration* configuration =
        nullptr;

    if (!set_error(
        g_network->GetNetworkConfiguration(&configuration)
    ) || !configuration)
    {
        return output;
    }

    output.max_user_count = configuration->maxUserCount;
    output.max_device_count = configuration->maxDeviceCount;
    output.max_users_per_device_count = configuration->maxUsersPerDeviceCount;
    output.max_devices_per_user_count = configuration->maxDevicesPerUserCount;
    output.max_endpoints_per_device_count = configuration->maxEndpointsPerDeviceCount;
    output.direct_peer_connectivity_options =
        static_cast<gm_enums::PartyDirectPeerConnectivityOptions>(
            static_cast<std::int32_t>(
                configuration->directPeerConnectivityOptions
            )
        );

    return output;
}

static bool impl_network_kick_device(
    std::string_view chat_control_entity_id)
{
    if (!g_network)
        return fail(GMP_NO_NETWORK);

    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!control)
        return false;

    PartyDevice* device = nullptr;

    if (!set_error(control->GetDevice(&device)) || !device)
        return false;

    return set_error(g_network->KickDevice(device, nullptr));
}

static bool impl_network_kick_user(std::string_view entity_id)
{
    if (!g_network)
        return fail(GMP_NO_NETWORK);

    const std::string user(entity_id);
    return set_error(g_network->KickUser(user.c_str(), nullptr));
}

static bool impl_network_disconnect_chat_control()
{
    return g_network && g_local_chat_control &&
        set_error(
            g_network->DisconnectChatControl(
                g_local_chat_control,
                nullptr
            )
        );
}

static std::vector<std::string> impl_network_get_chat_controls()
{
    std::vector<std::string> output;

    for (const auto& item : g_chat_controls)
        output.push_back(item.first);

    return output;
}

static gm_structs::PartyNetworkStatisticsInfo impl_network_get_network_statistics()
{
    gm_structs::PartyNetworkStatisticsInfo output{};

    if (!g_network)
        return output;

    Party::PartyNetworkStatistic types[16] =
    {
        Party::PartyNetworkStatistic::
            AverageRelayServerRoundTripLatencyInMilliseconds,
        Party::PartyNetworkStatistic::SentProtocolPackets,
        Party::PartyNetworkStatistic::SentProtocolBytes,
        Party::PartyNetworkStatistic::RetriedProtocolPackets,
        Party::PartyNetworkStatistic::RetriedProtocolBytes,
        Party::PartyNetworkStatistic::DroppedProtocolPackets,
        Party::PartyNetworkStatistic::ReceivedProtocolPackets,
        Party::PartyNetworkStatistic::ReceivedProtocolBytes,
        Party::PartyNetworkStatistic::CurrentlyQueuedSendMessages,
        Party::PartyNetworkStatistic::
            CurrentlyQueuedSendMessageBytes,
        Party::PartyNetworkStatistic::CurrentlyActiveSendMessages,
        Party::PartyNetworkStatistic::
            CurrentlyActiveSendMessageBytes,
        Party::PartyNetworkStatistic::TimedOutSendMessages,
        Party::PartyNetworkStatistic::TimedOutSendMessageBytes,
        Party::PartyNetworkStatistic::CanceledSendMessages,
        Party::PartyNetworkStatistic::CanceledSendMessageBytes
    };

    std::uint64_t values[16] = {};

    if (!set_error(
        g_network->GetNetworkStatistics(
            16,
            types,
            values
        )
    ))
    {
        return output;
    }

    output.average_relay_server_round_trip_latency_in_milliseconds = static_cast<std::int64_t>(values[0]);
    output.sent_protocol_packets = static_cast<std::int64_t>(values[1]);
    output.sent_protocol_bytes = static_cast<std::int64_t>(values[2]);
    output.retried_protocol_packets = static_cast<std::int64_t>(values[3]);
    output.retried_protocol_bytes = static_cast<std::int64_t>(values[4]);
    output.dropped_protocol_packets = static_cast<std::int64_t>(values[5]);
    output.received_protocol_packets = static_cast<std::int64_t>(values[6]);
    output.received_protocol_bytes = static_cast<std::int64_t>(values[7]);
    output.currently_queued_send_messages = static_cast<std::int64_t>(values[8]);
    output.currently_queued_send_message_bytes = static_cast<std::int64_t>(values[9]);
    output.currently_active_send_messages = static_cast<std::int64_t>(values[10]);
    output.currently_active_send_message_bytes = static_cast<std::int64_t>(values[11]);
    output.timed_out_send_messages = static_cast<std::int64_t>(values[12]);
    output.timed_out_send_message_bytes = static_cast<std::int64_t>(values[13]);
    output.canceled_send_messages = static_cast<std::int64_t>(values[14]);
    output.canceled_send_message_bytes = static_cast<std::int64_t>(values[15]);

    return output;
}

static std::int32_t impl_network_get_device_connection_type(
    std::string_view chat_control_entity_id)
{
    if (!g_network)
        return 0;

    PartyChatControl* control =
        find_chat_control(chat_control_entity_id);

    if (!control)
        return 0;

    PartyDevice* device = nullptr;

    if (!set_error(control->GetDevice(&device)) || !device)
        return 0;

    PartyDeviceConnectionType connection_type{};

    return set_error(
        g_network->GetDeviceConnectionType(
            device,
            &connection_type
        )
    )
        ? static_cast<std::int32_t>(connection_type)
        : 0;
}

static bool impl_network_authenticate_local_user(
    std::string_view invitation_identifier)
{
    if (!g_network || !g_local_user)
        return false;

    const std::string identifier(invitation_identifier);

    return set_error(
        g_network->AuthenticateLocalUser(
            g_local_user,
            identifier.c_str(),
            nullptr
        )
    );
}

static bool impl_network_connect_chat_control()
{
    return g_network && g_local_chat_control &&
        set_error(
            g_network->ConnectChatControl(
                g_local_chat_control,
                nullptr
            )
        );
}

static bool impl_network_create_endpoint()
{
    if (!g_network || !g_local_user)
        return false;

    return set_error(
        g_network->CreateEndpoint(
            g_local_user,
            0,
            nullptr,
            nullptr,
            nullptr,
            &g_local_endpoint
        )
    );
}

// =============================================================================
// Endpoint messages
// =============================================================================

static bool impl_endpoint_send_message(
    gm::wire::GMBuffer data,
    std::uint32_t length,
    gm_enums::PartySendMessageOptions delivery_options)
{
    if (!g_local_endpoint)
        return fail(GMP_NO_ENDPOINT);
    if (length == 0)
        return fail(GMP_INVALID_ARGUMENT);

    std::vector<std::uint8_t> bytes(length);
    auto reader = data.getReader();
    if (reader.remaining() < length)
        return fail(GMP_INVALID_ARGUMENT);// the buffer is smaller than the length given
    reader.readBytes(
        reinterpret_cast<char*>(bytes.data()),
        static_cast<int>(length)
    );

    PartyDataBuffer buffer[]
    {
        {
            bytes.data(),
            length
        }
    };

    return set_error(
        g_local_endpoint->SendMessage(
            0,
            nullptr,
            static_cast<Party::PartySendMessageOptions>(
                static_cast<std::int32_t>(delivery_options)
            ),
            nullptr,
            1,
            buffer,
            nullptr
        )
    );
}

static bool impl_endpoint_send_message_ext(
    const std::vector<std::uint32_t>& endpoint_uids,
    gm::wire::GMBuffer data,
    std::uint32_t length,
    gm_enums::PartySendMessageOptions delivery_options)
{
    if (!g_local_endpoint)
        return fail(GMP_NO_ENDPOINT);
    if (length == 0)
        return fail(GMP_INVALID_ARGUMENT);

    std::vector<PartyEndpoint*> endpoints =
        endpoints_from_uids(endpoint_uids);

    std::vector<std::uint8_t> bytes(length);
    auto reader = data.getReader();
    if (reader.remaining() < length)
        return fail(GMP_INVALID_ARGUMENT);// the buffer is smaller than the length given
    reader.readBytes(
        reinterpret_cast<char*>(bytes.data()),
        static_cast<int>(length)
    );

    PartyDataBuffer buffer[]
    {
        {
            bytes.data(),
            length
        }
    };

    return set_error(
        g_local_endpoint->SendMessage(
            static_cast<std::uint32_t>(endpoints.size()),
            endpoints.empty() ? nullptr : endpoints.data(),
            static_cast<Party::PartySendMessageOptions>(
                static_cast<std::int32_t>(delivery_options)
            ),
            nullptr,
            1,
            buffer,
            nullptr
        )
    );
}

static bool impl_endpoint_flush_messages(
    const std::vector<std::uint32_t>& endpoint_uids)
{
    if (!g_local_endpoint)
        return fail(GMP_NO_ENDPOINT);

    std::vector<PartyEndpoint*> endpoints =
        endpoints_from_uids(endpoint_uids);

    return set_error(
        g_local_endpoint->FlushMessages(
            static_cast<std::uint32_t>(endpoints.size()),
            endpoints.empty() ? nullptr : endpoints.data()
        )
    );
}

static gm_structs::PartyEndpointStatisticsInfo impl_endpoint_get_endpoint_statistics(
    const std::vector<std::uint32_t>& endpoint_uids)
{
    gm_structs::PartyEndpointStatisticsInfo output{};

    if (!g_local_endpoint)
        return output;

    std::vector<PartyEndpoint*> endpoints =
        endpoints_from_uids(endpoint_uids);

    Party::PartyEndpointStatistic types[9] =
    {
        Party::PartyEndpointStatistic::CurrentlyQueuedSendMessages,
        Party::PartyEndpointStatistic::
            CurrentlyQueuedSendMessageBytes,
        Party::PartyEndpointStatistic::CurrentlyActiveSendMessages,
        Party::PartyEndpointStatistic::
            CurrentlyActiveSendMessageBytes,
        Party::PartyEndpointStatistic::TimedOutSendMessages,
        Party::PartyEndpointStatistic::TimedOutSendMessageBytes,
        Party::PartyEndpointStatistic::CanceledSendMessages,
        Party::PartyEndpointStatistic::CanceledSendMessageBytes,
        Party::PartyEndpointStatistic::
            AverageDeviceRoundTripLatencyInMilliseconds
    };

    std::uint64_t values[9] = {};

    if (!set_error(
        g_local_endpoint->GetEndpointStatistics(
            static_cast<std::uint32_t>(endpoints.size()),
            endpoints.empty() ? nullptr : endpoints.data(),
            9,
            types,
            values
        )
    ))
    {
        return output;
    }

    output.currently_queued_send_messages = static_cast<std::int64_t>(values[0]);
    output.currently_queued_send_message_bytes = static_cast<std::int64_t>(values[1]);
    output.currently_active_send_messages = static_cast<std::int64_t>(values[2]);
    output.currently_active_send_message_bytes = static_cast<std::int64_t>(values[3]);
    output.timed_out_send_messages = static_cast<std::int64_t>(values[4]);
    output.timed_out_send_message_bytes = static_cast<std::int64_t>(values[5]);
    output.canceled_send_messages = static_cast<std::int64_t>(values[6]);
    output.canceled_send_message_bytes = static_cast<std::int64_t>(values[7]);
    output.average_device_round_trip_latency_in_milliseconds = static_cast<std::int64_t>(values[8]);

    return output;
}

static gm_structs::PartyMessageInfo impl_info_message()
{
    gm_structs::PartyMessageInfo output{};
    output.available = !g_received_messages.empty();

    if (g_received_messages.empty())
        return output;

    const QueuedMessage& message =
        g_received_messages.front();

    output.sender_endpoint.uid = message.sender_uid;
    output.sender_endpoint.entity_id = message.sender_entity_id;

    for (const QueuedEndpoint& endpoint : message.receivers)
    {
        gm_structs::PartyEndpointInfo receiver_info;
        receiver_info.uid = endpoint.uid;
        receiver_info.entity_id = endpoint.entity_id;
        output.receiver_endpoints.push_back(receiver_info);
    }

    output.options = static_cast<gm_enums::PartyMessageReceivedOptions>(message.options);
    output.size = static_cast<std::uint32_t>(message.data.size());

    return output;
}

static std::uint32_t impl_read_message(
    gm::wire::GMBuffer output,
    std::uint32_t offset)
{
    if (g_received_messages.empty())
        return 0;

    const QueuedMessage& message =
        g_received_messages.front();

    auto writer = output.getWriter();
    if (writer.remaining() < static_cast<std::size_t>(offset) + message.data.size())
    {
        fail(GMP_INVALID_ARGUMENT);// the output buffer is too small: playfab_party_info_message gives the size
        return 0;
    }
    writer.skip(offset);
    writer.writeBytes(
        reinterpret_cast<const char*>(message.data.data()),
        static_cast<int>(message.data.size())
    );

    return static_cast<std::uint32_t>(
        message.data.size()
    );
}

static void impl_read_message_done()
{
    if (!g_received_messages.empty())
        g_received_messages.pop_front();
}

static void impl_read_messages_clear()
{
    g_received_messages.clear();
}

// =============================================================================
// Party state changes
// =============================================================================

// One round of Party state changes (the Party thread, under g_mutex). Never writes the last error: that
// belongs to the GML call that set it.
static bool pump_once()
{

    PartyStateChangeArray changes;
    uint32_t count;

    PartyError pump_error = PartyManager::GetSingleton().StartProcessingStateChanges(&count,&changes);

    if (PARTY_FAILED(pump_error))
    {
        //DEBUGLOG("StartProcessingStateChanges failed: %s\n", GetErrorMessage(err));
        return false;
    }

    for(uint32_t i = 0; i < count; i++)
    {
        auto change = changes[i];

        // cout << "PlayFab Callback Type: " << static_cast<std::int32_t>(change->stateChangeType) << std::endl);

        switch (change->stateChangeType)
        {
        case PartyStateChangeType::RegionsChanged:
        {
            auto result = static_cast<const PartyRegionsChangedStateChange*>(change);   

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_regions_changed, async_map);

            break;
        }
        case PartyStateChangeType::DestroyLocalUserCompleted:
        {
            auto result = static_cast<const PartyDestroyLocalUserCompletedStateChange*>(change);

            //DEBUGLOG("local user destroyed \n");
            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_destroy_local_user_completed, async_map);
            break;
        }
        case PartyStateChangeType::CreateNewNetworkCompleted:
        {
            auto result = static_cast<const PartyCreateNewNetworkCompletedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);
            if (result->result == PartyStateChangeResult::Succeeded)
            {
                char serializedNetworkDescriptorString[c_maxSerializedNetworkDescriptorStringLength + 1] = {};
                pump_error = PartyManager::SerializeNetworkDescriptor(&result->networkDescriptor, serializedNetworkDescriptorString);
                async_map.add("serialized_network_descriptor", std::string_view(serializedNetworkDescriptorString));
            }
            invoke_callback(g_callback_create_new_network, async_map);

            break;
        }
        case PartyStateChangeType::ConnectToNetworkCompleted:
        {
            auto result = static_cast<const PartyConnectToNetworkCompletedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);

            
            if (!PARTY_FAILED(result->errorDetail))
            {
                char serializedNetworkDescriptorString[c_maxSerializedNetworkDescriptorStringLength + 1] = {};
                pump_error = PartyManager::SerializeNetworkDescriptor(&result->networkDescriptor, serializedNetworkDescriptorString);

                if (!PARTY_FAILED(pump_error))
                    async_map.add("serialized_network_descriptor", std::string_view(serializedNetworkDescriptorString));
            }
            invoke_callback(g_callback_connect_to_network_completed, async_map);

            break;
        }
        case PartyStateChangeType::CreateEndpointCompleted:
        {
            auto result = static_cast<const PartyCreateEndpointCompletedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);
            //network   
            //localEndpoint

            PartyString _str = nullptr;
            PartyError err = result->localUser->GetEntityId(&_str);
            if(PARTY_SUCCEEDED(err))
                async_map.add("entity_id", sv(_str));
            invoke_callback(g_callback_create_endpoint_completed, async_map);

            break;
        }
        case PartyStateChangeType::EndpointCreated:
        {
            auto result = static_cast<const PartyEndpointCreatedStateChange*>(change);

            gm::wire::StructStream async_map = {};

            gm::wire::StructStream endpoint_map = {};

            uint16_t uid;
            result->endpoint->GetUniqueIdentifier(&uid);
            endpoint_map.add("uid", uid);

            PartyString _str = nullptr;
            result->endpoint->GetEntityId(&_str);
            endpoint_map.add("entity_id", sv(_str));

            async_map.add("endpoint", endpoint_map);

            //result->network->
            invoke_callback(g_callback_endpoint_created, async_map);

            break;
        }
        case PartyStateChangeType::EndpointDestroyed:
        {
            auto result = static_cast<const PartyEndpointDestroyedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("error", (int)result->errorDetail);

            gm::wire::StructStream endpoint_map = {};

            uint16_t uid;
            result->endpoint->GetUniqueIdentifier(&uid);
            endpoint_map.add("uid", uid);

            PartyString _str = nullptr;
            result->endpoint->GetEntityId(&_str);
            endpoint_map.add("entity_id", sv(_str));

            async_map.add("endpoint", endpoint_map);

            async_map.add("reason", static_cast<std::int32_t>(result->reason));//PartyDestroyedReason
            invoke_callback(g_callback_endpoint_destroyed, async_map);

            break;
        }
        case PartyStateChangeType::EndpointMessageReceived:
        {
            auto result = static_cast<const PartyEndpointMessageReceivedStateChange*>(change);

            QueuedMessage queued;
            queued.options = static_cast<std::int32_t>(result->options);
            queued.data.assign(
                static_cast<const std::uint8_t*>(result->messageBuffer),
                static_cast<const std::uint8_t*>(result->messageBuffer) + result->messageSize
            );

            if (result->senderEndpoint)
            {
                result->senderEndpoint->GetUniqueIdentifier(&queued.sender_uid);
                PartyString entity_id = nullptr;
                if (PARTY_SUCCEEDED(result->senderEndpoint->GetEntityId(&entity_id)) && entity_id)
                    queued.sender_entity_id = entity_id;
            }

            for (std::uint32_t receiver_index = 0; receiver_index < result->receiverEndpointCount; ++receiver_index)
            {
                QueuedEndpoint endpoint;
                result->receiverEndpoints[receiver_index]->GetUniqueIdentifier(&endpoint.uid);
                PartyString entity_id = nullptr;
                if (PARTY_SUCCEEDED(result->receiverEndpoints[receiver_index]->GetEntityId(&entity_id)) && entity_id)
                    endpoint.entity_id = entity_id;
                queued.receivers.push_back(std::move(endpoint));
            }

            // the message waits in the queue (playfab_party_info_message / read_message); the event says it's there
            if (g_callback_endpoint_message_received)
            {
                gm::wire::StructStream info = {};
                info.add("sender_uid", static_cast<std::uint32_t>(queued.sender_uid));
                info.add("sender_entity_id", std::string_view(queued.sender_entity_id));
                info.add("size", static_cast<std::uint32_t>(queued.data.size()));
                info.add("options", queued.options);
                info.add("queued", static_cast<std::uint32_t>(g_received_messages.size() + 1));
                g_callback_endpoint_message_received.call(info);
            }
            g_received_messages.push_back(std::move(queued));
            break;
        }
        case PartyStateChangeType::ChatTextReceived:
        {
            auto result = static_cast<const PartyChatTextReceivedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("error", (int)result->errorDetail);

            if (PARTY_SUCCEEDED(result->errorDetail))
            {
                async_map.add("text", sv(result->chatText));
                async_map.add("original_text", sv(result->originalChatText));
                async_map.add("language_code", sv(result->languageCode));
                async_map.add("options", static_cast<std::int32_t>(result->options));//(PartyChatTextReceivedOptions)
                
                PartyString _str = nullptr;
                result->senderChatControl->GetEntityId(&_str);
                async_map.add("sender_chat_control_entity_id", sv(_str));////PartyChatControl* senderChatControl;

                //Commented for suspicions crashes related to lenght (not confirmed but let see if get fixed)
                //gm::wire::ArrayStream _array = {};
                //for (int j = 0; j < result->translationCount; j++)
                //{
                //    if (result->translations[j].errorDetail == c_partyErrorSuccess)
                //    {
                //        gm::wire::StructStream translation_map = {};
                //        translation_map.add("language_code", (const char*)result->translations[j].languageCode);
                //        translation_map.add("translation", (const char*)result->translations[j].translation);
                //        _array.push(translation_map);
                //    }
                //}
                //async_map.add("translations", _array); 
                

                //uint32_t receiverChatControlCount;
                //PartyLocalChatControlArray receiverChatControls;
                
                //uint32_t dataSize;
                //const void* data;
            }

            async_map.add("success", !PARTY_FAILED(result->errorDetail));
            invoke_callback(g_callback_chat_text_received, async_map);

            break;
        }
        case PartyStateChangeType::AuthenticateLocalUserCompleted:
        {
            auto result = static_cast<const PartyAuthenticateLocalUserCompletedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);

            if(result->result == PartyStateChangeResult::Succeeded)
                async_map.add("invitation_identifier", sv(result->invitationIdentifier));

                //PartyNetwork* 
                //PartyLocalUser* localUser;
                //void* asyncIdentifier;
            invoke_callback(g_callback_authenticate_local_user_completed, async_map);

            break;
        }
        case PartyStateChangeType::LocalUserRemoved:
        {
            auto result = static_cast<const PartyLocalUserRemovedStateChange*>(change);
            //PartyNetwork* network;

            PartyString _str = nullptr;
            result->localUser->GetEntityId(&_str);

            gm::wire::StructStream async_map = {};
            async_map.add("removed_reason", static_cast<std::int32_t>(result->removedReason));
            async_map.add("entity_id", sv(_str));
            invoke_callback(g_callback_local_user_removed, async_map);
            break;
        }
        case PartyStateChangeType::LeaveNetworkCompleted:
        {
            auto result = static_cast<const PartyLeaveNetworkCompletedStateChange*>(change);
            //PartyNetwork* network;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            // Party reports a graceful leave as LeaveNetworkCalled: that is the leave succeeding
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded
                || result->result == PartyStateChangeResult::LeaveNetworkCalled);
            async_map.add("error", (int)result->errorDetail);
            async_map.add("result", (int)result->result);
            invoke_callback(g_callback_leave_network_completed, async_map);

            break;
        }
        case PartyStateChangeType::NetworkDestroyed:
        {
            auto result = static_cast<const PartyNetworkDestroyedStateChange*>(change);
            //PartyNetwork* network;

            gm::wire::StructStream async_map = {};
            async_map.add("error", (int)result->errorDetail);
            async_map.add("reason", (int)result->reason);
            invoke_callback(g_callback_network_destroyed, async_map);

            g_network = nullptr;

            break;
        }
        case PartyStateChangeType::NetworkConfigurationMadeAvailable:
        {
            auto result = static_cast<const PartyNetworkConfigurationMadeAvailableStateChange*>(change);
            //PartyNetwork* network;

            gm::wire::StructStream async_map = {};

            gm::wire::StructStream _struct = {};
            _struct.add("max_user_count", result->networkConfiguration->maxUserCount);
            _struct.add("max_device_count", result->networkConfiguration->maxDeviceCount);
            _struct.add("max_users_per_device_count", result->networkConfiguration->maxUsersPerDeviceCount);
            _struct.add("max_devices_per_user_count", result->networkConfiguration->maxDevicesPerUserCount);
            _struct.add("max_endpoints_per_device_count", result->networkConfiguration->maxEndpointsPerDeviceCount);
            _struct.add("direct_peer_connectivity_options", static_cast<std::int32_t>(result->networkConfiguration->directPeerConnectivityOptions));

            async_map.add("network_configuration", _struct);
            invoke_callback(g_callback_network_configuration_made_available, async_map);

            break;
        }
        case PartyStateChangeType::RemoteDeviceCreated:
        {
            auto result = static_cast<const PartyRemoteDeviceCreatedStateChange*>(change);
            //PartyDevice* device;

            gm::wire::StructStream async_map = {};
            //async_map.add("device", result->device->);
            invoke_callback(g_callback_remote_device_created, async_map);

            break;
        }
        case PartyStateChangeType::RemoteDeviceJoinedNetwork:
        {
            auto result = static_cast<const PartyRemoteDeviceJoinedNetworkStateChange*>(change);
            //PartyDevice* device;
            //PartyNetwork* network;

            gm::wire::StructStream async_map = {};
            invoke_callback(g_callback_remote_device_joined_network, async_map);

            break;
        }
        case PartyStateChangeType::RemoteDeviceDestroyed:
        {
            auto result = static_cast<const PartyRemoteDeviceDestroyedStateChange*>(change);
            //PartyDevice* device;

            gm::wire::StructStream async_map = {};
            invoke_callback(g_callback_remote_device_destroyed, async_map);

            break;
        }
        case PartyStateChangeType::RemoteDeviceLeftNetwork:
        {
            auto result = static_cast<const PartyRemoteDeviceLeftNetworkStateChange*>(change);
            //PartyDevice* device;
            //PartyNetwork* network;

            gm::wire::StructStream async_map = {};
            async_map.add("error", (int)result->errorDetail);
            async_map.add("reason", static_cast<std::int32_t>(result->reason));
            invoke_callback(g_callback_remote_device_left_network, async_map);

            break;
        }
        case PartyStateChangeType::ChatControlJoinedNetwork:
        {
            auto result = static_cast<const PartyChatControlJoinedNetworkStateChange*>(change);
            //PartyNetwork* network;

            PartyString entityId;
            PartyChatControl* mPartyChatControl = result->chatControl;
            mPartyChatControl->GetEntityId(&entityId);

            gm::wire::StructStream async_map = {};
            async_map.add("entity_id", sv((entityId ? entityId : "")));
            invoke_callback(g_callback_chat_control_joined_network, async_map);

            break;
        }
        case PartyStateChangeType::ChatControlLeftNetwork:
        {
            auto result = static_cast<const PartyChatControlLeftNetworkStateChange*>(change);
            //PartyNetwork* network;

            PartyString entityId;
            PartyChatControl* mPartyChatControl = result->chatControl;
            mPartyChatControl->GetEntityId(&entityId);

            gm::wire::StructStream async_map = {};
            async_map.add("reason", static_cast<std::int32_t>(result->reason));
            async_map.add("entity_id", sv((entityId ? entityId : "")));
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_chat_control_left_network, async_map);

            break;
        }
        case PartyStateChangeType::ChatControlDestroyed:
        {
            auto result = static_cast<const PartyChatControlDestroyedStateChange*>(change);

            PartyString entityId;
            PartyChatControl* mPartyChatControl = result->chatControl;
            mPartyChatControl->GetEntityId(&entityId);

            g_chat_controls.erase(party_string(entityId));

            gm::wire::StructStream async_map = {};
            async_map.add("entity_id", sv((entityId ? entityId : "")));
            async_map.add("error", (int)result->errorDetail);
            async_map.add("reason", static_cast<std::int32_t>(result->reason));
            invoke_callback(g_callback_chat_control_destroyed, async_map);

            break;
        }
        case PartyStateChangeType::ChatControlCreated:
        {
            auto result = static_cast<const PartyChatControlCreatedStateChange*>(change);

            PartyString entityId;
            PartyChatControl *mPartyChatControl = result->chatControl;
            mPartyChatControl->GetEntityId(&entityId);

            g_chat_controls.insert({ party_string(entityId), mPartyChatControl });

            gm::wire::StructStream async_map = {};
            async_map.add("entity_id", sv((entityId ? entityId : "")));
            invoke_callback(g_callback_chat_control_created, async_map);

            break;
        }
        case PartyStateChangeType::ConnectChatControlCompleted:
        {
            auto result = static_cast<const PartyConnectChatControlCompletedStateChange*>(change);

            //PartyNetwork* network;
            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", (bool)(result->result == PartyStateChangeResult::Succeeded));
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_connect_chat_control_completed, async_map);

            break;
        }
        case PartyStateChangeType::CreateChatControlCompleted:
        {
            auto result = static_cast<const PartyCreateChatControlCompletedStateChange*>(change);
            //PartyLocalDevice* localDevice;
            //PartyLocalUser* localUser;
            //void* asyncIdentifier;
            //PartyLocalChatControl* localChatControl;
            
            PartyString str;
            PartyError err = result->localChatControl->GetEntityId(&str);

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);

            if(!PARTY_FAILED(err))
                async_map.add("entity_id", sv(str));
            
            async_map.add("error", (int)result->errorDetail);

            if(result->result == PartyStateChangeResult::Succeeded)
                async_map.add("language_code", sv(result->languageCode));
            invoke_callback(g_callback_create_chat_control_completed, async_map);

            break;
        }
        case PartyStateChangeType::LocalChatAudioInputChanged:
        {
            auto result = static_cast<const PartyLocalChatAudioInputChangedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;

            gm::wire::StructStream async_map = {};
            async_map.add("success", !PARTY_FAILED(result->errorDetail));
            async_map.add("error", result->errorDetail);
            async_map.add("state", static_cast<std::int32_t>(result->state));//PartyAudioInputState
            invoke_callback(g_callback_local_chat_audio_input_changed, async_map);

            break;
        }
        case PartyStateChangeType::SetChatAudioInputCompleted:
        {
            auto result = static_cast<const PartySetChatAudioInputCompletedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);

            if (!PARTY_FAILED(result->errorDetail))
            {
                async_map.add("audio_device_selection_context", sv(result->audioDeviceSelectionContext));
                async_map.add("audio_device_selection_type", static_cast<std::int32_t>(result->audioDeviceSelectionType));
            }
            invoke_callback(g_callback_set_chat_audio_input_completed, async_map);
            
            break;
        }
        case PartyStateChangeType::SetChatAudioOutputCompleted:
        {
            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;
            auto result = static_cast<const PartySetChatAudioOutputCompletedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);
            if (!PARTY_FAILED(result->errorDetail))
            {
                async_map.add("audio_device_selection_context", sv(result->audioDeviceSelectionContext));
                async_map.add("audio_device_selection_type", static_cast<std::int32_t>(result->audioDeviceSelectionType));
            }
            invoke_callback(g_callback_set_chat_audio_output_completed, async_map);

            break;
        }
        case PartyStateChangeType::LocalChatAudioOutputChanged:
        {
            //PartyLocalChatControl* localChatControl;
            auto result = static_cast<const PartyLocalChatAudioOutputChangedStateChange*>(change);

            gm::wire::StructStream async_map = {};
            async_map.add("success", !PARTY_FAILED(result->errorDetail));
            async_map.add("error", (int)result->errorDetail);
            async_map.add("state", (int)result->state);
            invoke_callback(g_callback_local_chat_audio_output_changed, async_map);

            break;
        }
        case PartyStateChangeType::VoiceChatTranscriptionReceived:
        {
            auto result = static_cast<const PartyVoiceChatTranscriptionReceivedStateChange*>(change);

            //uint32_t receiverChatControlCount;
            //PartyLocalChatControlArray receiverChatControls;

            gm::wire::StructStream async_map = {};
            async_map.add("success", !PARTY_FAILED(result->errorDetail));
            async_map.add("error", (int)result->errorDetail);

            if (!PARTY_FAILED(result->errorDetail))
            {
                async_map.add("language_code", sv(result->languageCode));
                async_map.add("transcription", sv(result->transcription));
                async_map.add("transcription_phrase_type", static_cast<std::int32_t>(result->type));
                async_map.add("source_type", static_cast<std::int32_t>(result->sourceType));

                PartyString _str = nullptr;
                result->senderChatControl->GetEntityId(&_str);
                async_map.add("sender_chat_control_entity_id", sv(_str));////PartyChatControl* senderChatControl;

                gm::wire::ArrayStream _array = {};
                for (int j = 0; j < result->translationCount; j++)
                    if (result->translations[j].errorDetail == c_partyErrorSuccess)
                    {
                        gm::wire::StructStream translation_map = {};
                        translation_map.add("language_code", std::string_view(result->translations[j].languageCode));
                        translation_map.add("translation", std::string_view(result->translations[j].translation));
                        _array.push(translation_map);
                    }
                async_map.add("translations", _array);

            }
            invoke_callback(g_callback_voice_chat_transcription_received, async_map);

            break;
        }
        case PartyStateChangeType::SetTranscriptionOptionsCompleted:
        {
            auto result = static_cast<const PartySetTranscriptionOptionsCompletedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            if (!PARTY_FAILED(result->errorDetail))
                async_map.add("options", static_cast<std::int32_t>(result->options));//PartyVoiceChatTranscriptionOptions
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_set_transcription_options_completed, async_map);

            break;
        }
        case PartyStateChangeType::SynthesizeTextToSpeechCompleted:
        {
            auto result = static_cast<const PartySynthesizeTextToSpeechCompletedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            if (!PARTY_FAILED(result->errorDetail))
            {
                async_map.add("text_to_synthesize", sv(result->textToSynthesize));
                async_map.add("text_to_speech_type", static_cast<std::int32_t>(result->type)); //PartySynthesizeTextToSpeechType
            }
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_synthesize_text_to_speech_completed, async_map);

            break;
        }
        case PartyStateChangeType::SetTextToSpeechProfileCompleted:
        {
            auto result = static_cast<const PartySetTextToSpeechProfileCompletedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            if (!PARTY_FAILED(result->errorDetail))
            {
                async_map.add("text_to_speech_type", static_cast<std::int32_t>(result->type));//PartySynthesizeTextToSpeechType
                async_map.add("profile_identifier", sv(result->profileIdentifier));
            }

            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_set_text_to_speech_profile_completed, async_map);

            break;
        }
        case PartyStateChangeType::SetLanguageCompleted:
        {
            auto result = static_cast<const PartySetLanguageCompletedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            if (!PARTY_FAILED(result->errorDetail))
                async_map.add("language_code", sv(result->languageCode));
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_set_language_completed, async_map);

            break;
        }
        case PartyStateChangeType::InvitationCreated:
        {
            auto result = static_cast<const PartyInvitationCreatedStateChange*>(change);
            //PartyNetwork* network;

            gm::wire::StructStream async_map = {};

            PartyString _str = nullptr;
            PartyError err = result->invitation->GetCreatorEntityId(&_str);

            //if (PARTY_SUCCEEDED(err))
            //{
            //    cout << (const char*)_str << std::endl;
            //    async_map.add("invitation_creator_entity_id", (const char*)_str);
            //}

            const Party::PartyInvitationConfiguration* _config;
            result->invitation->GetInvitationConfiguration(&_config);

            gm::wire::StructStream _struct = {};
            gm::wire::ArrayStream array_entityIds = {};
            for (std::uint32_t i = 0; i < _config->entityIdCount; i++)
            {
                array_entityIds.push(sv((_config->entityIds[i] ? _config->entityIds[i] : "")));
            }

            _struct.add("entity_ids", array_entityIds);
            _struct.add("identifier", sv((_config->identifier ? _config->identifier : "")));
            _struct.add("revocability", static_cast<std::int32_t>(_config->revocability));

            async_map.add("config",_struct);
            invoke_callback(g_callback_invitation_created, async_map);

            break;
        }
        case PartyStateChangeType::PopulateAvailableTextToSpeechProfilesCompleted:
        {
            auto result = static_cast<const PartyPopulateAvailableTextToSpeechProfilesCompletedStateChange*>(change);

            //PartyLocalChatControl* localChatControl;
            //void* asyncIdentifier;

            gm::wire::StructStream async_map = {};
            async_map.add("success", result->result == PartyStateChangeResult::Succeeded);
            async_map.add("error", (int)result->errorDetail);
            invoke_callback(g_callback_populate_available_text_to_speech_profiles_completed, async_map);

            break;
        }
        default:
                gm::wire::StructStream async_map = {};
                async_map.add("state_change_type", static_cast<std::int32_t>(change->stateChangeType));
            invoke_callback(g_callback_unknown_state_change, async_map);
            break;
        }
    }

    pump_error = PartyManager::GetSingleton().FinishProcessingStateChanges(count, changes);

    if (PARTY_FAILED(pump_error))
    {
        return false;
    }
    return true;
}

// =============================================================================
// Callback subscriptions
// =============================================================================

void playfab_party_set_callback_regions_changed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_regions_changed = callback;
}

void playfab_party_set_callback_destroy_local_user_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_destroy_local_user_completed = callback;
}

void playfab_party_set_callback_create_new_network(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_create_new_network = callback;
}

void playfab_party_set_callback_connect_to_network_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_connect_to_network_completed = callback;
}

void playfab_party_set_callback_create_endpoint_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_create_endpoint_completed = callback;
}

void playfab_party_set_callback_endpoint_created(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_endpoint_created = callback;
}

void playfab_party_set_callback_endpoint_destroyed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_endpoint_destroyed = callback;
}

void playfab_party_set_callback_chat_text_received(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_chat_text_received = callback;
}

void playfab_party_set_callback_authenticate_local_user_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_authenticate_local_user_completed = callback;
}

void playfab_party_set_callback_local_user_removed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_local_user_removed = callback;
}

void playfab_party_set_callback_leave_network_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_leave_network_completed = callback;
}

void playfab_party_set_callback_network_destroyed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_network_destroyed = callback;
}

void playfab_party_set_callback_network_configuration_made_available(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_network_configuration_made_available = callback;
}

void playfab_party_set_callback_remote_device_created(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_remote_device_created = callback;
}

void playfab_party_set_callback_remote_device_joined_network(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_remote_device_joined_network = callback;
}

void playfab_party_set_callback_remote_device_destroyed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_remote_device_destroyed = callback;
}

void playfab_party_set_callback_remote_device_left_network(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_remote_device_left_network = callback;
}

void playfab_party_set_callback_chat_control_joined_network(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_chat_control_joined_network = callback;
}

void playfab_party_set_callback_chat_control_left_network(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_chat_control_left_network = callback;
}

void playfab_party_set_callback_chat_control_destroyed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_chat_control_destroyed = callback;
}

void playfab_party_set_callback_chat_control_created(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_chat_control_created = callback;
}

void playfab_party_set_callback_connect_chat_control_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_connect_chat_control_completed = callback;
}

void playfab_party_set_callback_create_chat_control_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_create_chat_control_completed = callback;
}

void playfab_party_set_callback_local_chat_audio_input_changed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_local_chat_audio_input_changed = callback;
}

void playfab_party_set_callback_set_chat_audio_input_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_set_chat_audio_input_completed = callback;
}

void playfab_party_set_callback_set_chat_audio_output_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_set_chat_audio_output_completed = callback;
}

void playfab_party_set_callback_local_chat_audio_output_changed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_local_chat_audio_output_changed = callback;
}

void playfab_party_set_callback_voice_chat_transcription_received(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_voice_chat_transcription_received = callback;
}

void playfab_party_set_callback_set_transcription_options_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_set_transcription_options_completed = callback;
}

void playfab_party_set_callback_synthesize_text_to_speech_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_synthesize_text_to_speech_completed = callback;
}

void playfab_party_set_callback_set_text_to_speech_profile_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_set_text_to_speech_profile_completed = callback;
}

void playfab_party_set_callback_set_language_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_set_language_completed = callback;
}

void playfab_party_set_callback_invitation_created(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_invitation_created = callback;
}

void playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_populate_available_text_to_speech_profiles_completed = callback;
}

void playfab_party_set_callback_unknown_state_change(
    const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_unknown_state_change = callback;
}

// =============================================================================
// Exported functions: lock, Initialize guard, then the impl_ body. An async call that fails at once still
// calls its completion callback (success false) so GML always hears back.
// =============================================================================

std::int32_t playfab_party_last_error()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    return impl_last_error();
}

std::string playfab_party_get_error_message(std::int32_t error)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    return impl_get_error_message(error);
}

std::vector<gm_structs::PartyRegionInfo> playfab_party_get_regions()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_get_regions();
}

bool playfab_party_create_local_user(
    std::string_view entity_id,
    std::string_view entity_token)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_create_local_user(entity_id, entity_token);
}

std::string playfab_party_local_user_get_entity_id()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_user_get_entity_id();
}

bool playfab_party_local_user_update_entity_token(
    std::string_view entity_token)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_user_update_entity_token(entity_token);
}

bool playfab_party_create_local_chat_control(std::string_view language_code)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_create_chat_control_completed, "create_local_chat_control"); return {}; }
    const bool ok = impl_create_local_chat_control(language_code);
    if (!ok) async_fail(g_callback_create_chat_control_completed, "create_local_chat_control");
    return ok;
}

bool playfab_party_destroy_local_chat_control()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_destroy_local_chat_control();
}

std::string playfab_party_local_chat_control_get_entity_id()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_entity_id();
}

bool playfab_party_local_chat_control_synthesize_text_to_speech(
    gm_enums::PartySynthesizeTextToSpeechType type,
    std::string_view text)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_synthesize_text_to_speech_completed, "local_chat_control_synthesize_text_to_speech"); return {}; }
    const bool ok = impl_local_chat_control_synthesize_text_to_speech(type, text);
    if (!ok) async_fail(g_callback_synthesize_text_to_speech_completed, "local_chat_control_synthesize_text_to_speech");
    return ok;
}

bool playfab_party_local_chat_control_set_audio_input(
    gm_enums::PartyAudioDeviceSelectionType selection_type,
    std::string_view device_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_set_chat_audio_input_completed, "local_chat_control_set_audio_input"); return {}; }
    const bool ok = impl_local_chat_control_set_audio_input(selection_type, device_id);
    if (!ok) async_fail(g_callback_set_chat_audio_input_completed, "local_chat_control_set_audio_input");
    return ok;
}

bool playfab_party_local_chat_control_set_audio_output(
    gm_enums::PartyAudioDeviceSelectionType selection_type,
    std::string_view device_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_set_chat_audio_output_completed, "local_chat_control_set_audio_output"); return {}; }
    const bool ok = impl_local_chat_control_set_audio_output(selection_type, device_id);
    if (!ok) async_fail(g_callback_set_chat_audio_output_completed, "local_chat_control_set_audio_output");
    return ok;
}

bool playfab_party_local_chat_control_populate_available_text_to_speech_profiles()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_populate_available_text_to_speech_profiles_completed, "local_chat_control_populate_available_text_to_speech_profiles"); return {}; }
    const bool ok = impl_local_chat_control_populate_available_text_to_speech_profiles();
    if (!ok) async_fail(g_callback_populate_available_text_to_speech_profiles_completed, "local_chat_control_populate_available_text_to_speech_profiles");
    return ok;
}

bool playfab_party_local_chat_control_set_text_chat_options(
    gm_enums::PartyTextChatOptions options)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_text_chat_options(options);
}

bool playfab_party_local_chat_control_set_voice_audio_options(
    gm_enums::PartyVoiceAudioOptions options)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_voice_audio_options(options);
}

bool playfab_party_local_chat_control_set_language(
    std::string_view language_code)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_set_language_completed, "local_chat_control_set_language"); return {}; }
    const bool ok = impl_local_chat_control_set_language(language_code);
    if (!ok) async_fail(g_callback_set_language_completed, "local_chat_control_set_language");
    return ok;
}

bool playfab_party_local_chat_control_set_audio_encoder_bitrate(
    std::uint32_t bitrate)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_audio_encoder_bitrate(bitrate);
}

bool playfab_party_local_chat_control_set_incoming_audio_muted(
    std::string_view chat_control_entity_id,
    bool muted)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_incoming_audio_muted(chat_control_entity_id, muted);
}

bool playfab_party_local_chat_control_get_incoming_audio_muted(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_incoming_audio_muted(chat_control_entity_id);
}

bool playfab_party_local_chat_control_set_incoming_text_muted(
    std::string_view chat_control_entity_id,
    bool muted)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_incoming_text_muted(chat_control_entity_id, muted);
}

bool playfab_party_local_chat_control_get_incoming_text_muted(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_incoming_text_muted(chat_control_entity_id);
}

bool playfab_party_local_chat_control_set_permissions(
    std::string_view chat_control_entity_id,
    gm_enums::PartyChatPermissionOptions options)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_permissions(chat_control_entity_id, options);
}

std::int32_t playfab_party_local_chat_control_get_permissions(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_permissions(chat_control_entity_id);
}

bool playfab_party_local_chat_control_set_audio_input_muted(bool muted)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_audio_input_muted(muted);
}

bool playfab_party_local_chat_control_get_audio_input_muted()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_input_muted();
}

bool playfab_party_local_chat_control_set_text_to_speech_profile(
    gm_enums::PartySynthesizeTextToSpeechType type,
    std::string_view profile_identifier)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_set_text_to_speech_profile_completed, "local_chat_control_set_text_to_speech_profile"); return {}; }
    const bool ok = impl_local_chat_control_set_text_to_speech_profile(type, profile_identifier);
    if (!ok) async_fail(g_callback_set_text_to_speech_profile_completed, "local_chat_control_set_text_to_speech_profile");
    return ok;
}

bool playfab_party_local_chat_control_set_transcription_options(
    gm_enums::PartyVoiceChatTranscriptionOptions options)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_set_transcription_options_completed, "local_chat_control_set_transcription_options"); return {}; }
    const bool ok = impl_local_chat_control_set_transcription_options(options);
    if (!ok) async_fail(g_callback_set_transcription_options_completed, "local_chat_control_set_transcription_options");
    return ok;
}

bool playfab_party_local_chat_control_send_text(
    const std::vector<std::string_view>& target_chat_control_entity_ids,
    std::string_view text)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_send_text(target_chat_control_entity_ids, text);
}

bool playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(
    const gm_structs::PartyAudioFormatConfiguration& input)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_configure_audio_manipulation_voice_stream(input);
}

bool playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(
    const gm_structs::PartyAudioFormatConfiguration& input)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_configure_audio_manipulation_capture_stream(input);
}

bool playfab_party_local_chat_control_configure_audio_manipulation_render_stream(
    const gm_structs::PartyAudioFormatConfiguration& input)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_configure_audio_manipulation_render_stream(input);
}

bool playfab_party_local_chat_control_get_audio_manipulation_voice_stream()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_manipulation_voice_stream();
}

bool playfab_party_local_chat_control_get_audio_manipulation_capture_stream()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_manipulation_capture_stream();
}

bool playfab_party_local_chat_control_get_audio_manipulation_render_stream()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_manipulation_render_stream();
}

gm_structs::PartyAudioDeviceSelection playfab_party_local_chat_control_get_audio_input()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_input();
}

gm_structs::PartyAudioDeviceSelection playfab_party_local_chat_control_get_audio_output()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_output();
}

bool playfab_party_local_chat_control_set_audio_render_volume(
    std::string_view chat_control_entity_id,
    double volume)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_set_audio_render_volume(chat_control_entity_id, volume);
}

double playfab_party_local_chat_control_get_audio_render_volume(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_render_volume(chat_control_entity_id);
}

std::uint32_t playfab_party_local_chat_control_get_available_text_to_speech_profiles_count()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_available_text_to_speech_profiles_count();
}

gm_structs::PartyTextToSpeechProfileInfo playfab_party_local_chat_control_get_available_text_to_speech_profiles(
    std::uint32_t index)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_available_text_to_speech_profiles(index);
}

std::string playfab_party_local_chat_control_get_language()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_language();
}

std::int32_t playfab_party_local_chat_control_get_local_chat_indicator()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_local_chat_indicator();
}

std::int32_t playfab_party_local_chat_control_get_chat_indicator(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_chat_indicator(chat_control_entity_id);
}

std::uint32_t playfab_party_local_chat_control_get_audio_encoder_bitrate()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_local_chat_control_get_audio_encoder_bitrate();
}

bool playfab_party_create_new_network(
    const gm_structs::PartyInvitationConfiguration&
        invitation_input,
    const gm_structs::PartyNetworkConfiguration&
        network_input)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_create_new_network, "create_new_network"); return {}; }
    const bool ok = impl_create_new_network(invitation_input, network_input);
    if (!ok) async_fail(g_callback_create_new_network, "create_new_network");
    return ok;
}

bool playfab_party_connect_to_network(
    std::string_view serialized_network_descriptor)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_connect_to_network_completed, "connect_to_network"); return {}; }
    const bool ok = impl_connect_to_network(serialized_network_descriptor);
    if (!ok) async_fail(g_callback_connect_to_network_completed, "connect_to_network");
    return ok;
}

bool playfab_party_network_remove_local_user()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_local_user_removed, "network_remove_local_user"); return {}; }
    const bool ok = impl_network_remove_local_user();
    if (!ok) async_fail(g_callback_local_user_removed, "network_remove_local_user");
    return ok;
}

bool playfab_party_network_create_invitation(
    std::string_view identifier,
    gm_enums::PartyInvitationRevocability revocability,
    const std::vector<std::string_view>& entity_ids)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_invitation_created, "network_create_invitation"); return {}; }
    const bool ok = impl_network_create_invitation(identifier, revocability, entity_ids);
    if (!ok) async_fail(g_callback_invitation_created, "network_create_invitation");
    return ok;
}

bool playfab_party_network_revoke_invitation()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_revoke_invitation();
}

std::vector<gm_structs::PartyInvitationInfo> playfab_party_network_get_invitations()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_invitations();
}

bool playfab_party_network_destroy_endpoint()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_destroy_endpoint();
}

bool playfab_party_network_leave_network()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_leave_network_completed, "network_leave_network"); return {}; }
    const bool ok = impl_network_leave_network();
    if (!ok) async_fail(g_callback_leave_network_completed, "network_leave_network");
    return ok;
}

std::vector<gm_structs::PartyEndpointInfo> playfab_party_network_get_endpoints()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_endpoints();
}

std::string playfab_party_network_get_network_descriptor()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_network_descriptor();
}

gm_structs::PartyNetworkConfigurationInfo playfab_party_network_get_network_configuration()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_network_configuration();
}

bool playfab_party_network_kick_device(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_kick_device(chat_control_entity_id);
}

bool playfab_party_network_kick_user(std::string_view entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_kick_user(entity_id);
}

bool playfab_party_network_disconnect_chat_control()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_disconnect_chat_control();
}

std::vector<std::string> playfab_party_network_get_chat_controls()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_chat_controls();
}

gm_structs::PartyNetworkStatisticsInfo playfab_party_network_get_network_statistics()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_network_statistics();
}

std::int32_t playfab_party_network_get_device_connection_type(
    std::string_view chat_control_entity_id)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_network_get_device_connection_type(chat_control_entity_id);
}

bool playfab_party_network_authenticate_local_user(
    std::string_view invitation_identifier)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_authenticate_local_user_completed, "network_authenticate_local_user"); return {}; }
    const bool ok = impl_network_authenticate_local_user(invitation_identifier);
    if (!ok) async_fail(g_callback_authenticate_local_user_completed, "network_authenticate_local_user");
    return ok;
}

bool playfab_party_network_connect_chat_control()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_connect_chat_control_completed, "network_connect_chat_control"); return {}; }
    const bool ok = impl_network_connect_chat_control();
    if (!ok) async_fail(g_callback_connect_chat_control_completed, "network_connect_chat_control");
    return ok;
}

bool playfab_party_network_create_endpoint()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); async_fail(g_callback_create_endpoint_completed, "network_create_endpoint"); return {}; }
    const bool ok = impl_network_create_endpoint();
    if (!ok) async_fail(g_callback_create_endpoint_completed, "network_create_endpoint");
    return ok;
}

bool playfab_party_endpoint_send_message(
    gm::wire::GMBuffer data,
    std::uint32_t length,
    gm_enums::PartySendMessageOptions delivery_options)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_endpoint_send_message(data, length, delivery_options);
}

bool playfab_party_endpoint_send_message_ext(
    const std::vector<std::uint32_t>& endpoint_uids,
    gm::wire::GMBuffer data,
    std::uint32_t length,
    gm_enums::PartySendMessageOptions delivery_options)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_endpoint_send_message_ext(endpoint_uids, data, length, delivery_options);
}

bool playfab_party_endpoint_flush_messages(
    const std::vector<std::uint32_t>& endpoint_uids)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_endpoint_flush_messages(endpoint_uids);
}

gm_structs::PartyEndpointStatisticsInfo playfab_party_endpoint_get_endpoint_statistics(
    const std::vector<std::uint32_t>& endpoint_uids)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    if (!g_initialized) { fail(GMP_NOT_INITIALIZED); return {}; }
    return impl_endpoint_get_endpoint_statistics(endpoint_uids);
}

gm_structs::PartyMessageInfo playfab_party_info_message()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    return impl_info_message();
}

std::uint32_t playfab_party_read_message(
    gm::wire::GMBuffer output,
    std::uint32_t offset)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    return impl_read_message(output, offset);
}

void playfab_party_read_message_done()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    impl_read_message_done();
}

void playfab_party_read_messages_clear()
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    impl_read_messages_clear();
}

void playfab_party_set_callback_endpoint_message_received(const gm::wire::GMFunction& callback)
{
    std::lock_guard<std::recursive_mutex> gmp_lock(g_mutex);
    g_callback_endpoint_message_received = callback;
}
