// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include <cstdint>
#include <string_view>
#include <vector>
#include <array>
#include <optional>
#include "core/GMExtWire.h"

namespace gm_consts
{
    inline constexpr std::uint32_t PARTY_MAX_NETWORK_CONFIGURATION_MAX_DEVICE_COUNT = 128;
    inline constexpr std::uint32_t PARTY_MAX_DIRECT_PEER_CONNECTIONS_PER_DEVICE = 7;
    inline constexpr std::uint32_t PARTY_MAX_NETWORK_CONFIGURATION_MAX_ENDPOINTS_PER_DEVICE_COUNT = 32;
    inline constexpr std::uint32_t PARTY_MAX_LOCAL_USERS_PER_DEVICE_COUNT = 8;
    inline constexpr std::uint32_t PARTY_OPAQUE_CONNECTION_INFORMATION_BYTE_COUNT = 300;
    inline constexpr std::uint32_t PARTY_MAX_INVITATION_IDENTIFIER_STRING_LENGTH = 127;
    inline constexpr std::uint32_t PARTY_MAX_INVITATION_ENTITY_ID_COUNT = 1024;
    inline constexpr std::uint32_t PARTY_MAX_ENTITY_ID_STRING_LENGTH = 20;
    inline constexpr std::uint32_t PARTY_NETWORK_IDENTIFIER_STRING_LENGTH = 36;
    inline constexpr std::uint32_t PARTY_MAX_REGION_NAME_STRING_LENGTH = 19;
    inline constexpr std::uint32_t PARTY_MAX_SERIALIZED_NETWORK_DESCRIPTOR_STRING_LENGTH = 448;
    inline constexpr std::uint32_t PARTY_MAX_AUDIO_DEVICE_IDENTIFIER_STRING_LENGTH = 999;
    inline constexpr std::uint32_t PARTY_MAX_LANGUAGE_CODE_STRING_LENGTH = 84;
    inline constexpr std::uint32_t PARTY_MAX_CHAT_TEXT_MESSAGE_STRING_LENGTH = 1023;
    inline constexpr std::uint32_t PARTY_MAX_CHAT_TRANSCRIPTION_MESSAGE_STRING_LENGTH = 1023;
    inline constexpr std::uint32_t PARTY_MAX_TEXT_TO_SPEECH_PROFILE_IDENTIFIER_STRING_LENGTH = 255;
    inline constexpr std::uint32_t PARTY_MAX_TEXT_TO_SPEECH_PROFILE_NAME_STRING_LENGTH = 127;
    inline constexpr std::uint32_t PARTY_MAX_TEXT_TO_SPEECH_INPUT_STRING_LENGTH = 1023;
    inline constexpr std::int32_t PARTY_MIN_SEND_MESSAGE_QUEUING_PRIORITY = -5;
    inline constexpr std::int32_t PARTY_CHAT_SEND_MESSAGE_QUEUING_PRIORITY = -3;
    inline constexpr std::int32_t PARTY_DEFAULT_SEND_MESSAGE_QUEUING_PRIORITY = 0;
    inline constexpr std::int32_t PARTY_MAX_SEND_MESSAGE_QUEUING_PRIORITY = 5;
}


namespace gm_enums
{
    enum class PartyStateChangeType : std::int32_t
    {
        REGIONS_CHANGED = 0,
        DESTROY_LOCAL_USER_COMPLETED = 1,
        CREATE_NEW_NETWORK_COMPLETED = 2,
        CONNECT_TO_NETWORK_COMPLETED = 3,
        AUTHENTICATE_LOCAL_USER_COMPLETED = 4,
        NETWORK_CONFIGURATION_MADE_AVAILABLE = 5,
        NETWORK_DESCRIPTOR_CHANGED = 6,
        LOCAL_USER_REMOVED = 7,
        REMOVE_LOCAL_USER_COMPLETED = 8,
        LOCAL_USER_KICKED = 9,
        CREATE_ENDPOINT_COMPLETED = 10,
        DESTROY_ENDPOINT_COMPLETED = 11,
        ENDPOINT_CREATED = 12,
        ENDPOINT_DESTROYED = 13,
        REMOTE_DEVICE_CREATED = 14,
        REMOTE_DEVICE_DESTROYED = 15,
        REMOTE_DEVICE_JOINED_NETWORK = 16,
        REMOTE_DEVICE_LEFT_NETWORK = 17,
        DEVICE_PROPERTIES_CHANGED = 18,
        LEAVE_NETWORK_COMPLETED = 19,
        NETWORK_DESTROYED = 20,
        ENDPOINT_MESSAGE_RECEIVED = 21,
        DATA_BUFFERS_RETURNED = 22,
        ENDPOINT_PROPERTIES_CHANGED = 23,
        SYNCHRONIZE_MESSAGES_BETWEEN_ENDPOINTS_COMPLETED = 26,
        NETWORK_PROPERTIES_CHANGED = 27,
        KICK_DEVICE_COMPLETED = 28,
        KICK_USER_COMPLETED = 29,
        CREATE_CHAT_CONTROL_COMPLETED = 31,
        DESTROY_CHAT_CONTROL_COMPLETED = 32,
        CHAT_CONTROL_CREATED = 33,
        CHAT_CONTROL_DESTROYED = 34,
        SET_CHAT_AUDIO_ENCODER_BITRATE_COMPLETED = 35,
        CHAT_TEXT_RECEIVED = 36,
        VOICE_CHAT_TRANSCRIPTION_RECEIVED = 37,
        SET_CHAT_AUDIO_INPUT_COMPLETED = 38,
        SET_CHAT_AUDIO_OUTPUT_COMPLETED = 39,
        LOCAL_CHAT_AUDIO_INPUT_CHANGED = 40,
        LOCAL_CHAT_AUDIO_OUTPUT_CHANGED = 41,
        SET_TEXT_TO_SPEECH_PROFILE_COMPLETED = 42,
        SYNTHESIZE_TEXT_TO_SPEECH_COMPLETED = 43,
        CHAT_CONTROL_PROPERTIES_CHANGED = 45,
        CHAT_CONTROL_JOINED_NETWORK = 46,
        CHAT_CONTROL_LEFT_NETWORK = 47,
        CONNECT_CHAT_CONTROL_COMPLETED = 48,
        DISCONNECT_CHAT_CONTROL_COMPLETED = 49,
        POPULATE_AVAILABLE_TEXT_TO_SPEECH_PROFILES_COMPLETED = 50,
        CREATE_INVITATION_COMPLETED = 51,
        REVOKE_INVITATION_COMPLETED = 52,
        INVITATION_CREATED = 53,
        INVITATION_DESTROYED = 54,
        SET_LANGUAGE_COMPLETED = 55,
        SET_TRANSCRIPTION_OPTIONS_COMPLETED = 56,
        SET_TEXT_CHAT_OPTIONS_COMPLETED = 57,
        CONFIGURE_AUDIO_MANIPULATION_VOICE_STREAM_COMPLETED = 58,
        CONFIGURE_AUDIO_MANIPULATION_CAPTURE_STREAM_COMPLETED = 59,
        CONFIGURE_AUDIO_MANIPULATION_RENDER_STREAM_COMPLETED = 60
    };

