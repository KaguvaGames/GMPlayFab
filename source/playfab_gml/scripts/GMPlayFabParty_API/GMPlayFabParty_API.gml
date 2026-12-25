// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

#macro PARTY_MAX_NETWORK_CONFIGURATION_MAX_DEVICE_COUNT 128

#macro PARTY_MAX_DIRECT_PEER_CONNECTIONS_PER_DEVICE 7

#macro PARTY_MAX_NETWORK_CONFIGURATION_MAX_ENDPOINTS_PER_DEVICE_COUNT 32

#macro PARTY_MAX_LOCAL_USERS_PER_DEVICE_COUNT 8

#macro PARTY_OPAQUE_CONNECTION_INFORMATION_BYTE_COUNT 300

#macro PARTY_MAX_INVITATION_IDENTIFIER_STRING_LENGTH 127

#macro PARTY_MAX_INVITATION_ENTITY_ID_COUNT 1024

#macro PARTY_MAX_ENTITY_ID_STRING_LENGTH 20

#macro PARTY_NETWORK_IDENTIFIER_STRING_LENGTH 36

#macro PARTY_MAX_REGION_NAME_STRING_LENGTH 19

#macro PARTY_MAX_SERIALIZED_NETWORK_DESCRIPTOR_STRING_LENGTH 448

#macro PARTY_MAX_AUDIO_DEVICE_IDENTIFIER_STRING_LENGTH 999

#macro PARTY_MAX_LANGUAGE_CODE_STRING_LENGTH 84

#macro PARTY_MAX_CHAT_TEXT_MESSAGE_STRING_LENGTH 1023

#macro PARTY_MAX_CHAT_TRANSCRIPTION_MESSAGE_STRING_LENGTH 1023

#macro PARTY_MAX_TEXT_TO_SPEECH_PROFILE_IDENTIFIER_STRING_LENGTH 255

#macro PARTY_MAX_TEXT_TO_SPEECH_PROFILE_NAME_STRING_LENGTH 127

#macro PARTY_MAX_TEXT_TO_SPEECH_INPUT_STRING_LENGTH 1023

#macro PARTY_MIN_SEND_MESSAGE_QUEUING_PRIORITY -5

#macro PARTY_CHAT_SEND_MESSAGE_QUEUING_PRIORITY -3

#macro PARTY_DEFAULT_SEND_MESSAGE_QUEUING_PRIORITY 0

#macro PARTY_MAX_SEND_MESSAGE_QUEUING_PRIORITY 5

// #####################################################################
// # Enums
// #####################################################################

enum PartyStateChangeType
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
}

enum PartyStateChangeResult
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
}

enum PartyLocalUserRemovedReason
{
    AUTHENTICATION_FAILED = 0,
    REMOVE_LOCAL_USER = 1,
    DESTROY_LOCAL_USER = 2,
    DESTROY_NETWORK = 3
}

enum PartyDestroyedReason
{
    REQUESTED = 0,
    DISCONNECTED = 1,
    KICKED = 2,
    DEVICE_LOST_AUTHENTICATION = 3,
    CREATION_FAILED = 4
}

enum PartyTextChatFilterLevel
{
    FAMILY_FRIENDLY = 0,
    MEDIUM = 1,
    MATURE = 2
}

enum PartyOption
{
    LOCAL_UDP_SOCKET_BIND_ADDRESS = 0,
    LOCAL_DEVICE_DIRECT_PEER_CONNECTIVITY_OPTIONS_MASK = 1,
    TEXT_CHAT_FILTER_LEVEL = 2
}

enum PartyThreadId
{
    AUDIO = 0,
    NETWORKING = 1
}

enum PartyWorkMode
{
    AUTOMATIC = 0,
    MANUAL = 1
}

enum PartySendMessageOptions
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
}

enum PartyMessageReceivedOptions
{
    NONE = 0,
    GUARANTEED_DELIVERY = 1,
    SEQUENTIAL_DELIVERY = 2,
    REQUIRED_FRAGMENTATION = 4
}

enum PartyCancelMessagesFilterExpression
{
    NONE = 0,
    IDENTITY_AND_MASK_EQUALS_MATCH_VALUE = 1,
    IDENTITY_AND_MASK_DOES_NOT_EQUAL_MATCH_VALUE = 2
}

enum PartySynchronizeMessagesBetweenEndpointsOptions
{
    NONE = 0,
    SYNCHRONIZE_MESSAGES_WITH_SHARED_PROPERTIES = 1
}

enum PartyNetworkStatistic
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
}

enum PartyEndpointStatistic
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
}

enum PartyInvitationRevocability
{
    CREATOR = 0,
    ANYONE = 1
}

enum PartyChatPermissionOptions
{
    NONE = 0,
    SEND_MICROPHONE_AUDIO = 1,
    SEND_TEXT_TO_SPEECH_AUDIO = 2,
    SEND_AUDIO = 3,
    RECEIVE_MICROPHONE_AUDIO = 4,
    RECEIVE_TEXT_TO_SPEECH_AUDIO = 8,
    RECEIVE_AUDIO = 12,
    RECEIVE_TEXT = 16
}

enum PartyAudioDeviceSelectionType
{
    NONE = 0,
    SYSTEM_DEFAULT = 1,
    PLATFORM_USER_DEFAULT = 2,
    MANUAL = 3
}

enum PartyAudioInputState
{
    NO_INPUT = 0,
    INITIALIZED = 1,
    NOT_FOUND = 2,
    USER_CONSENT_DENIED = 3,
    UNSUPPORTED_FORMAT = 4,
    ALREADY_IN_USE = 5,
    UNKNOWN_ERROR = 6
}

enum PartyAudioOutputState
{
    NO_OUTPUT = 0,
    INITIALIZED = 1,
    NOT_FOUND = 2,
    UNSUPPORTED_FORMAT = 3,
    ALREADY_IN_USE = 4,
    UNKNOWN_ERROR = 5
}

enum PartyLocalChatControlChatIndicator
{
    SILENT = 0,
    TALKING = 1,
    AUDIO_INPUT_MUTED = 2,
    NO_AUDIO_INPUT = 3
}

enum PartyChatControlChatIndicator
{
    SILENT = 0,
    TALKING = 1,
    INCOMING_VOICE_DISABLED = 2,
    INCOMING_COMMUNICATIONS_MUTED = 3,
    NO_REMOTE_INPUT = 4,
    REMOTE_AUDIO_INPUT_MUTED = 5
}

enum PartyGender
{
    NEUTRAL = 0,
    FEMALE = 1,
    MALE = 2
}

enum PartyAudioSourceType
{
    MICROPHONE = 0,
    TEXT_TO_SPEECH = 1
}

enum PartyVoiceChatTranscriptionPhraseType
{
    HYPOTHESIS = 0,
    FINAL = 1
}

enum PartyVoiceChatTranscriptionOptions
{
    NONE = 0,
    TRANSCRIBE_SELF = 1,
    TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_MATCHING_LANGUAGES = 2,
    TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_NON_MATCHING_LANGUAGES = 4,
    DISABLE_HYPOTHESIS_PHRASES = 8,
    TRANSLATE_TO_LOCAL_LANGUAGE = 16,
    DISABLE_PROFANITY_MASKING = 32,
    TRANSCRIBE_SELF_REGARDLESS_OF_NETWORK_STATE = 64
}

enum PartyTextChatOptions
{
    NONE = 0,
    TRANSLATE_TO_LOCAL_LANGUAGE = 1,
    FILTER_OFFENSIVE_TEXT = 2
}

enum PartyTranslationReceivedOptions
{
    NONE = 0,
    TRUNCATED = 1
}

enum PartySynthesizeTextToSpeechType
{
    NARRATION = 0,
    VOICE_CHAT = 1
}

enum PartyAudioSampleType
{
    INTEGER = 0,
    FLOAT = 1
}

enum PartyLocalUdpSocketBindAddressOptions
{
    NONE = 0,
    EXCLUDE_GAME_CORE_PREFERRED_UDP_MULTIPLAYER_PORT = 1
}

enum PartyDirectPeerConnectivityOptions
{
    NONE = 0,
    SAME_PLATFORM_TYPE = 1,
    DIFFERENT_PLATFORM_TYPE = 2,
    ANY_PLATFORM_TYPE = 3,
    SAME_ENTITY_LOGIN_PROVIDER = 4,
    DIFFERENT_ENTITY_LOGIN_PROVIDER = 8,
    ANY_ENTITY_LOGIN_PROVIDER = 12
}

enum PartyDeviceConnectionType
{
    RELAY_SERVER = 0,
    DIRECT_PEER_CONNECTION = 1
}

enum PartyChatTextReceivedOptions
{
    NONE = 0,
    FILTERED_OFFENSIVE_TERMS = 1,
    FILTERED_ENTIRE_MESSAGE = 2,
    FILTERED_DUE_TO_ERROR = 4
}

