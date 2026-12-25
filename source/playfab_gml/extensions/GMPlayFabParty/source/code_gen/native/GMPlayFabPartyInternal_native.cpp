// ##### extgen :: Auto-generated file do not edit!! #####

#include "GMPlayFabPartyInternal_native.h"
#include "GMPlayFabPartyInternal_exports.h"

using namespace gm_structs;
using namespace gm::wire::codec;

static gm::runtime::DispatchQueue __dispatch_queue;

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMPlayFabParty_invocation_handler(char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferWriter __bw{ __ret_buffer, static_cast<size_t>(__ret_buffer_length) };
    return __dispatch_queue.fetch(__bw);
}

static std::queue<gm::wire::GMBuffer> __buffer_queue;

// Internal function used for queueing buffers to native code
GMEXPORT double __EXT_NATIVE__GMPlayFabParty_queue_buffer(char* __arg_buffer, double __arg_buffer_length)
{
    gm::wire::GMBuffer __buff{__arg_buffer, static_cast<uint64_t>(__arg_buffer_length)};
    __buffer_queue.push(__buff);

    return 1.0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_last_error()
{
    auto&& __result = playfab_party_last_error();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__playfab_party_get_error_message(double error)
{
    static std::string __result;
    __result = playfab_party_get_error_message(static_cast<std::int32_t>(error));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__playfab_party_initialize(char* title_id)
{
    auto&& __result = playfab_party_initialize(title_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_cleanup()
{
    playfab_party_cleanup();
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_is_initialized()
{
    auto&& __result = playfab_party_is_initialized();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_extension_finish()
{
    playfab_party_extension_finish();
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_get_regions(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_get_regions();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyRegionInfo[]
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_create_local_user(char* entity_id, char* entity_token)
{
    auto&& __result = playfab_party_create_local_user(entity_id, entity_token);
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__playfab_party_local_user_get_entity_id()
{
    static std::string __result;
    __result = playfab_party_local_user_get_entity_id();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_user_update_entity_token(char* entity_token)
{
    auto&& __result = playfab_party_local_user_update_entity_token(entity_token);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_create_local_chat_control(char* language_code)
{
    auto&& __result = playfab_party_create_local_chat_control(language_code);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_destroy_local_chat_control()
{
    auto&& __result = playfab_party_destroy_local_chat_control();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__playfab_party_local_chat_control_get_entity_id()
{
    static std::string __result;
    __result = playfab_party_local_chat_control_get_entity_id();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_synthesize_text_to_speech(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: type, type: enum PartySynthesizeTextToSpeechType
    gm_enums::PartySynthesizeTextToSpeechType type = gm::wire::codec::readValue<gm_enums::PartySynthesizeTextToSpeechType>(__br);

    // field: text, type: String
    std::string_view text = gm::wire::codec::readValue<std::string_view>(__br);

    auto&& __result = playfab_party_local_chat_control_synthesize_text_to_speech(type, text);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_input(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: selection_type, type: enum PartyAudioDeviceSelectionType
    gm_enums::PartyAudioDeviceSelectionType selection_type = gm::wire::codec::readValue<gm_enums::PartyAudioDeviceSelectionType>(__br);

    // field: device_id, type: String
    std::string_view device_id = gm::wire::codec::readValue<std::string_view>(__br);

    auto&& __result = playfab_party_local_chat_control_set_audio_input(selection_type, device_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_output(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: selection_type, type: enum PartyAudioDeviceSelectionType
    gm_enums::PartyAudioDeviceSelectionType selection_type = gm::wire::codec::readValue<gm_enums::PartyAudioDeviceSelectionType>(__br);

    // field: device_id, type: String
    std::string_view device_id = gm::wire::codec::readValue<std::string_view>(__br);

    auto&& __result = playfab_party_local_chat_control_set_audio_output(selection_type, device_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_populate_available_text_to_speech_profiles()
{
    auto&& __result = playfab_party_local_chat_control_populate_available_text_to_speech_profiles();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_text_chat_options(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: options, type: enum PartyTextChatOptions
    gm_enums::PartyTextChatOptions options = gm::wire::codec::readValue<gm_enums::PartyTextChatOptions>(__br);

    auto&& __result = playfab_party_local_chat_control_set_text_chat_options(options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_voice_audio_options(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: options, type: enum PartyVoiceAudioOptions
    gm_enums::PartyVoiceAudioOptions options = gm::wire::codec::readValue<gm_enums::PartyVoiceAudioOptions>(__br);

    auto&& __result = playfab_party_local_chat_control_set_voice_audio_options(options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_language(char* language_code)
{
    auto&& __result = playfab_party_local_chat_control_set_language(language_code);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_encoder_bitrate(double bitrate)
{
    auto&& __result = playfab_party_local_chat_control_set_audio_encoder_bitrate(static_cast<std::uint32_t>(bitrate));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_incoming_audio_muted(char* chat_control_entity_id, double muted)
{
    auto&& __result = playfab_party_local_chat_control_set_incoming_audio_muted(chat_control_entity_id, static_cast<bool>(muted));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_incoming_audio_muted(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_local_chat_control_get_incoming_audio_muted(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_incoming_text_muted(char* chat_control_entity_id, double muted)
{
    auto&& __result = playfab_party_local_chat_control_set_incoming_text_muted(chat_control_entity_id, static_cast<bool>(muted));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_incoming_text_muted(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_local_chat_control_get_incoming_text_muted(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_permissions(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: chat_control_entity_id, type: String
    std::string_view chat_control_entity_id = gm::wire::codec::readValue<std::string_view>(__br);

    // field: options, type: enum PartyChatPermissionOptions
    gm_enums::PartyChatPermissionOptions options = gm::wire::codec::readValue<gm_enums::PartyChatPermissionOptions>(__br);

    auto&& __result = playfab_party_local_chat_control_set_permissions(chat_control_entity_id, options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_permissions(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_local_chat_control_get_permissions(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_input_muted(double muted)
{
    auto&& __result = playfab_party_local_chat_control_set_audio_input_muted(static_cast<bool>(muted));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_input_muted()
{
    auto&& __result = playfab_party_local_chat_control_get_audio_input_muted();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_text_to_speech_profile(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: type, type: enum PartySynthesizeTextToSpeechType
    gm_enums::PartySynthesizeTextToSpeechType type = gm::wire::codec::readValue<gm_enums::PartySynthesizeTextToSpeechType>(__br);

    // field: profile_identifier, type: String
    std::string_view profile_identifier = gm::wire::codec::readValue<std::string_view>(__br);

    auto&& __result = playfab_party_local_chat_control_set_text_to_speech_profile(type, profile_identifier);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_transcription_options(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: options, type: enum PartyVoiceChatTranscriptionOptions
    gm_enums::PartyVoiceChatTranscriptionOptions options = gm::wire::codec::readValue<gm_enums::PartyVoiceChatTranscriptionOptions>(__br);

    auto&& __result = playfab_party_local_chat_control_set_transcription_options(options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_send_text(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: target_chat_control_entity_ids, type: String[]
    std::vector<std::string_view> target_chat_control_entity_ids = gm::wire::codec::readVector<std::string_view>(__br);

    // field: text, type: String
    std::string_view text = gm::wire::codec::readValue<std::string_view>(__br);

    auto&& __result = playfab_party_local_chat_control_send_text(target_chat_control_entity_ids, text);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: configuration, type: struct PartyAudioFormatConfiguration
    gm_structs::PartyAudioFormatConfiguration configuration = gm::wire::codec::readValue<gm_structs::PartyAudioFormatConfiguration>(__br);

    auto&& __result = playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(configuration);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: configuration, type: struct PartyAudioFormatConfiguration
    gm_structs::PartyAudioFormatConfiguration configuration = gm::wire::codec::readValue<gm_structs::PartyAudioFormatConfiguration>(__br);

    auto&& __result = playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(configuration);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_render_stream(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: configuration, type: struct PartyAudioFormatConfiguration
    gm_structs::PartyAudioFormatConfiguration configuration = gm::wire::codec::readValue<gm_structs::PartyAudioFormatConfiguration>(__br);

    auto&& __result = playfab_party_local_chat_control_configure_audio_manipulation_render_stream(configuration);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_voice_stream()
{
    auto&& __result = playfab_party_local_chat_control_get_audio_manipulation_voice_stream();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_capture_stream()
{
    auto&& __result = playfab_party_local_chat_control_get_audio_manipulation_capture_stream();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_render_stream()
{
    auto&& __result = playfab_party_local_chat_control_get_audio_manipulation_render_stream();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_input(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_local_chat_control_get_audio_input();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyAudioDeviceSelection
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_output(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_local_chat_control_get_audio_output();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyAudioDeviceSelection
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_render_volume(char* chat_control_entity_id, double volume)
{
    auto&& __result = playfab_party_local_chat_control_set_audio_render_volume(chat_control_entity_id, static_cast<double>(volume));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_render_volume(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_local_chat_control_get_audio_render_volume(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles_count()
{
    auto&& __result = playfab_party_local_chat_control_get_available_text_to_speech_profiles_count();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles(double index, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_local_chat_control_get_available_text_to_speech_profiles(static_cast<std::uint32_t>(index));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyTextToSpeechProfileInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT char* __EXT_NATIVE__playfab_party_local_chat_control_get_language()
{
    static std::string __result;
    __result = playfab_party_local_chat_control_get_language();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_local_chat_indicator()
{
    auto&& __result = playfab_party_local_chat_control_get_local_chat_indicator();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_chat_indicator(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_local_chat_control_get_chat_indicator(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_encoder_bitrate()
{
    auto&& __result = playfab_party_local_chat_control_get_audio_encoder_bitrate();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_create_new_network(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: invitation_configuration, type: struct PartyInvitationConfiguration
    gm_structs::PartyInvitationConfiguration invitation_configuration = gm::wire::codec::readValue<gm_structs::PartyInvitationConfiguration>(__br);

    // field: network_configuration, type: struct PartyNetworkConfiguration
    gm_structs::PartyNetworkConfiguration network_configuration = gm::wire::codec::readValue<gm_structs::PartyNetworkConfiguration>(__br);

    auto&& __result = playfab_party_create_new_network(invitation_configuration, network_configuration);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_connect_to_network(char* serialized_network_descriptor)
{
    auto&& __result = playfab_party_connect_to_network(serialized_network_descriptor);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_remove_local_user()
{
    auto&& __result = playfab_party_network_remove_local_user();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_create_invitation(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: identifier, type: String
    std::string_view identifier = gm::wire::codec::readValue<std::string_view>(__br);

    // field: revocability, type: enum PartyInvitationRevocability
    gm_enums::PartyInvitationRevocability revocability = gm::wire::codec::readValue<gm_enums::PartyInvitationRevocability>(__br);

    // field: entity_ids, type: String[]
    std::vector<std::string_view> entity_ids = gm::wire::codec::readVector<std::string_view>(__br);

    auto&& __result = playfab_party_network_create_invitation(identifier, revocability, entity_ids);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_revoke_invitation()
{
    auto&& __result = playfab_party_network_revoke_invitation();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_get_invitations(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_network_get_invitations();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyInvitationInfo[]
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_destroy_endpoint()
{
    auto&& __result = playfab_party_network_destroy_endpoint();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_leave_network()
{
    auto&& __result = playfab_party_network_leave_network();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_get_endpoints(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_network_get_endpoints();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyEndpointInfo[]
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT char* __EXT_NATIVE__playfab_party_network_get_network_descriptor()
{
    static std::string __result;
    __result = playfab_party_network_get_network_descriptor();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_get_network_configuration(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_network_get_network_configuration();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyNetworkConfigurationInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_kick_device(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_network_kick_device(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_kick_user(char* entity_id)
{
    auto&& __result = playfab_party_network_kick_user(entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_disconnect_chat_control()
{
    auto&& __result = playfab_party_network_disconnect_chat_control();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_get_chat_controls(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_network_get_chat_controls();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: String[]
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_get_network_statistics(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_network_get_network_statistics();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyNetworkStatisticsInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_get_device_connection_type(char* chat_control_entity_id)
{
    auto&& __result = playfab_party_network_get_device_connection_type(chat_control_entity_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_authenticate_local_user(char* invitation_identifier)
{
    auto&& __result = playfab_party_network_authenticate_local_user(invitation_identifier);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_connect_chat_control()
{
    auto&& __result = playfab_party_network_connect_chat_control();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_network_create_endpoint()
{
    auto&& __result = playfab_party_network_create_endpoint();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_endpoint_send_message(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: data, type: Buffer
    gm::wire::GMBuffer data = __buffer_queue.front();
    __buffer_queue.pop();

    // field: data_length, type: UInt32
    std::uint32_t data_length = gm::wire::codec::readValue<std::uint32_t>(__br);

    // field: delivery_options, type: enum PartySendMessageOptions
    gm_enums::PartySendMessageOptions delivery_options = gm::wire::codec::readValue<gm_enums::PartySendMessageOptions>(__br);

    auto&& __result = playfab_party_endpoint_send_message(data, data_length, delivery_options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_endpoint_send_message_ext(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: endpoint_uids, type: UInt32[]
    std::vector<std::uint32_t> endpoint_uids = gm::wire::codec::readVector<std::uint32_t>(__br);

    // field: data, type: Buffer
    gm::wire::GMBuffer data = __buffer_queue.front();
    __buffer_queue.pop();

    // field: data_length, type: UInt32
    std::uint32_t data_length = gm::wire::codec::readValue<std::uint32_t>(__br);

    // field: delivery_options, type: enum PartySendMessageOptions
    gm_enums::PartySendMessageOptions delivery_options = gm::wire::codec::readValue<gm_enums::PartySendMessageOptions>(__br);

    auto&& __result = playfab_party_endpoint_send_message_ext(endpoint_uids, data, data_length, delivery_options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_endpoint_flush_messages(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: endpoint_uids, type: UInt32[]
    std::vector<std::uint32_t> endpoint_uids = gm::wire::codec::readVector<std::uint32_t>(__br);

    auto&& __result = playfab_party_endpoint_flush_messages(endpoint_uids);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_endpoint_get_endpoint_statistics(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: endpoint_uids, type: UInt32[]
    std::vector<std::uint32_t> endpoint_uids = gm::wire::codec::readVector<std::uint32_t>(__br);

    auto&& __result = playfab_party_endpoint_get_endpoint_statistics(endpoint_uids);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyEndpointStatisticsInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_info_message(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = playfab_party_info_message();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct PartyMessageInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_read_message(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: output, type: Buffer
    gm::wire::GMBuffer output = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: UInt32
    std::uint32_t offset = gm::wire::codec::readValue<std::uint32_t>(__br);

    auto&& __result = playfab_party_read_message(output, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_read_message_done()
{
    playfab_party_read_message_done();
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_read_messages_clear()
{
    playfab_party_read_messages_clear();
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_processing_state_changes()
{
    auto&& __result = playfab_party_processing_state_changes();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_regions_changed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_regions_changed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_destroy_local_user_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_destroy_local_user_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_create_new_network(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_create_new_network(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_connect_to_network_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_connect_to_network_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_create_endpoint_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_create_endpoint_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_endpoint_created(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_endpoint_created(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_endpoint_destroyed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_endpoint_destroyed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_chat_text_received(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_chat_text_received(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_authenticate_local_user_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_authenticate_local_user_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_local_user_removed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_local_user_removed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_leave_network_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_leave_network_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_network_destroyed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_network_destroyed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_network_configuration_made_available(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_network_configuration_made_available(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_remote_device_created(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_remote_device_created(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_remote_device_joined_network(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_remote_device_joined_network(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_remote_device_destroyed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_remote_device_destroyed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_remote_device_left_network(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_remote_device_left_network(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_chat_control_joined_network(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_chat_control_joined_network(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_chat_control_left_network(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_chat_control_left_network(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_chat_control_destroyed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_chat_control_destroyed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_chat_control_created(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_chat_control_created(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_connect_chat_control_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_connect_chat_control_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_create_chat_control_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_create_chat_control_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_local_chat_audio_input_changed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_local_chat_audio_input_changed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_set_chat_audio_input_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_set_chat_audio_input_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_set_chat_audio_output_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_set_chat_audio_output_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_local_chat_audio_output_changed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_local_chat_audio_output_changed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_voice_chat_transcription_received(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_voice_chat_transcription_received(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_set_transcription_options_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_set_transcription_options_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_synthesize_text_to_speech_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_synthesize_text_to_speech_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_set_text_to_speech_profile_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_set_text_to_speech_profile_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_set_language_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_set_language_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_invitation_created(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_invitation_created(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_unknown_state_change(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_unknown_state_change(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__playfab_party_set_callback_endpoint_message_received(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    playfab_party_set_callback_endpoint_message_received(callback);
    return 0;
}