    enum class PartyStateChangeResult : std::int32_t
    {
        PARTY_STATE_CHANGE_RESULT_SUCCEEDED = 0,
        PARTY_STATE_CHANGE_RESULT_UNKNOWN_ERROR = 1,
        PARTY_STATE_CHANGE_RESULT_CANCELED_BY_TITLE = 2,
        PARTY_STATE_CHANGE_RESULT_INTERNET_CONNECTIVITY_ERROR = 3,
        PARTY_STATE_CHANGE_RESULT_PARTY_SERVICE_ERROR = 4,
        PARTY_STATE_CHANGE_RESULT_NO_SERVERS_AVAILABLE = 5,
        PARTY_STATE_CHANGE_RESULT_USER_NOT_AUTHORIZED = 6,
        PARTY_STATE_CHANGE_RESULT_USER_CREATE_NETWORK_THROTTLED = 7,
        PARTY_STATE_CHANGE_RESULT_TITLE_NOT_ENABLED_FOR_PARTY = 8,
        PARTY_STATE_CHANGE_RESULT_NETWORK_LIMIT_REACHED = 10,
        PARTY_STATE_CHANGE_RESULT_NETWORK_NO_LONGER_EXISTS = 11,
        PARTY_STATE_CHANGE_RESULT_NETWORK_NOT_JOINABLE = 12,
        PARTY_STATE_CHANGE_RESULT_VERSION_MISMATCH = 13,
        PARTY_STATE_CHANGE_RESULT_LEAVE_NETWORK_CALLED = 14,
        PARTY_STATE_CHANGE_RESULT_FAILED_TO_BIND_TO_LOCAL_UDP_SOCKET = 15
    };

    enum class PartyLocalUserRemovedReason : std::int32_t
    {
        AUTHENTICATION_FAILED = 0,
        REMOVE_LOCAL_USER = 1,
        DESTROY_LOCAL_USER = 2,
        DESTROY_NETWORK = 3
    };

    enum class PartyDestroyedReason : std::int32_t
    {
        REQUESTED = 0,
        DISCONNECTED = 1,
        KICKED = 2,
        DEVICE_LOST_AUTHENTICATION = 3,
        CREATION_FAILED = 4
    };

    enum class PartyTextChatFilterLevel : std::int32_t
    {
        FAMILY_FRIENDLY = 0,
        MEDIUM = 1,
        MATURE = 2
    };

    enum class PartyOption : std::int32_t
    {
        LOCAL_UDP_SOCKET_BIND_ADDRESS = 0,
        LOCAL_DEVICE_DIRECT_PEER_CONNECTIVITY_OPTIONS_MASK = 1,
        TEXT_CHAT_FILTER_LEVEL = 2
    };

    enum class PartyThreadId : std::int32_t
    {
        AUDIO = 0,
        NETWORKING = 1
    };

    enum class PartyWorkMode : std::int32_t
    {
        AUTOMATIC = 0,
        MANUAL = 1
    };

    enum class PartySendMessageOptions : std::int32_t
    {
        DEFAULT = 0,
        GUARANTEED_DELIVERY = 1,
        BEST_EFFORT_DELIVERY = 0,
        SEQUENTIAL_DELIVERY = 2,
        NONSEQUENTIAL_DELIVERY = 0,
        COPY_DATA_BUFFERS = 0,
        DONT_COPY_DATA_BUFFERS = 4,
        COALESCE_OPPORTUNISTICALLY = 0,
        ALWAYS_COALESCE_UNTIL_FLUSHED = 8,
        REQUIRE_TIMELY_ACKNOWLEDGEMENT = 0,
        ALLOW_LAZY_ACKNOWLEDGEMENT = 16
    };