enum PartyVoiceAudioOptions
{
    NONE = 0,
    NOISE_SUPPRESSION = 1
}

enum PartyExtensionError
{
    NONE = 0,
    NOT_INITIALIZED = -1,
    NO_LOCAL_USER = -2,
    NO_CHAT_CONTROL = -3,
    NO_NETWORK = -4,
    NO_ENDPOINT = -5,
    NOT_FOUND = -6,
    INVALID_ARGUMENT = -7
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.PartyRegionInfo}
 */
function PartyRegionInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 906862699;

    self.region_name = undefined;
    self.round_trip_latency_in_milliseconds = undefined;

}

/**
 * @returns {Struct.PartyAudioDeviceSelection}
 */
function PartyAudioDeviceSelection() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3344783057;

    self.selection_type = undefined;
    self.selection_context = undefined;
    self.device_id = undefined;

}

/**
 * @returns {Struct.PartyTextToSpeechProfileInfo}
 */
function PartyTextToSpeechProfileInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 4216845144;

    self.gender = undefined;
    self.identifier = undefined;
    self.language_code = undefined;
    self.name = undefined;

}

/**
 * @returns {Struct.PartyEndpointInfo}
 */
function PartyEndpointInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2593991938;

    self.uid = undefined;
    self.entity_id = undefined;

}

/**
 * @returns {Struct.PartyInvitationInfo}
 */
function PartyInvitationInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2383899380;

    self.creator_entity_id = undefined;
    self.entity_ids = undefined;
    self.identifier = undefined;
    self.revocability = undefined;

}

/**
 * @returns {Struct.PartyNetworkConfigurationInfo}
 */
function PartyNetworkConfigurationInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 902002907;

    self.max_user_count = undefined;
    self.max_device_count = undefined;
    self.max_users_per_device_count = undefined;
    self.max_devices_per_user_count = undefined;
    self.max_endpoints_per_device_count = undefined;
    self.direct_peer_connectivity_options = undefined;

}

/**
 * @returns {Struct.PartyNetworkStatisticsInfo}
 */
function PartyNetworkStatisticsInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3098714160;

    self.average_relay_server_round_trip_latency_in_milliseconds = undefined;
    self.sent_protocol_packets = undefined;
    self.sent_protocol_bytes = undefined;
    self.retried_protocol_packets = undefined;
    self.retried_protocol_bytes = undefined;
    self.dropped_protocol_packets = undefined;
    self.received_protocol_packets = undefined;
    self.received_protocol_bytes = undefined;
    self.currently_queued_send_messages = undefined;
    self.currently_queued_send_message_bytes = undefined;
    self.currently_active_send_messages = undefined;
    self.currently_active_send_message_bytes = undefined;
    self.timed_out_send_messages = undefined;
    self.timed_out_send_message_bytes = undefined;
    self.canceled_send_messages = undefined;
    self.canceled_send_message_bytes = undefined;

}

/**
 * @returns {Struct.PartyEndpointStatisticsInfo}
 */
function PartyEndpointStatisticsInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3242222797;

    self.currently_queued_send_messages = undefined;
    self.currently_queued_send_message_bytes = undefined;
    self.currently_active_send_messages = undefined;
    self.currently_active_send_message_bytes = undefined;
    self.timed_out_send_messages = undefined;
    self.timed_out_send_message_bytes = undefined;
    self.canceled_send_messages = undefined;
    self.canceled_send_message_bytes = undefined;
    self.average_device_round_trip_latency_in_milliseconds = undefined;

}

/**
 * @returns {Struct.PartyInvitationConfiguration}
 */
function PartyInvitationConfiguration() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3533217258;

    self.entity_ids = undefined;
    self.identifier = undefined;
    self.revocability = undefined;

}

/**
 * @returns {Struct.PartyNetworkConfiguration}
 */
function PartyNetworkConfiguration() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2537505231;

    self.max_user_count = undefined;
    self.max_device_count = undefined;
    self.max_users_per_device_count = undefined;
    self.max_devices_per_user_count = undefined;
    self.max_endpoints_per_device_count = undefined;
    self.direct_peer_connectivity_options = undefined;

}

/**
 * @returns {Struct.PartyAudioFormatConfiguration}
 */
function PartyAudioFormatConfiguration() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2418049286;

    self.samples_per_second = undefined;
    self.channel_mask = undefined;
    self.channel_count = undefined;
    self.bits_per_sample = undefined;
    self.sample_type = undefined;
    self.interleaved = undefined;
    self.max_total_audio_buffer_size_in_milliseconds = undefined;

}

/**
 * @returns {Struct.PartyMessageInfo}
 */
function PartyMessageInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3820169382;

    self.available = undefined;
    self.sender_endpoint = undefined;
    self.receiver_endpoints = undefined;
    self.options = undefined;
    self.size = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __PartyRegionInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyRegionInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyRegionInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: region_name, type: String
        if (!is_string(self.region_name)) show_error($"{_where} :: self.region_name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.region_name));
        buffer_write(_buffer, buffer_string, self.region_name);

        // field: round_trip_latency_in_milliseconds, type: UInt32
        if (!is_numeric(self.round_trip_latency_in_milliseconds)) show_error($"{_where} :: self.round_trip_latency_in_milliseconds expected number", true);
        buffer_write(_buffer, buffer_u32, self.round_trip_latency_in_milliseconds);

    }
}

/**
 * @func __PartyRegionInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyRegionInfo}
 * @ignore
 */
function __PartyRegionInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyRegionInfo();
    with (_inst)
    {
        // field: region_name, type: String
        buffer_read(_buffer, buffer_u32);
        self.region_name = buffer_read(_buffer, buffer_string);

        // field: round_trip_latency_in_milliseconds, type: UInt32
        self.round_trip_latency_in_milliseconds = buffer_read(_buffer, buffer_u32);

    }

    return _inst;
}

/**
 * @func __PartyAudioDeviceSelection_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyAudioDeviceSelection} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyAudioDeviceSelection_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: selection_type, type: enum PartyAudioDeviceSelectionType

        if (!is_numeric(self.selection_type)) show_error($"{_where} :: self.selection_type expected number", true);
        buffer_write(_buffer, buffer_s32, self.selection_type);

        // field: selection_context, type: String
        if (!is_string(self.selection_context)) show_error($"{_where} :: self.selection_context expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.selection_context));
        buffer_write(_buffer, buffer_string, self.selection_context);

        // field: device_id, type: String
        if (!is_string(self.device_id)) show_error($"{_where} :: self.device_id expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.device_id));
        buffer_write(_buffer, buffer_string, self.device_id);

    }
}

/**
 * @func __PartyAudioDeviceSelection_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyAudioDeviceSelection}
 * @ignore
 */