    enum class PartyMessageReceivedOptions : std::int32_t
    {
        NONE = 0,
        GUARANTEED_DELIVERY = 1,
        SEQUENTIAL_DELIVERY = 2,
        REQUIRED_FRAGMENTATION = 4
    };

    enum class PartyCancelMessagesFilterExpression : std::int32_t
    {
        NONE = 0,
        IDENTITY_AND_MASK_EQUALS_MATCH_VALUE = 1,
        IDENTITY_AND_MASK_DOES_NOT_EQUAL_MATCH_VALUE = 2
    };

    enum class PartySynchronizeMessagesBetweenEndpointsOptions : std::int32_t
    {
        NONE = 0,
        SYNCHRONIZE_MESSAGES_WITH_SHARED_PROPERTIES = 1
    };

    enum class PartyNetworkStatistic : std::int32_t
    {
        AVERAGE_RELAY_SERVER_ROUND_TRIP_LATENCY_IN_MILLISECONDS = 0,
        SENT_PROTOCOL_PACKETS = 1,
        SENT_PROTOCOL_BYTES = 2,
        RETRIED_PROTOCOL_PACKETS = 3,
        RETRIED_PROTOCOL_BYTES = 4,
        DROPPED_PROTOCOL_PACKETS = 5,
        RECEIVED_PROTOCOL_PACKETS = 6,
        RECEIVED_PROTOCOL_BYTES = 7,
        CURRENTLY_QUEUED_SEND_MESSAGES = 8,
        CURRENTLY_QUEUED_SEND_MESSAGE_BYTES = 9,
        CURRENTLY_ACTIVE_SEND_MESSAGES = 10,
        CURRENTLY_ACTIVE_SEND_MESSAGE_BYTES = 11,
        TIMED_OUT_SEND_MESSAGES = 12,
        TIMED_OUT_SEND_MESSAGE_BYTES = 13,
        CANCELED_SEND_MESSAGES = 14,
        CANCELED_SEND_MESSAGE_BYTES = 15
    };

    enum class PartyEndpointStatistic : std::int32_t
    {
        CURRENTLY_QUEUED_SEND_MESSAGES = 0,
        CURRENTLY_QUEUED_SEND_MESSAGE_BYTES = 1,
        CURRENTLY_ACTIVE_SEND_MESSAGES = 2,
        CURRENTLY_ACTIVE_SEND_MESSAGE_BYTES = 3,
        TIMED_OUT_SEND_MESSAGES = 4,
        TIMED_OUT_SEND_MESSAGE_BYTES = 5,
        CANCELED_SEND_MESSAGES = 6,
        CANCELED_SEND_MESSAGE_BYTES = 7,
        AVERAGE_DEVICE_ROUND_TRIP_LATENCY_IN_MILLISECONDS = 8
    };

    enum class PartyInvitationRevocability : std::int32_t
    {
        CREATOR = 0,
        ANYONE = 1
    };

    enum class PartyChatPermissionOptions : std::int32_t
    {
        NONE = 0,
        SEND_MICROPHONE_AUDIO = 1,
        SEND_TEXT_TO_SPEECH_AUDIO = 2,
        SEND_AUDIO = 3,
        RECEIVE_MICROPHONE_AUDIO = 4,
        RECEIVE_TEXT_TO_SPEECH_AUDIO = 8,
        RECEIVE_AUDIO = 12,
        RECEIVE_TEXT = 16
    };

    enum class PartyAudioDeviceSelectionType : std::int32_t
    {
        NONE = 0,
        SYSTEM_DEFAULT = 1,
        PLATFORM_USER_DEFAULT = 2,
        MANUAL = 3
    };

    enum class PartyAudioInputState : std::int32_t
    {
        NO_INPUT = 0,
        INITIALIZED = 1,
        NOT_FOUND = 2,
        USER_CONSENT_DENIED = 3,
        UNSUPPORTED_FORMAT = 4,
        ALREADY_IN_USE = 5,
        UNKNOWN_ERROR = 6
    };

    enum class PartyAudioOutputState : std::int32_t
    {
        NO_OUTPUT = 0,
        INITIALIZED = 1,
        NOT_FOUND = 2,
        UNSUPPORTED_FORMAT = 3,
        ALREADY_IN_USE = 4,
        UNKNOWN_ERROR = 5
    };

    enum class PartyLocalChatControlChatIndicator : std::int32_t
    {
        SILENT = 0,
        TALKING = 1,
        AUDIO_INPUT_MUTED = 2,
        NO_AUDIO_INPUT = 3
    };

    enum class PartyChatControlChatIndicator : std::int32_t
    {
        SILENT = 0,
        TALKING = 1,
        INCOMING_VOICE_DISABLED = 2,
        INCOMING_COMMUNICATIONS_MUTED = 3,
        NO_REMOTE_INPUT = 4,
        REMOTE_AUDIO_INPUT_MUTED = 5
    };

    enum class PartyGender : std::int32_t
    {
        NEUTRAL = 0,
        FEMALE = 1,
        MALE = 2
    };

    enum class PartyAudioSourceType : std::int32_t
    {
        MICROPHONE = 0,
        TEXT_TO_SPEECH = 1
    };

    enum class PartyVoiceChatTranscriptionPhraseType : std::int32_t
    {
        HYPOTHESIS = 0,
        FINAL = 1
    };

    enum class PartyVoiceChatTranscriptionOptions : std::int32_t
    {
        NONE = 0,
        TRANSCRIBE_SELF = 1,
        TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_MATCHING_LANGUAGES = 2,
        TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_NON_MATCHING_LANGUAGES = 4,
        DISABLE_HYPOTHESIS_PHRASES = 8,
        TRANSLATE_TO_LOCAL_LANGUAGE = 16,
        DISABLE_PROFANITY_MASKING = 32,
        TRANSCRIBE_SELF_REGARDLESS_OF_NETWORK_STATE = 64
    };

    enum class PartyTextChatOptions : std::int32_t
    {
        NONE = 0,
        TRANSLATE_TO_LOCAL_LANGUAGE = 1,
        FILTER_OFFENSIVE_TEXT = 2
    };

    enum class PartyTranslationReceivedOptions : std::int32_t
    {
        NONE = 0,
        TRUNCATED = 1
    };

    enum class PartySynthesizeTextToSpeechType : std::int32_t
    {
        NARRATION = 0,
        VOICE_CHAT = 1
    };

    enum class PartyAudioSampleType : std::int32_t
    {
        INTEGER = 0,
        FLOAT = 1
    };

    enum class PartyLocalUdpSocketBindAddressOptions : std::int32_t
    {
        NONE = 0,
        EXCLUDE_GAME_CORE_PREFERRED_UDP_MULTIPLAYER_PORT = 1
    };

    enum class PartyDirectPeerConnectivityOptions : std::int32_t
    {
        NONE = 0,
        SAME_PLATFORM_TYPE = 1,
        DIFFERENT_PLATFORM_TYPE = 2,
        ANY_PLATFORM_TYPE = 3,
        SAME_ENTITY_LOGIN_PROVIDER = 4,
        DIFFERENT_ENTITY_LOGIN_PROVIDER = 8,
        ANY_ENTITY_LOGIN_PROVIDER = 12
    };

    enum class PartyDeviceConnectionType : std::int32_t
    {
        RELAY_SERVER = 0,
        DIRECT_PEER_CONNECTION = 1
    };

    enum class PartyChatTextReceivedOptions : std::int32_t
    {
        NONE = 0,
        FILTERED_OFFENSIVE_TERMS = 1,
        FILTERED_ENTIRE_MESSAGE = 2,
        FILTERED_DUE_TO_ERROR = 4
    };

    enum class PartyVoiceAudioOptions : std::int32_t
    {
        NONE = 0,
        NOISE_SUPPRESSION = 1
    };

    enum class PartyExtensionError : std::int32_t
    {
        NONE = 0,
        NOT_INITIALIZED = -1,
        NO_LOCAL_USER = -2,
        NO_CHAT_CONTROL = -3,
        NO_NETWORK = -4,
        NO_ENDPOINT = -5,
        NOT_FOUND = -6,
        INVALID_ARGUMENT = -7
    };

}


namespace gm_structs
{
    struct PartyRegionInfo;
    struct PartyAudioDeviceSelection;
    struct PartyTextToSpeechProfileInfo;
    struct PartyEndpointInfo;
    struct PartyInvitationInfo;
    struct PartyNetworkConfigurationInfo;
    struct PartyNetworkStatisticsInfo;
    struct PartyEndpointStatisticsInfo;
    struct PartyInvitationConfiguration;
    struct PartyNetworkConfiguration;
    struct PartyAudioFormatConfiguration;
    struct PartyMessageInfo;

    struct PartyRegionInfo
    {
        std::string region_name;
        std::uint32_t round_trip_latency_in_milliseconds;
    };

    struct PartyAudioDeviceSelection
    {
        gm_enums::PartyAudioDeviceSelectionType selection_type;
        std::string selection_context;
        std::string device_id;
    };

    struct PartyTextToSpeechProfileInfo
    {
        gm_enums::PartyGender gender;
        std::string identifier;
        std::string language_code;
        std::string name;
    };

    struct PartyEndpointInfo
    {
        std::uint32_t uid;
        std::string entity_id;
    };

    struct PartyInvitationInfo
    {
        std::string creator_entity_id;
        std::vector<std::string> entity_ids;
        std::string identifier;
        gm_enums::PartyInvitationRevocability revocability;
    };

    struct PartyNetworkConfigurationInfo
    {
        std::uint32_t max_user_count;
        std::uint32_t max_device_count;
        std::uint32_t max_users_per_device_count;
        std::uint32_t max_devices_per_user_count;
        std::uint32_t max_endpoints_per_device_count;
        gm_enums::PartyDirectPeerConnectivityOptions direct_peer_connectivity_options;
    };

    struct PartyNetworkStatisticsInfo
    {
        std::int64_t average_relay_server_round_trip_latency_in_milliseconds;
        std::int64_t sent_protocol_packets;
        std::int64_t sent_protocol_bytes;
        std::int64_t retried_protocol_packets;
        std::int64_t retried_protocol_bytes;
        std::int64_t dropped_protocol_packets;
        std::int64_t received_protocol_packets;
        std::int64_t received_protocol_bytes;
        std::int64_t currently_queued_send_messages;
        std::int64_t currently_queued_send_message_bytes;
        std::int64_t currently_active_send_messages;
        std::int64_t currently_active_send_message_bytes;
        std::int64_t timed_out_send_messages;
        std::int64_t timed_out_send_message_bytes;
        std::int64_t canceled_send_messages;
        std::int64_t canceled_send_message_bytes;
    };