function __PartyAudioDeviceSelection_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyAudioDeviceSelection();
    with (_inst)
    {
        // field: selection_type, type: enum PartyAudioDeviceSelectionType
        self.selection_type = buffer_read(_buffer, buffer_s32);

        // field: selection_context, type: String
        buffer_read(_buffer, buffer_u32);
        self.selection_context = buffer_read(_buffer, buffer_string);

        // field: device_id, type: String
        buffer_read(_buffer, buffer_u32);
        self.device_id = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __PartyTextToSpeechProfileInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyTextToSpeechProfileInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyTextToSpeechProfileInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: gender, type: enum PartyGender

        if (!is_numeric(self.gender)) show_error($"{_where} :: self.gender expected number", true);
        buffer_write(_buffer, buffer_s32, self.gender);

        // field: identifier, type: String
        if (!is_string(self.identifier)) show_error($"{_where} :: self.identifier expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.identifier));
        buffer_write(_buffer, buffer_string, self.identifier);

        // field: language_code, type: String
        if (!is_string(self.language_code)) show_error($"{_where} :: self.language_code expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.language_code));
        buffer_write(_buffer, buffer_string, self.language_code);

        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

    }
}

/**
 * @func __PartyTextToSpeechProfileInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyTextToSpeechProfileInfo}
 * @ignore
 */
function __PartyTextToSpeechProfileInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyTextToSpeechProfileInfo();
    with (_inst)
    {
        // field: gender, type: enum PartyGender
        self.gender = buffer_read(_buffer, buffer_s32);

        // field: identifier, type: String
        buffer_read(_buffer, buffer_u32);
        self.identifier = buffer_read(_buffer, buffer_string);

        // field: language_code, type: String
        buffer_read(_buffer, buffer_u32);
        self.language_code = buffer_read(_buffer, buffer_string);

        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __PartyEndpointInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyEndpointInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyEndpointInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: uid, type: UInt32
        if (!is_numeric(self.uid)) show_error($"{_where} :: self.uid expected number", true);
        buffer_write(_buffer, buffer_u32, self.uid);

        // field: entity_id, type: String
        if (!is_string(self.entity_id)) show_error($"{_where} :: self.entity_id expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.entity_id));
        buffer_write(_buffer, buffer_string, self.entity_id);

    }
}

/**
 * @func __PartyEndpointInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyEndpointInfo}
 * @ignore
 */
function __PartyEndpointInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyEndpointInfo();
    with (_inst)
    {
        // field: uid, type: UInt32
        self.uid = buffer_read(_buffer, buffer_u32);

        // field: entity_id, type: String
        buffer_read(_buffer, buffer_u32);
        self.entity_id = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __PartyInvitationInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyInvitationInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyInvitationInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: creator_entity_id, type: String
        if (!is_string(self.creator_entity_id)) show_error($"{_where} :: self.creator_entity_id expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.creator_entity_id));
        buffer_write(_buffer, buffer_string, self.creator_entity_id);

        // field: entity_ids, type: String[]
        if (!is_array(self.entity_ids)) show_error($"{_where} :: self.entity_ids expected array", true);
        var __length__ = array_length(self.entity_ids);
        buffer_write(_buffer, buffer_u32, __length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            if (!is_string(self.entity_ids[_i])) show_error($"{_where} :: self.entity_ids[_i] expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.entity_ids[_i]));
            buffer_write(_buffer, buffer_string, self.entity_ids[_i]);
        }

        // field: identifier, type: String
        if (!is_string(self.identifier)) show_error($"{_where} :: self.identifier expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.identifier));
        buffer_write(_buffer, buffer_string, self.identifier);

        // field: revocability, type: enum PartyInvitationRevocability

        if (!is_numeric(self.revocability)) show_error($"{_where} :: self.revocability expected number", true);
        buffer_write(_buffer, buffer_s32, self.revocability);

    }
}

/**
 * @func __PartyInvitationInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyInvitationInfo}
 * @ignore
 */
function __PartyInvitationInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyInvitationInfo();
    with (_inst)
    {
        // field: creator_entity_id, type: String
        buffer_read(_buffer, buffer_u32);
        self.creator_entity_id = buffer_read(_buffer, buffer_string);

        // field: entity_ids, type: String[]
        var __length__ = buffer_read(_buffer, buffer_u32);
        self.entity_ids = array_create(__length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            buffer_read(_buffer, buffer_u32);
            self.entity_ids[_i] = buffer_read(_buffer, buffer_string);
        }

        // field: identifier, type: String
        buffer_read(_buffer, buffer_u32);
        self.identifier = buffer_read(_buffer, buffer_string);

        // field: revocability, type: enum PartyInvitationRevocability
        self.revocability = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __PartyNetworkConfigurationInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyNetworkConfigurationInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyNetworkConfigurationInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: max_user_count, type: UInt32
        if (!is_numeric(self.max_user_count)) show_error($"{_where} :: self.max_user_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_user_count);

        // field: max_device_count, type: UInt32
        if (!is_numeric(self.max_device_count)) show_error($"{_where} :: self.max_device_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_device_count);

        // field: max_users_per_device_count, type: UInt32
        if (!is_numeric(self.max_users_per_device_count)) show_error($"{_where} :: self.max_users_per_device_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_users_per_device_count);

        // field: max_devices_per_user_count, type: UInt32
        if (!is_numeric(self.max_devices_per_user_count)) show_error($"{_where} :: self.max_devices_per_user_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_devices_per_user_count);

        // field: max_endpoints_per_device_count, type: UInt32
        if (!is_numeric(self.max_endpoints_per_device_count)) show_error($"{_where} :: self.max_endpoints_per_device_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_endpoints_per_device_count);

        // field: direct_peer_connectivity_options, type: enum PartyDirectPeerConnectivityOptions

        if (!is_numeric(self.direct_peer_connectivity_options)) show_error($"{_where} :: self.direct_peer_connectivity_options expected number", true);
        buffer_write(_buffer, buffer_s32, self.direct_peer_connectivity_options);

    }
}

/**
 * @func __PartyNetworkConfigurationInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyNetworkConfigurationInfo}
 * @ignore
 */
function __PartyNetworkConfigurationInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyNetworkConfigurationInfo();
    with (_inst)
    {
        // field: max_user_count, type: UInt32
        self.max_user_count = buffer_read(_buffer, buffer_u32);

        // field: max_device_count, type: UInt32
        self.max_device_count = buffer_read(_buffer, buffer_u32);

        // field: max_users_per_device_count, type: UInt32
        self.max_users_per_device_count = buffer_read(_buffer, buffer_u32);

        // field: max_devices_per_user_count, type: UInt32
        self.max_devices_per_user_count = buffer_read(_buffer, buffer_u32);

        // field: max_endpoints_per_device_count, type: UInt32
        self.max_endpoints_per_device_count = buffer_read(_buffer, buffer_u32);

        // field: direct_peer_connectivity_options, type: enum PartyDirectPeerConnectivityOptions
        self.direct_peer_connectivity_options = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __PartyNetworkStatisticsInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyNetworkStatisticsInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyNetworkStatisticsInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: average_relay_server_round_trip_latency_in_milliseconds, type: Int64
        if (!is_numeric(self.average_relay_server_round_trip_latency_in_milliseconds)) show_error($"{_where} :: self.average_relay_server_round_trip_latency_in_milliseconds expected number", true);
        buffer_write(_buffer, buffer_u64, self.average_relay_server_round_trip_latency_in_milliseconds);

        // field: sent_protocol_packets, type: Int64
        if (!is_numeric(self.sent_protocol_packets)) show_error($"{_where} :: self.sent_protocol_packets expected number", true);
        buffer_write(_buffer, buffer_u64, self.sent_protocol_packets);

        // field: sent_protocol_bytes, type: Int64
        if (!is_numeric(self.sent_protocol_bytes)) show_error($"{_where} :: self.sent_protocol_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.sent_protocol_bytes);

        // field: retried_protocol_packets, type: Int64
        if (!is_numeric(self.retried_protocol_packets)) show_error($"{_where} :: self.retried_protocol_packets expected number", true);
        buffer_write(_buffer, buffer_u64, self.retried_protocol_packets);

        // field: retried_protocol_bytes, type: Int64
        if (!is_numeric(self.retried_protocol_bytes)) show_error($"{_where} :: self.retried_protocol_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.retried_protocol_bytes);

        // field: dropped_protocol_packets, type: Int64
        if (!is_numeric(self.dropped_protocol_packets)) show_error($"{_where} :: self.dropped_protocol_packets expected number", true);
        buffer_write(_buffer, buffer_u64, self.dropped_protocol_packets);

        // field: received_protocol_packets, type: Int64
        if (!is_numeric(self.received_protocol_packets)) show_error($"{_where} :: self.received_protocol_packets expected number", true);
        buffer_write(_buffer, buffer_u64, self.received_protocol_packets);

        // field: received_protocol_bytes, type: Int64
        if (!is_numeric(self.received_protocol_bytes)) show_error($"{_where} :: self.received_protocol_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.received_protocol_bytes);

        // field: currently_queued_send_messages, type: Int64
        if (!is_numeric(self.currently_queued_send_messages)) show_error($"{_where} :: self.currently_queued_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_queued_send_messages);

        // field: currently_queued_send_message_bytes, type: Int64
        if (!is_numeric(self.currently_queued_send_message_bytes)) show_error($"{_where} :: self.currently_queued_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_queued_send_message_bytes);

        // field: currently_active_send_messages, type: Int64
        if (!is_numeric(self.currently_active_send_messages)) show_error($"{_where} :: self.currently_active_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_active_send_messages);

        // field: currently_active_send_message_bytes, type: Int64
        if (!is_numeric(self.currently_active_send_message_bytes)) show_error($"{_where} :: self.currently_active_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_active_send_message_bytes);

        // field: timed_out_send_messages, type: Int64
        if (!is_numeric(self.timed_out_send_messages)) show_error($"{_where} :: self.timed_out_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.timed_out_send_messages);

        // field: timed_out_send_message_bytes, type: Int64
        if (!is_numeric(self.timed_out_send_message_bytes)) show_error($"{_where} :: self.timed_out_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.timed_out_send_message_bytes);

        // field: canceled_send_messages, type: Int64
        if (!is_numeric(self.canceled_send_messages)) show_error($"{_where} :: self.canceled_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.canceled_send_messages);

        // field: canceled_send_message_bytes, type: Int64
        if (!is_numeric(self.canceled_send_message_bytes)) show_error($"{_where} :: self.canceled_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.canceled_send_message_bytes);

    }
}

/**
 * @func __PartyNetworkStatisticsInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyNetworkStatisticsInfo}
 * @ignore
 */
function __PartyNetworkStatisticsInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyNetworkStatisticsInfo();
    with (_inst)
    {
        // field: average_relay_server_round_trip_latency_in_milliseconds, type: Int64
        self.average_relay_server_round_trip_latency_in_milliseconds = buffer_read(_buffer, buffer_u64);

        // field: sent_protocol_packets, type: Int64
        self.sent_protocol_packets = buffer_read(_buffer, buffer_u64);

        // field: sent_protocol_bytes, type: Int64
        self.sent_protocol_bytes = buffer_read(_buffer, buffer_u64);

        // field: retried_protocol_packets, type: Int64
        self.retried_protocol_packets = buffer_read(_buffer, buffer_u64);

        // field: retried_protocol_bytes, type: Int64
        self.retried_protocol_bytes = buffer_read(_buffer, buffer_u64);

        // field: dropped_protocol_packets, type: Int64
        self.dropped_protocol_packets = buffer_read(_buffer, buffer_u64);

        // field: received_protocol_packets, type: Int64
        self.received_protocol_packets = buffer_read(_buffer, buffer_u64);

        // field: received_protocol_bytes, type: Int64
        self.received_protocol_bytes = buffer_read(_buffer, buffer_u64);

        // field: currently_queued_send_messages, type: Int64
        self.currently_queued_send_messages = buffer_read(_buffer, buffer_u64);

        // field: currently_queued_send_message_bytes, type: Int64
        self.currently_queued_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: currently_active_send_messages, type: Int64
        self.currently_active_send_messages = buffer_read(_buffer, buffer_u64);

        // field: currently_active_send_message_bytes, type: Int64
        self.currently_active_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: timed_out_send_messages, type: Int64
        self.timed_out_send_messages = buffer_read(_buffer, buffer_u64);

        // field: timed_out_send_message_bytes, type: Int64
        self.timed_out_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: canceled_send_messages, type: Int64
        self.canceled_send_messages = buffer_read(_buffer, buffer_u64);

        // field: canceled_send_message_bytes, type: Int64
        self.canceled_send_message_bytes = buffer_read(_buffer, buffer_u64);

    }

    return _inst;
}

/**
 * @func __PartyEndpointStatisticsInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyEndpointStatisticsInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyEndpointStatisticsInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: currently_queued_send_messages, type: Int64
        if (!is_numeric(self.currently_queued_send_messages)) show_error($"{_where} :: self.currently_queued_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_queued_send_messages);

        // field: currently_queued_send_message_bytes, type: Int64
        if (!is_numeric(self.currently_queued_send_message_bytes)) show_error($"{_where} :: self.currently_queued_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_queued_send_message_bytes);

        // field: currently_active_send_messages, type: Int64
        if (!is_numeric(self.currently_active_send_messages)) show_error($"{_where} :: self.currently_active_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_active_send_messages);

        // field: currently_active_send_message_bytes, type: Int64
        if (!is_numeric(self.currently_active_send_message_bytes)) show_error($"{_where} :: self.currently_active_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.currently_active_send_message_bytes);

        // field: timed_out_send_messages, type: Int64
        if (!is_numeric(self.timed_out_send_messages)) show_error($"{_where} :: self.timed_out_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.timed_out_send_messages);

        // field: timed_out_send_message_bytes, type: Int64
        if (!is_numeric(self.timed_out_send_message_bytes)) show_error($"{_where} :: self.timed_out_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.timed_out_send_message_bytes);

        // field: canceled_send_messages, type: Int64
        if (!is_numeric(self.canceled_send_messages)) show_error($"{_where} :: self.canceled_send_messages expected number", true);
        buffer_write(_buffer, buffer_u64, self.canceled_send_messages);

        // field: canceled_send_message_bytes, type: Int64
        if (!is_numeric(self.canceled_send_message_bytes)) show_error($"{_where} :: self.canceled_send_message_bytes expected number", true);
        buffer_write(_buffer, buffer_u64, self.canceled_send_message_bytes);

        // field: average_device_round_trip_latency_in_milliseconds, type: Int64
        if (!is_numeric(self.average_device_round_trip_latency_in_milliseconds)) show_error($"{_where} :: self.average_device_round_trip_latency_in_milliseconds expected number", true);
        buffer_write(_buffer, buffer_u64, self.average_device_round_trip_latency_in_milliseconds);

    }
}

/**
 * @func __PartyEndpointStatisticsInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyEndpointStatisticsInfo}
 * @ignore
 */
function __PartyEndpointStatisticsInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyEndpointStatisticsInfo();
    with (_inst)
    {
        // field: currently_queued_send_messages, type: Int64
        self.currently_queued_send_messages = buffer_read(_buffer, buffer_u64);

        // field: currently_queued_send_message_bytes, type: Int64
        self.currently_queued_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: currently_active_send_messages, type: Int64
        self.currently_active_send_messages = buffer_read(_buffer, buffer_u64);

        // field: currently_active_send_message_bytes, type: Int64
        self.currently_active_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: timed_out_send_messages, type: Int64
        self.timed_out_send_messages = buffer_read(_buffer, buffer_u64);

        // field: timed_out_send_message_bytes, type: Int64
        self.timed_out_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: canceled_send_messages, type: Int64
        self.canceled_send_messages = buffer_read(_buffer, buffer_u64);

        // field: canceled_send_message_bytes, type: Int64
        self.canceled_send_message_bytes = buffer_read(_buffer, buffer_u64);

        // field: average_device_round_trip_latency_in_milliseconds, type: Int64
        self.average_device_round_trip_latency_in_milliseconds = buffer_read(_buffer, buffer_u64);

    }

    return _inst;
}

/**
 * @func __PartyInvitationConfiguration_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyInvitationConfiguration} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyInvitationConfiguration_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: entity_ids, type: String[]
        if (!is_array(self.entity_ids)) show_error($"{_where} :: self.entity_ids expected array", true);
        var __length__ = array_length(self.entity_ids);
        buffer_write(_buffer, buffer_u32, __length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            if (!is_string(self.entity_ids[_i])) show_error($"{_where} :: self.entity_ids[_i] expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.entity_ids[_i]));
            buffer_write(_buffer, buffer_string, self.entity_ids[_i]);
        }

        // field: identifier, type: String
        if (!is_string(self.identifier)) show_error($"{_where} :: self.identifier expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.identifier));
        buffer_write(_buffer, buffer_string, self.identifier);

        // field: revocability, type: enum PartyInvitationRevocability

        if (!is_numeric(self.revocability)) show_error($"{_where} :: self.revocability expected number", true);
        buffer_write(_buffer, buffer_s32, self.revocability);

    }
}

/**
 * @func __PartyInvitationConfiguration_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyInvitationConfiguration}
 * @ignore
 */
function __PartyInvitationConfiguration_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyInvitationConfiguration();
    with (_inst)
    {
        // field: entity_ids, type: String[]
        var __length__ = buffer_read(_buffer, buffer_u32);
        self.entity_ids = array_create(__length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            buffer_read(_buffer, buffer_u32);
            self.entity_ids[_i] = buffer_read(_buffer, buffer_string);
        }

        // field: identifier, type: String
        buffer_read(_buffer, buffer_u32);
        self.identifier = buffer_read(_buffer, buffer_string);

        // field: revocability, type: enum PartyInvitationRevocability
        self.revocability = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __PartyNetworkConfiguration_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyNetworkConfiguration} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyNetworkConfiguration_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: max_user_count, type: UInt32
        if (!is_numeric(self.max_user_count)) show_error($"{_where} :: self.max_user_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_user_count);

        // field: max_device_count, type: UInt32
        if (!is_numeric(self.max_device_count)) show_error($"{_where} :: self.max_device_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_device_count);

        // field: max_users_per_device_count, type: UInt32
        if (!is_numeric(self.max_users_per_device_count)) show_error($"{_where} :: self.max_users_per_device_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_users_per_device_count);

        // field: max_devices_per_user_count, type: UInt32
        if (!is_numeric(self.max_devices_per_user_count)) show_error($"{_where} :: self.max_devices_per_user_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_devices_per_user_count);

        // field: max_endpoints_per_device_count, type: UInt32
        if (!is_numeric(self.max_endpoints_per_device_count)) show_error($"{_where} :: self.max_endpoints_per_device_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_endpoints_per_device_count);

        // field: direct_peer_connectivity_options, type: enum PartyDirectPeerConnectivityOptions

        if (!is_numeric(self.direct_peer_connectivity_options)) show_error($"{_where} :: self.direct_peer_connectivity_options expected number", true);
        buffer_write(_buffer, buffer_s32, self.direct_peer_connectivity_options);

    }
}

/**
 * @func __PartyNetworkConfiguration_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyNetworkConfiguration}
 * @ignore
 */
function __PartyNetworkConfiguration_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyNetworkConfiguration();
    with (_inst)
    {
        // field: max_user_count, type: UInt32
        self.max_user_count = buffer_read(_buffer, buffer_u32);

        // field: max_device_count, type: UInt32
        self.max_device_count = buffer_read(_buffer, buffer_u32);

        // field: max_users_per_device_count, type: UInt32
        self.max_users_per_device_count = buffer_read(_buffer, buffer_u32);

        // field: max_devices_per_user_count, type: UInt32
        self.max_devices_per_user_count = buffer_read(_buffer, buffer_u32);

        // field: max_endpoints_per_device_count, type: UInt32
        self.max_endpoints_per_device_count = buffer_read(_buffer, buffer_u32);

        // field: direct_peer_connectivity_options, type: enum PartyDirectPeerConnectivityOptions
        self.direct_peer_connectivity_options = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __PartyAudioFormatConfiguration_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyAudioFormatConfiguration} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyAudioFormatConfiguration_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: samples_per_second, type: UInt32
        if (!is_numeric(self.samples_per_second)) show_error($"{_where} :: self.samples_per_second expected number", true);
        buffer_write(_buffer, buffer_u32, self.samples_per_second);

        // field: channel_mask, type: UInt32
        if (!is_numeric(self.channel_mask)) show_error($"{_where} :: self.channel_mask expected number", true);
        buffer_write(_buffer, buffer_u32, self.channel_mask);

        // field: channel_count, type: UInt32
        if (!is_numeric(self.channel_count)) show_error($"{_where} :: self.channel_count expected number", true);
        buffer_write(_buffer, buffer_u32, self.channel_count);

        // field: bits_per_sample, type: UInt32
        if (!is_numeric(self.bits_per_sample)) show_error($"{_where} :: self.bits_per_sample expected number", true);
        buffer_write(_buffer, buffer_u32, self.bits_per_sample);

        // field: sample_type, type: enum PartyAudioSampleType

        if (!is_numeric(self.sample_type)) show_error($"{_where} :: self.sample_type expected number", true);
        buffer_write(_buffer, buffer_s32, self.sample_type);

        // field: interleaved, type: Bool
        if (!is_bool(self.interleaved)) show_error($"{_where} :: self.interleaved expected bool", true);
        buffer_write(_buffer, buffer_bool, self.interleaved);

        // field: max_total_audio_buffer_size_in_milliseconds, type: UInt32
        if (!is_numeric(self.max_total_audio_buffer_size_in_milliseconds)) show_error($"{_where} :: self.max_total_audio_buffer_size_in_milliseconds expected number", true);
        buffer_write(_buffer, buffer_u32, self.max_total_audio_buffer_size_in_milliseconds);

    }
}

/**
 * @func __PartyAudioFormatConfiguration_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyAudioFormatConfiguration}
 * @ignore
 */
function __PartyAudioFormatConfiguration_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyAudioFormatConfiguration();
    with (_inst)
    {
        // field: samples_per_second, type: UInt32
        self.samples_per_second = buffer_read(_buffer, buffer_u32);

        // field: channel_mask, type: UInt32
        self.channel_mask = buffer_read(_buffer, buffer_u32);

        // field: channel_count, type: UInt32
        self.channel_count = buffer_read(_buffer, buffer_u32);

        // field: bits_per_sample, type: UInt32
        self.bits_per_sample = buffer_read(_buffer, buffer_u32);

        // field: sample_type, type: enum PartyAudioSampleType
        self.sample_type = buffer_read(_buffer, buffer_s32);

        // field: interleaved, type: Bool
        self.interleaved = bool(buffer_read(_buffer, buffer_bool));

        // field: max_total_audio_buffer_size_in_milliseconds, type: UInt32
        self.max_total_audio_buffer_size_in_milliseconds = buffer_read(_buffer, buffer_u32);

    }

    return _inst;
}

/**
 * @func __PartyMessageInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.PartyMessageInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __PartyMessageInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: available, type: Bool
        if (!is_bool(self.available)) show_error($"{_where} :: self.available expected bool", true);
        buffer_write(_buffer, buffer_bool, self.available);

        // field: sender_endpoint, type: struct PartyEndpointInfo
        if (self.sender_endpoint.__uid != 2593991938) show_error($"{_where} :: self.sender_endpoint expected PartyEndpointInfo", true);
        __PartyEndpointInfo_encode(self.sender_endpoint, _buffer, buffer_tell(_buffer), _where);

        // field: receiver_endpoints, type: struct PartyEndpointInfo[]
        if (!is_array(self.receiver_endpoints)) show_error($"{_where} :: self.receiver_endpoints expected array", true);
        var __length__ = array_length(self.receiver_endpoints);
        buffer_write(_buffer, buffer_u32, __length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            if (self.receiver_endpoints[_i].__uid != 2593991938) show_error($"{_where} :: self.receiver_endpoints[_i] expected PartyEndpointInfo", true);
            __PartyEndpointInfo_encode(self.receiver_endpoints[_i], _buffer, buffer_tell(_buffer), _where);
        }

        // field: options, type: enum PartyMessageReceivedOptions

        if (!is_numeric(self.options)) show_error($"{_where} :: self.options expected number", true);
        buffer_write(_buffer, buffer_s32, self.options);

        // field: size, type: UInt32
        if (!is_numeric(self.size)) show_error($"{_where} :: self.size expected number", true);
        buffer_write(_buffer, buffer_u32, self.size);

    }
}

/**
 * @func __PartyMessageInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.PartyMessageInfo}
 * @ignore
 */
function __PartyMessageInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new PartyMessageInfo();
    with (_inst)
    {
        // field: available, type: Bool
        self.available = bool(buffer_read(_buffer, buffer_bool));

        // field: sender_endpoint, type: struct PartyEndpointInfo
        self.sender_endpoint = __PartyEndpointInfo_decode(_buffer, buffer_tell(_buffer));

        // field: receiver_endpoints, type: struct PartyEndpointInfo[]
        var __length__ = buffer_read(_buffer, buffer_u32);
        self.receiver_endpoints = array_create(__length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            self.receiver_endpoints[_i] = __PartyEndpointInfo_decode(_buffer, buffer_tell(_buffer));
        }

        // field: options, type: enum PartyMessageReceivedOptions
        self.options = buffer_read(_buffer, buffer_s32);

        // field: size, type: UInt32
        self.size = buffer_read(_buffer, buffer_u32);

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function playfab_party_last_error (no wrapper is required)


// Skipping function playfab_party_get_error_message (no wrapper is required)


// Skipping function playfab_party_initialize (no wrapper is required)


// Skipping function playfab_party_cleanup (no wrapper is required)


// Skipping function playfab_party_is_initialized (no wrapper is required)


// Skipping function playfab_party_extension_finish (no wrapper is required)


/**
 * @returns {Array[Struct.PartyRegionInfo]}
 */
function playfab_party_get_regions()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_get_regions(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    var __length__ = buffer_read(__ret_buffer__, buffer_u32);
    __result__ = array_create(__length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        __result__[_i] = __PartyRegionInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    return __result__;
}

// Skipping function playfab_party_create_local_user (no wrapper is required)


// Skipping function playfab_party_local_user_get_entity_id (no wrapper is required)


// Skipping function playfab_party_local_user_update_entity_token (no wrapper is required)


// Skipping function playfab_party_create_local_chat_control (no wrapper is required)


// Skipping function playfab_party_destroy_local_chat_control (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_entity_id (no wrapper is required)


/**
 * @param {Enum.PartySynthesizeTextToSpeechType} _type
 * @param {String} _text
 * @returns {Bool}
 */
function playfab_party_local_chat_control_synthesize_text_to_speech(_type, _text)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _type, type: enum PartySynthesizeTextToSpeechType

    if (!is_numeric(_type)) show_error($"{_GMFUNCTION_} :: _type expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _type);

    // param: _text, type: String
    if (!is_string(_text)) show_error($"{_GMFUNCTION_} :: _text expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_text));
    buffer_write(__args_buffer__, buffer_string, _text);

    var __return_value__ = __playfab_party_local_chat_control_synthesize_text_to_speech(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Enum.PartyAudioDeviceSelectionType} _selection_type
 * @param {String} _device_id
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_audio_input(_selection_type, _device_id)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _selection_type, type: enum PartyAudioDeviceSelectionType

    if (!is_numeric(_selection_type)) show_error($"{_GMFUNCTION_} :: _selection_type expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _selection_type);

    // param: _device_id, type: String
    if (!is_string(_device_id)) show_error($"{_GMFUNCTION_} :: _device_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_device_id));
    buffer_write(__args_buffer__, buffer_string, _device_id);

    var __return_value__ = __playfab_party_local_chat_control_set_audio_input(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Enum.PartyAudioDeviceSelectionType} _selection_type
 * @param {String} _device_id
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_audio_output(_selection_type, _device_id)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _selection_type, type: enum PartyAudioDeviceSelectionType

    if (!is_numeric(_selection_type)) show_error($"{_GMFUNCTION_} :: _selection_type expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _selection_type);

    // param: _device_id, type: String
    if (!is_string(_device_id)) show_error($"{_GMFUNCTION_} :: _device_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_device_id));
    buffer_write(__args_buffer__, buffer_string, _device_id);

    var __return_value__ = __playfab_party_local_chat_control_set_audio_output(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

// Skipping function playfab_party_local_chat_control_populate_available_text_to_speech_profiles (no wrapper is required)


/**
 * @param {Enum.PartyTextChatOptions} _options
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_text_chat_options(_options)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _options, type: enum PartyTextChatOptions

    if (!is_numeric(_options)) show_error($"{_GMFUNCTION_} :: _options expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _options);

    var __return_value__ = __playfab_party_local_chat_control_set_text_chat_options(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Enum.PartyVoiceAudioOptions} _options
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_voice_audio_options(_options)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _options, type: enum PartyVoiceAudioOptions

    if (!is_numeric(_options)) show_error($"{_GMFUNCTION_} :: _options expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _options);

    var __return_value__ = __playfab_party_local_chat_control_set_voice_audio_options(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

// Skipping function playfab_party_local_chat_control_set_language (no wrapper is required)


// Skipping function playfab_party_local_chat_control_set_audio_encoder_bitrate (no wrapper is required)


// Skipping function playfab_party_local_chat_control_set_incoming_audio_muted (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_incoming_audio_muted (no wrapper is required)


// Skipping function playfab_party_local_chat_control_set_incoming_text_muted (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_incoming_text_muted (no wrapper is required)


/**
 * @param {String} _chat_control_entity_id
 * @param {Enum.PartyChatPermissionOptions} _options
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_permissions(_chat_control_entity_id, _options)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _chat_control_entity_id, type: String
    if (!is_string(_chat_control_entity_id)) show_error($"{_GMFUNCTION_} :: _chat_control_entity_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_chat_control_entity_id));
    buffer_write(__args_buffer__, buffer_string, _chat_control_entity_id);

    // param: _options, type: enum PartyChatPermissionOptions

    if (!is_numeric(_options)) show_error($"{_GMFUNCTION_} :: _options expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _options);

    var __return_value__ = __playfab_party_local_chat_control_set_permissions(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

// Skipping function playfab_party_local_chat_control_get_permissions (no wrapper is required)


// Skipping function playfab_party_local_chat_control_set_audio_input_muted (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_audio_input_muted (no wrapper is required)


/**
 * @param {Enum.PartySynthesizeTextToSpeechType} _type
 * @param {String} _profile_identifier
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_text_to_speech_profile(_type, _profile_identifier)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _type, type: enum PartySynthesizeTextToSpeechType

    if (!is_numeric(_type)) show_error($"{_GMFUNCTION_} :: _type expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _type);

    // param: _profile_identifier, type: String
    if (!is_string(_profile_identifier)) show_error($"{_GMFUNCTION_} :: _profile_identifier expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_profile_identifier));
    buffer_write(__args_buffer__, buffer_string, _profile_identifier);

    var __return_value__ = __playfab_party_local_chat_control_set_text_to_speech_profile(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Enum.PartyVoiceChatTranscriptionOptions} _options
 * @returns {Bool}
 */
function playfab_party_local_chat_control_set_transcription_options(_options)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _options, type: enum PartyVoiceChatTranscriptionOptions

    if (!is_numeric(_options)) show_error($"{_GMFUNCTION_} :: _options expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _options);

    var __return_value__ = __playfab_party_local_chat_control_set_transcription_options(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Array[String]} _target_chat_control_entity_ids
 * @param {String} _text
 * @returns {Bool}
 */
function playfab_party_local_chat_control_send_text(_target_chat_control_entity_ids, _text)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _target_chat_control_entity_ids, type: String[]
    if (!is_array(_target_chat_control_entity_ids)) show_error($"{_GMFUNCTION_} :: _target_chat_control_entity_ids expected array", true);
    var __length__ = array_length(_target_chat_control_entity_ids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_string(_target_chat_control_entity_ids[_i])) show_error($"{_GMFUNCTION_} :: _target_chat_control_entity_ids[_i] expected string", true);
        buffer_write(__args_buffer__, buffer_u32, string_byte_length(_target_chat_control_entity_ids[_i]));
        buffer_write(__args_buffer__, buffer_string, _target_chat_control_entity_ids[_i]);
    }

    // param: _text, type: String
    if (!is_string(_text)) show_error($"{_GMFUNCTION_} :: _text expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_text));
    buffer_write(__args_buffer__, buffer_string, _text);

    var __return_value__ = __playfab_party_local_chat_control_send_text(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Struct.PartyAudioFormatConfiguration} _configuration
 * @returns {Bool}
 */
function playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(_configuration)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _configuration, type: struct PartyAudioFormatConfiguration
    if (_configuration.__uid != 2418049286) show_error($"{_GMFUNCTION_} :: _configuration expected PartyAudioFormatConfiguration", true);
    __PartyAudioFormatConfiguration_encode(_configuration, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Struct.PartyAudioFormatConfiguration} _configuration
 * @returns {Bool}
 */
function playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(_configuration)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _configuration, type: struct PartyAudioFormatConfiguration
    if (_configuration.__uid != 2418049286) show_error($"{_GMFUNCTION_} :: _configuration expected PartyAudioFormatConfiguration", true);
    __PartyAudioFormatConfiguration_encode(_configuration, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Struct.PartyAudioFormatConfiguration} _configuration
 * @returns {Bool}
 */
function playfab_party_local_chat_control_configure_audio_manipulation_render_stream(_configuration)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _configuration, type: struct PartyAudioFormatConfiguration
    if (_configuration.__uid != 2418049286) show_error($"{_GMFUNCTION_} :: _configuration expected PartyAudioFormatConfiguration", true);
    __PartyAudioFormatConfiguration_encode(_configuration, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __playfab_party_local_chat_control_configure_audio_manipulation_render_stream(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

// Skipping function playfab_party_local_chat_control_get_audio_manipulation_voice_stream (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_audio_manipulation_capture_stream (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_audio_manipulation_render_stream (no wrapper is required)


/**
 * @returns {Struct.PartyAudioDeviceSelection}
 */
function playfab_party_local_chat_control_get_audio_input()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_local_chat_control_get_audio_input(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyAudioDeviceSelection_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @returns {Struct.PartyAudioDeviceSelection}
 */
function playfab_party_local_chat_control_get_audio_output()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_local_chat_control_get_audio_output(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyAudioDeviceSelection_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function playfab_party_local_chat_control_set_audio_render_volume (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_audio_render_volume (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_available_text_to_speech_profiles_count (no wrapper is required)


/**
 * @param {Real} _index
 * @returns {Struct.PartyTextToSpeechProfileInfo}
 */
function playfab_party_local_chat_control_get_available_text_to_speech_profiles(_index)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_local_chat_control_get_available_text_to_speech_profiles(_index, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyTextToSpeechProfileInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function playfab_party_local_chat_control_get_language (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_local_chat_indicator (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_chat_indicator (no wrapper is required)


// Skipping function playfab_party_local_chat_control_get_audio_encoder_bitrate (no wrapper is required)


/**
 * @param {Struct.PartyInvitationConfiguration} _invitation_configuration
 * @param {Struct.PartyNetworkConfiguration} _network_configuration
 * @returns {Bool}
 */
function playfab_party_create_new_network(_invitation_configuration, _network_configuration)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _invitation_configuration, type: struct PartyInvitationConfiguration
    if (_invitation_configuration.__uid != 3533217258) show_error($"{_GMFUNCTION_} :: _invitation_configuration expected PartyInvitationConfiguration", true);
    __PartyInvitationConfiguration_encode(_invitation_configuration, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    // param: _network_configuration, type: struct PartyNetworkConfiguration
    if (_network_configuration.__uid != 2537505231) show_error($"{_GMFUNCTION_} :: _network_configuration expected PartyNetworkConfiguration", true);
    __PartyNetworkConfiguration_encode(_network_configuration, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __playfab_party_create_new_network(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

// Skipping function playfab_party_connect_to_network (no wrapper is required)


// Skipping function playfab_party_network_remove_local_user (no wrapper is required)


/**
 * @param {String} _identifier
 * @param {Enum.PartyInvitationRevocability} _revocability
 * @param {Array[String]} _entity_ids
 * @returns {Bool}
 */
function playfab_party_network_create_invitation(_identifier, _revocability, _entity_ids)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _identifier, type: String
    if (!is_string(_identifier)) show_error($"{_GMFUNCTION_} :: _identifier expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_identifier));
    buffer_write(__args_buffer__, buffer_string, _identifier);

    // param: _revocability, type: enum PartyInvitationRevocability

    if (!is_numeric(_revocability)) show_error($"{_GMFUNCTION_} :: _revocability expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _revocability);

    // param: _entity_ids, type: String[]
    if (!is_array(_entity_ids)) show_error($"{_GMFUNCTION_} :: _entity_ids expected array", true);
    var __length__ = array_length(_entity_ids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_string(_entity_ids[_i])) show_error($"{_GMFUNCTION_} :: _entity_ids[_i] expected string", true);
        buffer_write(__args_buffer__, buffer_u32, string_byte_length(_entity_ids[_i]));
        buffer_write(__args_buffer__, buffer_string, _entity_ids[_i]);
    }

    var __return_value__ = __playfab_party_network_create_invitation(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

// Skipping function playfab_party_network_revoke_invitation (no wrapper is required)


/**
 * @returns {Array[Struct.PartyInvitationInfo]}
 */
function playfab_party_network_get_invitations()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_network_get_invitations(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    var __length__ = buffer_read(__ret_buffer__, buffer_u32);
    __result__ = array_create(__length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        __result__[_i] = __PartyInvitationInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    return __result__;
}

// Skipping function playfab_party_network_destroy_endpoint (no wrapper is required)


// Skipping function playfab_party_network_leave_network (no wrapper is required)


/**
 * @returns {Array[Struct.PartyEndpointInfo]}
 */
function playfab_party_network_get_endpoints()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_network_get_endpoints(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    var __length__ = buffer_read(__ret_buffer__, buffer_u32);
    __result__ = array_create(__length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        __result__[_i] = __PartyEndpointInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    return __result__;
}

// Skipping function playfab_party_network_get_network_descriptor (no wrapper is required)


/**
 * @returns {Struct.PartyNetworkConfigurationInfo}
 */
function playfab_party_network_get_network_configuration()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_network_get_network_configuration(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyNetworkConfigurationInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function playfab_party_network_kick_device (no wrapper is required)


// Skipping function playfab_party_network_kick_user (no wrapper is required)


// Skipping function playfab_party_network_disconnect_chat_control (no wrapper is required)


/**
 * @returns {Array[String]}
 */
function playfab_party_network_get_chat_controls()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_network_get_chat_controls(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    var __length__ = buffer_read(__ret_buffer__, buffer_u32);
    __result__ = array_create(__length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        buffer_read(__ret_buffer__, buffer_u32);
        __result__[_i] = buffer_read(__ret_buffer__, buffer_string);
    }
    return __result__;
}

/**
 * @returns {Struct.PartyNetworkStatisticsInfo}
 */
function playfab_party_network_get_network_statistics()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_network_get_network_statistics(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyNetworkStatisticsInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function playfab_party_network_get_device_connection_type (no wrapper is required)


// Skipping function playfab_party_network_authenticate_local_user (no wrapper is required)


// Skipping function playfab_party_network_connect_chat_control (no wrapper is required)


// Skipping function playfab_party_network_create_endpoint (no wrapper is required)


/**
 * @param {Id.Buffer} _data
 * @param {Real} _data_length
 * @param {Enum.PartySendMessageOptions} _delivery_options
 * @returns {Bool}
 */
function playfab_party_endpoint_send_message(_data, _data_length, _delivery_options)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _data, type: Buffer
    if (!buffer_exists(_data)) show_error($"{_GMFUNCTION_} :: _data expected Id.Buffer", true);
    __GMPlayFabParty_queue_buffer(buffer_get_address(_data), buffer_get_size(_data));

    // param: _data_length, type: UInt32
    if (!is_numeric(_data_length)) show_error($"{_GMFUNCTION_} :: _data_length expected number", true);
    buffer_write(__args_buffer__, buffer_u32, _data_length);

    // param: _delivery_options, type: enum PartySendMessageOptions

    if (!is_numeric(_delivery_options)) show_error($"{_GMFUNCTION_} :: _delivery_options expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _delivery_options);

    var __return_value__ = __playfab_party_endpoint_send_message(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Array[Real]} _endpoint_uids
 * @param {Id.Buffer} _data
 * @param {Real} _data_length
 * @param {Enum.PartySendMessageOptions} _delivery_options
 * @returns {Bool}
 */
function playfab_party_endpoint_send_message_ext(_endpoint_uids, _data, _data_length, _delivery_options)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _endpoint_uids, type: UInt32[]
    if (!is_array(_endpoint_uids)) show_error($"{_GMFUNCTION_} :: _endpoint_uids expected array", true);
    var __length__ = array_length(_endpoint_uids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_numeric(_endpoint_uids[_i])) show_error($"{_GMFUNCTION_} :: _endpoint_uids[_i] expected number", true);
        buffer_write(__args_buffer__, buffer_u32, _endpoint_uids[_i]);
    }

    // param: _data, type: Buffer
    if (!buffer_exists(_data)) show_error($"{_GMFUNCTION_} :: _data expected Id.Buffer", true);
    __GMPlayFabParty_queue_buffer(buffer_get_address(_data), buffer_get_size(_data));

    // param: _data_length, type: UInt32
    if (!is_numeric(_data_length)) show_error($"{_GMFUNCTION_} :: _data_length expected number", true);
    buffer_write(__args_buffer__, buffer_u32, _data_length);

    // param: _delivery_options, type: enum PartySendMessageOptions

    if (!is_numeric(_delivery_options)) show_error($"{_GMFUNCTION_} :: _delivery_options expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _delivery_options);

    var __return_value__ = __playfab_party_endpoint_send_message_ext(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Array[Real]} _endpoint_uids
 * @returns {Bool}
 */
function playfab_party_endpoint_flush_messages(_endpoint_uids)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _endpoint_uids, type: UInt32[]
    if (!is_array(_endpoint_uids)) show_error($"{_GMFUNCTION_} :: _endpoint_uids expected array", true);
    var __length__ = array_length(_endpoint_uids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_numeric(_endpoint_uids[_i])) show_error($"{_GMFUNCTION_} :: _endpoint_uids[_i] expected number", true);
        buffer_write(__args_buffer__, buffer_u32, _endpoint_uids[_i]);
    }

    var __return_value__ = __playfab_party_endpoint_flush_messages(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return bool(__return_value__);
}

/**
 * @param {Array[Real]} _endpoint_uids
 * @returns {Struct.PartyEndpointStatisticsInfo}
 */
function playfab_party_endpoint_get_endpoint_statistics(_endpoint_uids)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _endpoint_uids, type: UInt32[]
    if (!is_array(_endpoint_uids)) show_error($"{_GMFUNCTION_} :: _endpoint_uids expected array", true);
    var __length__ = array_length(_endpoint_uids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_numeric(_endpoint_uids[_i])) show_error($"{_GMFUNCTION_} :: _endpoint_uids[_i] expected number", true);
        buffer_write(__args_buffer__, buffer_u32, _endpoint_uids[_i]);
    }

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_endpoint_get_endpoint_statistics(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyEndpointStatisticsInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @returns {Struct.PartyMessageInfo}
 */
function playfab_party_info_message()
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __playfab_party_info_message(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __PartyMessageInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Id.Buffer} _output
 * @param {Real} _offset
 * @returns {Real}
 */
function playfab_party_read_message(_output, _offset)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _output, type: Buffer
    if (!buffer_exists(_output)) show_error($"{_GMFUNCTION_} :: _output expected Id.Buffer", true);
    __GMPlayFabParty_queue_buffer(buffer_get_address(_output), buffer_get_size(_output));

    // param: _offset, type: UInt32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_u32, _offset);

    var __return_value__ = __playfab_party_read_message(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function playfab_party_read_message_done (no wrapper is required)


// Skipping function playfab_party_read_messages_clear (no wrapper is required)


// Skipping function playfab_party_processing_state_changes (no wrapper is required)


/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_regions_changed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_regions_changed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_destroy_local_user_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_destroy_local_user_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_create_new_network(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_create_new_network(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_connect_to_network_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_connect_to_network_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_create_endpoint_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_create_endpoint_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_endpoint_created(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_endpoint_created(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_endpoint_destroyed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_endpoint_destroyed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_chat_text_received(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_chat_text_received(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_authenticate_local_user_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_authenticate_local_user_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_local_user_removed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_local_user_removed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_leave_network_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_leave_network_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_network_destroyed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_network_destroyed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_network_configuration_made_available(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_network_configuration_made_available(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_remote_device_created(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_remote_device_created(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_remote_device_joined_network(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_remote_device_joined_network(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_remote_device_destroyed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_remote_device_destroyed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_remote_device_left_network(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_remote_device_left_network(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_chat_control_joined_network(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_chat_control_joined_network(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_chat_control_left_network(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_chat_control_left_network(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_chat_control_destroyed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_chat_control_destroyed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_chat_control_created(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_chat_control_created(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_connect_chat_control_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_connect_chat_control_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_create_chat_control_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_create_chat_control_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_local_chat_audio_input_changed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_local_chat_audio_input_changed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_set_chat_audio_input_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_set_chat_audio_input_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_set_chat_audio_output_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_set_chat_audio_output_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_local_chat_audio_output_changed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_local_chat_audio_output_changed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_voice_chat_transcription_received(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_voice_chat_transcription_received(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_set_transcription_options_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_set_transcription_options_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_synthesize_text_to_speech_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_synthesize_text_to_speech_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_set_text_to_speech_profile_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_set_text_to_speech_profile_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_set_language_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_set_language_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_invitation_created(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_invitation_created(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_unknown_state_change(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_unknown_state_change(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 */
function playfab_party_set_callback_endpoint_message_received(_callback)
{
    var __available__ = __GMPlayFabParty_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMPlayFabParty_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __playfab_party_set_callback_endpoint_message_received(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/// @ignore
function __GMPlayFabParty_get_decoders()
{
    static __decoders__ = [
        __PartyRegionInfo_decode,
        __PartyAudioDeviceSelection_decode,
        __PartyTextToSpeechProfileInfo_decode,
        __PartyEndpointInfo_decode,
        __PartyInvitationInfo_decode,
        __PartyNetworkConfigurationInfo_decode,
        __PartyNetworkStatisticsInfo_decode,
        __PartyEndpointStatisticsInfo_decode,
        __PartyInvitationConfiguration_decode,
        __PartyNetworkConfiguration_decode,
        __PartyAudioFormatConfiguration_decode,
        __PartyMessageInfo_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMPlayFabParty_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(__GMPlayFabParty_invocation_handler, __GMPlayFabParty_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMPlayFabParty_is_available()
{
    static __available__ = extension_exists("GMPlayFabParty");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export PARTY_MAX_NETWORK_CONFIGURATION_MAX_DEVICE_COUNT, PARTY_MAX_DIRECT_PEER_CONNECTIONS_PER_DEVICE, PARTY_MAX_NETWORK_CONFIGURATION_MAX_ENDPOINTS_PER_DEVICE_COUNT, PARTY_MAX_LOCAL_USERS_PER_DEVICE_COUNT, PARTY_OPAQUE_CONNECTION_INFORMATION_BYTE_COUNT, PARTY_MAX_INVITATION_IDENTIFIER_STRING_LENGTH, PARTY_MAX_INVITATION_ENTITY_ID_COUNT, PARTY_MAX_ENTITY_ID_STRING_LENGTH, PARTY_NETWORK_IDENTIFIER_STRING_LENGTH, PARTY_MAX_REGION_NAME_STRING_LENGTH, PARTY_MAX_SERIALIZED_NETWORK_DESCRIPTOR_STRING_LENGTH, PARTY_MAX_AUDIO_DEVICE_IDENTIFIER_STRING_LENGTH, PARTY_MAX_LANGUAGE_CODE_STRING_LENGTH, PARTY_MAX_CHAT_TEXT_MESSAGE_STRING_LENGTH, PARTY_MAX_CHAT_TRANSCRIPTION_MESSAGE_STRING_LENGTH, PARTY_MAX_TEXT_TO_SPEECH_PROFILE_IDENTIFIER_STRING_LENGTH, PARTY_MAX_TEXT_TO_SPEECH_PROFILE_NAME_STRING_LENGTH, PARTY_MAX_TEXT_TO_SPEECH_INPUT_STRING_LENGTH, PARTY_MIN_SEND_MESSAGE_QUEUING_PRIORITY, PARTY_CHAT_SEND_MESSAGE_QUEUING_PRIORITY, PARTY_DEFAULT_SEND_MESSAGE_QUEUING_PRIORITY, PARTY_MAX_SEND_MESSAGE_QUEUING_PRIORITY, PartyStateChangeType, PartyStateChangeResult, PartyLocalUserRemovedReason, PartyDestroyedReason, PartyTextChatFilterLevel, PartyOption, PartyThreadId, PartyWorkMode, PartySendMessageOptions, PartyMessageReceivedOptions, PartyCancelMessagesFilterExpression, PartySynchronizeMessagesBetweenEndpointsOptions, PartyNetworkStatistic, PartyEndpointStatistic, PartyInvitationRevocability, PartyChatPermissionOptions, PartyAudioDeviceSelectionType, PartyAudioInputState, PartyAudioOutputState, PartyLocalChatControlChatIndicator, PartyChatControlChatIndicator, PartyGender, PartyAudioSourceType, PartyVoiceChatTranscriptionPhraseType, PartyVoiceChatTranscriptionOptions, PartyTextChatOptions, PartyTranslationReceivedOptions, PartySynthesizeTextToSpeechType, PartyAudioSampleType, PartyLocalUdpSocketBindAddressOptions, PartyDirectPeerConnectivityOptions, PartyDeviceConnectionType, PartyChatTextReceivedOptions, PartyVoiceAudioOptions, PartyExtensionError, PartyRegionInfo, PartyAudioDeviceSelection, PartyTextToSpeechProfileInfo, PartyEndpointInfo, PartyInvitationInfo, PartyNetworkConfigurationInfo, PartyNetworkStatisticsInfo, PartyEndpointStatisticsInfo, PartyInvitationConfiguration, PartyNetworkConfiguration, PartyAudioFormatConfiguration, PartyMessageInfo, playfab_party_get_regions, playfab_party_local_chat_control_synthesize_text_to_speech, playfab_party_local_chat_control_set_audio_input, playfab_party_local_chat_control_set_audio_output, playfab_party_local_chat_control_set_text_chat_options, playfab_party_local_chat_control_set_voice_audio_options, playfab_party_local_chat_control_set_permissions, playfab_party_local_chat_control_set_text_to_speech_profile, playfab_party_local_chat_control_set_transcription_options, playfab_party_local_chat_control_send_text, playfab_party_local_chat_control_configure_audio_manipulation_voice_stream, playfab_party_local_chat_control_configure_audio_manipulation_capture_stream, playfab_party_local_chat_control_configure_audio_manipulation_render_stream, playfab_party_local_chat_control_get_audio_input, playfab_party_local_chat_control_get_audio_output, playfab_party_local_chat_control_get_available_text_to_speech_profiles, playfab_party_create_new_network, playfab_party_network_create_invitation, playfab_party_network_get_invitations, playfab_party_network_get_endpoints, playfab_party_network_get_network_configuration, playfab_party_network_get_chat_controls, playfab_party_network_get_network_statistics, playfab_party_endpoint_send_message, playfab_party_endpoint_send_message_ext, playfab_party_endpoint_flush_messages, playfab_party_endpoint_get_endpoint_statistics, playfab_party_info_message, playfab_party_read_message, playfab_party_set_callback_regions_changed, playfab_party_set_callback_destroy_local_user_completed, playfab_party_set_callback_create_new_network, playfab_party_set_callback_connect_to_network_completed, playfab_party_set_callback_create_endpoint_completed, playfab_party_set_callback_endpoint_created, playfab_party_set_callback_endpoint_destroyed, playfab_party_set_callback_chat_text_received, playfab_party_set_callback_authenticate_local_user_completed, playfab_party_set_callback_local_user_removed, playfab_party_set_callback_leave_network_completed, playfab_party_set_callback_network_destroyed, playfab_party_set_callback_network_configuration_made_available, playfab_party_set_callback_remote_device_created, playfab_party_set_callback_remote_device_joined_network, playfab_party_set_callback_remote_device_destroyed, playfab_party_set_callback_remote_device_left_network, playfab_party_set_callback_chat_control_joined_network, playfab_party_set_callback_chat_control_left_network, playfab_party_set_callback_chat_control_destroyed, playfab_party_set_callback_chat_control_created, playfab_party_set_callback_connect_chat_control_completed, playfab_party_set_callback_create_chat_control_completed, playfab_party_set_callback_local_chat_audio_input_changed, playfab_party_set_callback_set_chat_audio_input_completed, playfab_party_set_callback_set_chat_audio_output_completed, playfab_party_set_callback_local_chat_audio_output_changed, playfab_party_set_callback_voice_chat_transcription_received, playfab_party_set_callback_set_transcription_options_completed, playfab_party_set_callback_synthesize_text_to_speech_completed, playfab_party_set_callback_set_text_to_speech_profile_completed, playfab_party_set_callback_set_language_completed, playfab_party_set_callback_invitation_created, playfab_party_set_callback_populate_available_text_to_speech_profiles_completed, playfab_party_set_callback_unknown_state_change, playfab_party_set_callback_endpoint_message_received