    struct PartyEndpointStatisticsInfo
    {
        std::int64_t currently_queued_send_messages;
        std::int64_t currently_queued_send_message_bytes;
        std::int64_t currently_active_send_messages;
        std::int64_t currently_active_send_message_bytes;
        std::int64_t timed_out_send_messages;
        std::int64_t timed_out_send_message_bytes;
        std::int64_t canceled_send_messages;
        std::int64_t canceled_send_message_bytes;
        std::int64_t average_device_round_trip_latency_in_milliseconds;
    };

    struct PartyInvitationConfiguration
    {
        std::vector<std::string> entity_ids;
        std::string identifier;
        gm_enums::PartyInvitationRevocability revocability;
    };

    struct PartyNetworkConfiguration
    {
        std::uint32_t max_user_count;
        std::uint32_t max_device_count;
        std::uint32_t max_users_per_device_count;
        std::uint32_t max_devices_per_user_count;
        std::uint32_t max_endpoints_per_device_count;
        gm_enums::PartyDirectPeerConnectivityOptions direct_peer_connectivity_options;
    };

    struct PartyAudioFormatConfiguration
    {
        std::uint32_t samples_per_second;
        std::uint32_t channel_mask;
        std::uint32_t channel_count;
        std::uint32_t bits_per_sample;
        gm_enums::PartyAudioSampleType sample_type;
        bool interleaved;
        std::uint32_t max_total_audio_buffer_size_in_milliseconds;
    };

    struct PartyMessageInfo
    {
        bool available;
        gm_structs::PartyEndpointInfo sender_endpoint;
        std::vector<gm_structs::PartyEndpointInfo> receiver_endpoints;
        gm_enums::PartyMessageReceivedOptions options;
        std::uint32_t size;
    };

}

namespace gm::wire::codec
{
    template<>
    inline void writeValue<gm_structs::PartyRegionInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyRegionInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.region_name);
        gm::wire::codec::writeValue(_buf, obj.round_trip_latency_in_milliseconds);
    }

    template<>
    inline gm_structs::PartyRegionInfo readValue<gm_structs::PartyRegionInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyRegionInfo obj;
        obj.region_name = gm::wire::codec::readValue<std::string>(_buf);
        obj.round_trip_latency_in_milliseconds = gm::wire::codec::readValue<std::uint32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyAudioDeviceSelection>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyAudioDeviceSelection& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.selection_type);
        gm::wire::codec::writeValue(_buf, obj.selection_context);
        gm::wire::codec::writeValue(_buf, obj.device_id);
    }

    template<>
    inline gm_structs::PartyAudioDeviceSelection readValue<gm_structs::PartyAudioDeviceSelection>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyAudioDeviceSelection obj;
        obj.selection_type = gm::wire::codec::readValue<gm_enums::PartyAudioDeviceSelectionType>(_buf);
        obj.selection_context = gm::wire::codec::readValue<std::string>(_buf);
        obj.device_id = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyTextToSpeechProfileInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyTextToSpeechProfileInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.gender);
        gm::wire::codec::writeValue(_buf, obj.identifier);
        gm::wire::codec::writeValue(_buf, obj.language_code);
        gm::wire::codec::writeValue(_buf, obj.name);
    }

    template<>
    inline gm_structs::PartyTextToSpeechProfileInfo readValue<gm_structs::PartyTextToSpeechProfileInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyTextToSpeechProfileInfo obj;
        obj.gender = gm::wire::codec::readValue<gm_enums::PartyGender>(_buf);
        obj.identifier = gm::wire::codec::readValue<std::string>(_buf);
        obj.language_code = gm::wire::codec::readValue<std::string>(_buf);
        obj.name = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyEndpointInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyEndpointInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.uid);
        gm::wire::codec::writeValue(_buf, obj.entity_id);
    }

    template<>
    inline gm_structs::PartyEndpointInfo readValue<gm_structs::PartyEndpointInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyEndpointInfo obj;
        obj.uid = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.entity_id = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyInvitationInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyInvitationInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.creator_entity_id);
        gm::wire::codec::writeValue(_buf, obj.entity_ids);
        gm::wire::codec::writeValue(_buf, obj.identifier);
        gm::wire::codec::writeValue(_buf, obj.revocability);
    }

    template<>
    inline gm_structs::PartyInvitationInfo readValue<gm_structs::PartyInvitationInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyInvitationInfo obj;
        obj.creator_entity_id = gm::wire::codec::readValue<std::string>(_buf);
        obj.entity_ids = gm::wire::codec::readVector<std::string>(_buf);
        obj.identifier = gm::wire::codec::readValue<std::string>(_buf);
        obj.revocability = gm::wire::codec::readValue<gm_enums::PartyInvitationRevocability>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyNetworkConfigurationInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyNetworkConfigurationInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.max_user_count);
        gm::wire::codec::writeValue(_buf, obj.max_device_count);
        gm::wire::codec::writeValue(_buf, obj.max_users_per_device_count);
        gm::wire::codec::writeValue(_buf, obj.max_devices_per_user_count);
        gm::wire::codec::writeValue(_buf, obj.max_endpoints_per_device_count);
        gm::wire::codec::writeValue(_buf, obj.direct_peer_connectivity_options);
    }

    template<>
    inline gm_structs::PartyNetworkConfigurationInfo readValue<gm_structs::PartyNetworkConfigurationInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyNetworkConfigurationInfo obj;
        obj.max_user_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_device_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_users_per_device_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_devices_per_user_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_endpoints_per_device_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.direct_peer_connectivity_options = gm::wire::codec::readValue<gm_enums::PartyDirectPeerConnectivityOptions>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyNetworkStatisticsInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyNetworkStatisticsInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.average_relay_server_round_trip_latency_in_milliseconds);
        gm::wire::codec::writeValue(_buf, obj.sent_protocol_packets);
        gm::wire::codec::writeValue(_buf, obj.sent_protocol_bytes);
        gm::wire::codec::writeValue(_buf, obj.retried_protocol_packets);
        gm::wire::codec::writeValue(_buf, obj.retried_protocol_bytes);
        gm::wire::codec::writeValue(_buf, obj.dropped_protocol_packets);
        gm::wire::codec::writeValue(_buf, obj.received_protocol_packets);
        gm::wire::codec::writeValue(_buf, obj.received_protocol_bytes);
        gm::wire::codec::writeValue(_buf, obj.currently_queued_send_messages);
        gm::wire::codec::writeValue(_buf, obj.currently_queued_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.currently_active_send_messages);
        gm::wire::codec::writeValue(_buf, obj.currently_active_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.timed_out_send_messages);
        gm::wire::codec::writeValue(_buf, obj.timed_out_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.canceled_send_messages);
        gm::wire::codec::writeValue(_buf, obj.canceled_send_message_bytes);
    }

    template<>
    inline gm_structs::PartyNetworkStatisticsInfo readValue<gm_structs::PartyNetworkStatisticsInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyNetworkStatisticsInfo obj;
        obj.average_relay_server_round_trip_latency_in_milliseconds = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.sent_protocol_packets = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.sent_protocol_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.retried_protocol_packets = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.retried_protocol_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.dropped_protocol_packets = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.received_protocol_packets = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.received_protocol_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_queued_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_queued_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_active_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_active_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.timed_out_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.timed_out_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.canceled_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.canceled_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyEndpointStatisticsInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyEndpointStatisticsInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.currently_queued_send_messages);
        gm::wire::codec::writeValue(_buf, obj.currently_queued_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.currently_active_send_messages);
        gm::wire::codec::writeValue(_buf, obj.currently_active_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.timed_out_send_messages);
        gm::wire::codec::writeValue(_buf, obj.timed_out_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.canceled_send_messages);
        gm::wire::codec::writeValue(_buf, obj.canceled_send_message_bytes);
        gm::wire::codec::writeValue(_buf, obj.average_device_round_trip_latency_in_milliseconds);
    }

    template<>
    inline gm_structs::PartyEndpointStatisticsInfo readValue<gm_structs::PartyEndpointStatisticsInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyEndpointStatisticsInfo obj;
        obj.currently_queued_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_queued_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_active_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.currently_active_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.timed_out_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.timed_out_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.canceled_send_messages = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.canceled_send_message_bytes = gm::wire::codec::readValue<std::int64_t>(_buf);
        obj.average_device_round_trip_latency_in_milliseconds = gm::wire::codec::readValue<std::int64_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyInvitationConfiguration>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyInvitationConfiguration& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.entity_ids);
        gm::wire::codec::writeValue(_buf, obj.identifier);
        gm::wire::codec::writeValue(_buf, obj.revocability);
    }

    template<>
    inline gm_structs::PartyInvitationConfiguration readValue<gm_structs::PartyInvitationConfiguration>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyInvitationConfiguration obj;
        obj.entity_ids = gm::wire::codec::readVector<std::string>(_buf);
        obj.identifier = gm::wire::codec::readValue<std::string>(_buf);
        obj.revocability = gm::wire::codec::readValue<gm_enums::PartyInvitationRevocability>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyNetworkConfiguration>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyNetworkConfiguration& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.max_user_count);
        gm::wire::codec::writeValue(_buf, obj.max_device_count);
        gm::wire::codec::writeValue(_buf, obj.max_users_per_device_count);
        gm::wire::codec::writeValue(_buf, obj.max_devices_per_user_count);
        gm::wire::codec::writeValue(_buf, obj.max_endpoints_per_device_count);
        gm::wire::codec::writeValue(_buf, obj.direct_peer_connectivity_options);
    }

    template<>
    inline gm_structs::PartyNetworkConfiguration readValue<gm_structs::PartyNetworkConfiguration>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyNetworkConfiguration obj;
        obj.max_user_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_device_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_users_per_device_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_devices_per_user_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.max_endpoints_per_device_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.direct_peer_connectivity_options = gm::wire::codec::readValue<gm_enums::PartyDirectPeerConnectivityOptions>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyAudioFormatConfiguration>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyAudioFormatConfiguration& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.samples_per_second);
        gm::wire::codec::writeValue(_buf, obj.channel_mask);
        gm::wire::codec::writeValue(_buf, obj.channel_count);
        gm::wire::codec::writeValue(_buf, obj.bits_per_sample);
        gm::wire::codec::writeValue(_buf, obj.sample_type);
        gm::wire::codec::writeValue(_buf, obj.interleaved);
        gm::wire::codec::writeValue(_buf, obj.max_total_audio_buffer_size_in_milliseconds);
    }

    template<>
    inline gm_structs::PartyAudioFormatConfiguration readValue<gm_structs::PartyAudioFormatConfiguration>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyAudioFormatConfiguration obj;
        obj.samples_per_second = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.channel_mask = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.channel_count = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.bits_per_sample = gm::wire::codec::readValue<std::uint32_t>(_buf);
        obj.sample_type = gm::wire::codec::readValue<gm_enums::PartyAudioSampleType>(_buf);
        obj.interleaved = gm::wire::codec::readValue<bool>(_buf);
        obj.max_total_audio_buffer_size_in_milliseconds = gm::wire::codec::readValue<std::uint32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::PartyMessageInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::PartyMessageInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.available);
        gm::wire::codec::writeValue(_buf, obj.sender_endpoint);
        gm::wire::codec::writeValue(_buf, obj.receiver_endpoints);
        gm::wire::codec::writeValue(_buf, obj.options);
        gm::wire::codec::writeValue(_buf, obj.size);
    }

    template<>
    inline gm_structs::PartyMessageInfo readValue<gm_structs::PartyMessageInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::PartyMessageInfo obj;
        obj.available = gm::wire::codec::readValue<bool>(_buf);
        obj.sender_endpoint = gm::wire::codec::readValue<gm_structs::PartyEndpointInfo>(_buf);
        obj.receiver_endpoints = gm::wire::codec::readVector<gm_structs::PartyEndpointInfo>(_buf);
        obj.options = gm::wire::codec::readValue<gm_enums::PartyMessageReceivedOptions>(_buf);
        obj.size = gm::wire::codec::readValue<std::uint32_t>(_buf);
        return obj;
    }

}

namespace gm::wire::details
{
    template<>
    struct gm_struct_traits<gm_structs::PartyRegionInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 0;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyAudioDeviceSelection>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 1;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyTextToSpeechProfileInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 2;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyEndpointInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 3;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyInvitationInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 4;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyNetworkConfigurationInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 5;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyNetworkStatisticsInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 6;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyEndpointStatisticsInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 7;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyInvitationConfiguration>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 8;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyNetworkConfiguration>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 9;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyAudioFormatConfiguration>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 10;
    };

    template<>
    struct gm_struct_traits<gm_structs::PartyMessageInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 11;
    };

}

std::int32_t playfab_party_last_error();
std::string playfab_party_get_error_message(std::int32_t error);
bool playfab_party_initialize(std::string_view title_id);
void playfab_party_cleanup();
bool playfab_party_is_initialized();
void playfab_party_extension_finish();
std::vector<gm_structs::PartyRegionInfo> playfab_party_get_regions();
bool playfab_party_create_local_user(std::string_view entity_id, std::string_view entity_token);
std::string playfab_party_local_user_get_entity_id();
bool playfab_party_local_user_update_entity_token(std::string_view entity_token);
bool playfab_party_create_local_chat_control(std::string_view language_code);
bool playfab_party_destroy_local_chat_control();
std::string playfab_party_local_chat_control_get_entity_id();
bool playfab_party_local_chat_control_synthesize_text_to_speech(gm_enums::PartySynthesizeTextToSpeechType type, std::string_view text);
bool playfab_party_local_chat_control_set_audio_input(gm_enums::PartyAudioDeviceSelectionType selection_type, std::string_view device_id);
bool playfab_party_local_chat_control_set_audio_output(gm_enums::PartyAudioDeviceSelectionType selection_type, std::string_view device_id);
bool playfab_party_local_chat_control_populate_available_text_to_speech_profiles();
bool playfab_party_local_chat_control_set_text_chat_options(gm_enums::PartyTextChatOptions options);
bool playfab_party_local_chat_control_set_voice_audio_options(gm_enums::PartyVoiceAudioOptions options);
bool playfab_party_local_chat_control_set_language(std::string_view language_code);
bool playfab_party_local_chat_control_set_audio_encoder_bitrate(std::uint32_t bitrate);
bool playfab_party_local_chat_control_set_incoming_audio_muted(std::string_view chat_control_entity_id, bool muted);
bool playfab_party_local_chat_control_get_incoming_audio_muted(std::string_view chat_control_entity_id);
bool playfab_party_local_chat_control_set_incoming_text_muted(std::string_view chat_control_entity_id, bool muted);
bool playfab_party_local_chat_control_get_incoming_text_muted(std::string_view chat_control_entity_id);
bool playfab_party_local_chat_control_set_permissions(std::string_view chat_control_entity_id, gm_enums::PartyChatPermissionOptions options);
std::int32_t playfab_party_local_chat_control_get_permissions(std::string_view chat_control_entity_id);
bool playfab_party_local_chat_control_set_audio_input_muted(bool muted);
bool playfab_party_local_chat_control_get_audio_input_muted();
bool playfab_party_local_chat_control_set_text_to_speech_profile(gm_enums::PartySynthesizeTextToSpeechType type, std::string_view profile_identifier);
bool playfab_party_local_chat_control_set_transcription_options(gm_enums::PartyVoiceChatTranscriptionOptions options);
bool playfab_party_local_chat_control_send_text(const std::vector<std::string_view>& target_chat_control_entity_ids, std::string_view text);
bool playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(const gm_structs::PartyAudioFormatConfiguration& configuration);
bool playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(const gm_structs::PartyAudioFormatConfiguration& configuration);
bool playfab_party_local_chat_control_configure_audio_manipulation_render_stream(const gm_structs::PartyAudioFormatConfiguration& configuration);
bool playfab_party_local_chat_control_get_audio_manipulation_voice_stream();
bool playfab_party_local_chat_control_get_audio_manipulation_capture_stream();
bool playfab_party_local_chat_control_get_audio_manipulation_render_stream();
gm_structs::PartyAudioDeviceSelection playfab_party_local_chat_control_get_audio_input();
gm_structs::PartyAudioDeviceSelection playfab_party_local_chat_control_get_audio_output();
bool playfab_party_local_chat_control_set_audio_render_volume(std::string_view chat_control_entity_id, double volume);
double playfab_party_local_chat_control_get_audio_render_volume(std::string_view chat_control_entity_id);
std::uint32_t playfab_party_local_chat_control_get_available_text_to_speech_profiles_count();
gm_structs::PartyTextToSpeechProfileInfo playfab_party_local_chat_control_get_available_text_to_speech_profiles(std::uint32_t index);
std::string playfab_party_local_chat_control_get_language();
std::int32_t playfab_party_local_chat_control_get_local_chat_indicator();
std::int32_t playfab_party_local_chat_control_get_chat_indicator(std::string_view chat_control_entity_id);
std::uint32_t playfab_party_local_chat_control_get_audio_encoder_bitrate();
bool playfab_party_create_new_network(const gm_structs::PartyInvitationConfiguration& invitation_configuration, const gm_structs::PartyNetworkConfiguration& network_configuration);
bool playfab_party_connect_to_network(std::string_view serialized_network_descriptor);
bool playfab_party_network_remove_local_user();
bool playfab_party_network_create_invitation(std::string_view identifier, gm_enums::PartyInvitationRevocability revocability, const std::vector<std::string_view>& entity_ids);
bool playfab_party_network_revoke_invitation();
std::vector<gm_structs::PartyInvitationInfo> playfab_party_network_get_invitations();
bool playfab_party_network_destroy_endpoint();
bool playfab_party_network_leave_network();
std::vector<gm_structs::PartyEndpointInfo> playfab_party_network_get_endpoints();
std::string playfab_party_network_get_network_descriptor();
gm_structs::PartyNetworkConfigurationInfo playfab_party_network_get_network_configuration();
bool playfab_party_network_kick_device(std::string_view chat_control_entity_id);
bool playfab_party_network_kick_user(std::string_view entity_id);
bool playfab_party_network_disconnect_chat_control();
std::vector<std::string> playfab_party_network_get_chat_controls();
gm_structs::PartyNetworkStatisticsInfo playfab_party_network_get_network_statistics();
std::int32_t playfab_party_network_get_device_connection_type(std::string_view chat_control_entity_id);
bool playfab_party_network_authenticate_local_user(std::string_view invitation_identifier);
bool playfab_party_network_connect_chat_control();
bool playfab_party_network_create_endpoint();
bool playfab_party_endpoint_send_message(gm::wire::GMBuffer data, std::uint32_t data_length, gm_enums::PartySendMessageOptions delivery_options);
bool playfab_party_endpoint_send_message_ext(const std::vector<std::uint32_t>& endpoint_uids, gm::wire::GMBuffer data, std::uint32_t data_length, gm_enums::PartySendMessageOptions delivery_options);
bool playfab_party_endpoint_flush_messages(const std::vector<std::uint32_t>& endpoint_uids);
gm_structs::PartyEndpointStatisticsInfo playfab_party_endpoint_get_endpoint_statistics(const std::vector<std::uint32_t>& endpoint_uids);
gm_structs::PartyMessageInfo playfab_party_info_message();
std::uint32_t playfab_party_read_message(gm::wire::GMBuffer output, std::uint32_t offset);
void playfab_party_read_message_done();
void playfab_party_read_messages_clear();
bool playfab_party_processing_state_changes();
void playfab_party_set_callback_regions_changed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_destroy_local_user_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_create_new_network(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_connect_to_network_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_create_endpoint_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_endpoint_created(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_endpoint_destroyed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_chat_text_received(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_authenticate_local_user_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_local_user_removed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_leave_network_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_network_destroyed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_network_configuration_made_available(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_remote_device_created(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_remote_device_joined_network(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_remote_device_destroyed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_remote_device_left_network(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_chat_control_joined_network(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_chat_control_left_network(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_chat_control_destroyed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_chat_control_created(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_connect_chat_control_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_create_chat_control_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_local_chat_audio_input_changed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_set_chat_audio_input_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_set_chat_audio_output_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_local_chat_audio_output_changed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_voice_chat_transcription_received(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_set_transcription_options_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_synthesize_text_to_speech_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_set_text_to_speech_profile_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_set_language_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_invitation_created(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_unknown_state_change(const gm::wire::GMFunction& callback);
void playfab_party_set_callback_endpoint_message_received(const gm::wire::GMFunction& callback);
