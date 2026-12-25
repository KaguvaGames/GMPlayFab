/**
 * @function_partial playfab_party_last_error
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_get_error_message
 * @param {Real} error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial playfab_party_initialize
 * @param {String} title_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_cleanup
 * @function_end
 */

/**
 * @function_partial playfab_party_is_initialized
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_extension_finish
 * @function_end
 */

/**
 * @function_partial playfab_party_get_regions
 * @returns {Array[Struct.PartyRegionInfo]}
 * @function_end
 */

/**
 * @function_partial playfab_party_create_local_user
 * @param {String} entity_id
 * @param {String} entity_token
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_user_get_entity_id
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_user_update_entity_token
 * @param {String} entity_token
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_create_local_chat_control
 * @param {String} language_code
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_destroy_local_chat_control
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_entity_id
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_synthesize_text_to_speech
 * @param {Enum.PartySynthesizeTextToSpeechType} type
 * @param {String} text
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_audio_input
 * @param {Enum.PartyAudioDeviceSelectionType} selection_type
 * @param {String} device_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_audio_output
 * @param {Enum.PartyAudioDeviceSelectionType} selection_type
 * @param {String} device_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_populate_available_text_to_speech_profiles
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_text_chat_options
 * @param {Enum.PartyTextChatOptions} options
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_voice_audio_options
 * @param {Enum.PartyVoiceAudioOptions} options
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_language
 * @param {String} language_code
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_audio_encoder_bitrate
 * @param {Real} bitrate
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_incoming_audio_muted
 * @param {String} chat_control_entity_id
 * @param {Bool} muted
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_incoming_audio_muted
 * @param {String} chat_control_entity_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_incoming_text_muted
 * @param {String} chat_control_entity_id
 * @param {Bool} muted
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_incoming_text_muted
 * @param {String} chat_control_entity_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_permissions
 * @param {String} chat_control_entity_id
 * @param {Enum.PartyChatPermissionOptions} options
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_permissions
 * @param {String} chat_control_entity_id
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_audio_input_muted
 * @param {Bool} muted
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_input_muted
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_text_to_speech_profile
 * @param {Enum.PartySynthesizeTextToSpeechType} type
 * @param {String} profile_identifier
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_transcription_options
 * @param {Enum.PartyVoiceChatTranscriptionOptions} options
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_send_text
 * @param {Array[String]} target_chat_control_entity_ids
 * @param {String} text
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_configure_audio_manipulation_voice_stream
 * @param {Struct.PartyAudioFormatConfiguration} configuration
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_configure_audio_manipulation_capture_stream
 * @param {Struct.PartyAudioFormatConfiguration} configuration
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_configure_audio_manipulation_render_stream
 * @param {Struct.PartyAudioFormatConfiguration} configuration
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_manipulation_voice_stream
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_manipulation_capture_stream
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_manipulation_render_stream
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_input
 * @returns {Struct.PartyAudioDeviceSelection}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_output
 * @returns {Struct.PartyAudioDeviceSelection}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_set_audio_render_volume
 * @param {String} chat_control_entity_id
 * @param {Real} volume
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_render_volume
 * @param {String} chat_control_entity_id
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_available_text_to_speech_profiles_count
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_available_text_to_speech_profiles
 * @param {Real} index
 * @returns {Struct.PartyTextToSpeechProfileInfo}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_language
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_local_chat_indicator
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_chat_indicator
 * @param {String} chat_control_entity_id
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_local_chat_control_get_audio_encoder_bitrate
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_create_new_network
 * @param {Struct.PartyInvitationConfiguration} invitation_configuration
 * @param {Struct.PartyNetworkConfiguration} network_configuration
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_connect_to_network
 * @param {String} serialized_network_descriptor
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_remove_local_user
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_create_invitation
 * @param {String} identifier
 * @param {Enum.PartyInvitationRevocability} revocability
 * @param {Array[String]} entity_ids
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_revoke_invitation
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_invitations
 * @returns {Array[Struct.PartyInvitationInfo]}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_destroy_endpoint
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_leave_network
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_endpoints
 * @returns {Array[Struct.PartyEndpointInfo]}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_network_descriptor
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_network_configuration
 * @returns {Struct.PartyNetworkConfigurationInfo}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_kick_device
 * @param {String} chat_control_entity_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_kick_user
 * @param {String} entity_id
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_disconnect_chat_control
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_chat_controls
 * @returns {Array[String]}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_network_statistics
 * @returns {Struct.PartyNetworkStatisticsInfo}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_get_device_connection_type
 * @param {String} chat_control_entity_id
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_authenticate_local_user
 * @param {String} invitation_identifier
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_connect_chat_control
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_network_create_endpoint
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_endpoint_send_message
 * @param {Buffer} data
 * @param {Real} data_length
 * @param {Enum.PartySendMessageOptions} delivery_options
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_endpoint_send_message_ext
 * @param {Array[Real]} endpoint_uids
 * @param {Buffer} data
 * @param {Real} data_length
 * @param {Enum.PartySendMessageOptions} delivery_options
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_endpoint_flush_messages
 * @param {Array[Real]} endpoint_uids
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_endpoint_get_endpoint_statistics
 * @param {Array[Real]} endpoint_uids
 * @returns {Struct.PartyEndpointStatisticsInfo}
 * @function_end
 */

/**
 * @function_partial playfab_party_info_message
 * @returns {Struct.PartyMessageInfo}
 * @function_end
 */

/**
 * @function_partial playfab_party_read_message
 * @param {Buffer} output
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial playfab_party_read_message_done
 * @function_end
 */

/**
 * @function_partial playfab_party_read_messages_clear
 * @function_end
 */

/**
 * @function_partial playfab_party_processing_state_changes
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_regions_changed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_destroy_local_user_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_create_new_network
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_connect_to_network_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_create_endpoint_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_endpoint_created
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_endpoint_destroyed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_chat_text_received
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_authenticate_local_user_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_local_user_removed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_leave_network_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_network_destroyed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_network_configuration_made_available
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_remote_device_created
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_remote_device_joined_network
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_remote_device_destroyed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_remote_device_left_network
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_chat_control_joined_network
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_chat_control_left_network
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_chat_control_destroyed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_chat_control_created
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_connect_chat_control_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_create_chat_control_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_local_chat_audio_input_changed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_set_chat_audio_input_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_set_chat_audio_output_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_local_chat_audio_output_changed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_voice_chat_transcription_received
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_set_transcription_options_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_synthesize_text_to_speech_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_set_text_to_speech_profile_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_set_language_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_invitation_created
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_populate_available_text_to_speech_profiles_completed
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_unknown_state_change
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial playfab_party_set_callback_endpoint_message_received
 * @param {Function} callback
 * @function_end
 */

/**
 * @struct_partial PartyRegionInfo
 * @member {String} region_name
 * @member {Real} round_trip_latency_in_milliseconds
 * @struct_end
 */

/**
 * @struct_partial PartyAudioDeviceSelection
 * @member {Enum.PartyAudioDeviceSelectionType} selection_type
 * @member {String} selection_context
 * @member {String} device_id
 * @struct_end
 */

/**
 * @struct_partial PartyTextToSpeechProfileInfo
 * @member {Enum.PartyGender} gender
 * @member {String} identifier
 * @member {String} language_code
 * @member {String} name
 * @struct_end
 */

/**
 * @struct_partial PartyEndpointInfo
 * @member {Real} uid
 * @member {String} entity_id
 * @struct_end
 */

/**
 * @struct_partial PartyInvitationInfo
 * @member {String} creator_entity_id
 * @member {Array[String]} entity_ids
 * @member {String} identifier
 * @member {Enum.PartyInvitationRevocability} revocability
 * @struct_end
 */

/**
 * @struct_partial PartyNetworkConfigurationInfo
 * @member {Real} max_user_count
 * @member {Real} max_device_count
 * @member {Real} max_users_per_device_count
 * @member {Real} max_devices_per_user_count
 * @member {Real} max_endpoints_per_device_count
 * @member {Enum.PartyDirectPeerConnectivityOptions} direct_peer_connectivity_options
 * @struct_end
 */

/**
 * @struct_partial PartyNetworkStatisticsInfo
 * @member {Real} average_relay_server_round_trip_latency_in_milliseconds
 * @member {Real} sent_protocol_packets
 * @member {Real} sent_protocol_bytes
 * @member {Real} retried_protocol_packets
 * @member {Real} retried_protocol_bytes
 * @member {Real} dropped_protocol_packets
 * @member {Real} received_protocol_packets
 * @member {Real} received_protocol_bytes
 * @member {Real} currently_queued_send_messages
 * @member {Real} currently_queued_send_message_bytes
 * @member {Real} currently_active_send_messages
 * @member {Real} currently_active_send_message_bytes
 * @member {Real} timed_out_send_messages
 * @member {Real} timed_out_send_message_bytes
 * @member {Real} canceled_send_messages
 * @member {Real} canceled_send_message_bytes
 * @struct_end
 */

/**
 * @struct_partial PartyEndpointStatisticsInfo
 * @member {Real} currently_queued_send_messages
 * @member {Real} currently_queued_send_message_bytes
 * @member {Real} currently_active_send_messages
 * @member {Real} currently_active_send_message_bytes
 * @member {Real} timed_out_send_messages
 * @member {Real} timed_out_send_message_bytes
 * @member {Real} canceled_send_messages
 * @member {Real} canceled_send_message_bytes
 * @member {Real} average_device_round_trip_latency_in_milliseconds
 * @struct_end
 */

/**
 * @struct_partial PartyInvitationConfiguration
 * @member {Array[String]} entity_ids
 * @member {String} identifier
 * @member {Enum.PartyInvitationRevocability} revocability
 * @struct_end
 */

/**
 * @struct_partial PartyNetworkConfiguration
 * @member {Real} max_user_count
 * @member {Real} max_device_count
 * @member {Real} max_users_per_device_count
 * @member {Real} max_devices_per_user_count
 * @member {Real} max_endpoints_per_device_count
 * @member {Enum.PartyDirectPeerConnectivityOptions} direct_peer_connectivity_options
 * @struct_end
 */

/**
 * @struct_partial PartyAudioFormatConfiguration
 * @member {Real} samples_per_second
 * @member {Real} channel_mask
 * @member {Real} channel_count
 * @member {Real} bits_per_sample
 * @member {Enum.PartyAudioSampleType} sample_type
 * @member {Bool} interleaved
 * @member {Real} max_total_audio_buffer_size_in_milliseconds
 * @struct_end
 */

/**
 * @struct_partial PartyMessageInfo
 * @member {Bool} available
 * @member {Struct.PartyEndpointInfo} sender_endpoint
 * @member {Array[Struct.PartyEndpointInfo]} receiver_endpoints
 * @member {Enum.PartyMessageReceivedOptions} options
 * @member {Real} size
 * @struct_end
 */

/**
 * @enum_partial PartyStateChangeType
 * @member REGIONS_CHANGED
 * @member DESTROY_LOCAL_USER_COMPLETED
 * @member CREATE_NEW_NETWORK_COMPLETED
 * @member CONNECT_TO_NETWORK_COMPLETED
 * @member AUTHENTICATE_LOCAL_USER_COMPLETED
 * @member NETWORK_CONFIGURATION_MADE_AVAILABLE
 * @member NETWORK_DESCRIPTOR_CHANGED
 * @member LOCAL_USER_REMOVED
 * @member REMOVE_LOCAL_USER_COMPLETED
 * @member LOCAL_USER_KICKED
 * @member CREATE_ENDPOINT_COMPLETED
 * @member DESTROY_ENDPOINT_COMPLETED
 * @member ENDPOINT_CREATED
 * @member ENDPOINT_DESTROYED
 * @member REMOTE_DEVICE_CREATED
 * @member REMOTE_DEVICE_DESTROYED
 * @member REMOTE_DEVICE_JOINED_NETWORK
 * @member REMOTE_DEVICE_LEFT_NETWORK
 * @member DEVICE_PROPERTIES_CHANGED
 * @member LEAVE_NETWORK_COMPLETED
 * @member NETWORK_DESTROYED
 * @member ENDPOINT_MESSAGE_RECEIVED
 * @member DATA_BUFFERS_RETURNED
 * @member ENDPOINT_PROPERTIES_CHANGED
 * @member SYNCHRONIZE_MESSAGES_BETWEEN_ENDPOINTS_COMPLETED
 * @member NETWORK_PROPERTIES_CHANGED
 * @member KICK_DEVICE_COMPLETED
 * @member KICK_USER_COMPLETED
 * @member CREATE_CHAT_CONTROL_COMPLETED
 * @member DESTROY_CHAT_CONTROL_COMPLETED
 * @member CHAT_CONTROL_CREATED
 * @member CHAT_CONTROL_DESTROYED
 * @member SET_CHAT_AUDIO_ENCODER_BITRATE_COMPLETED
 * @member CHAT_TEXT_RECEIVED
 * @member VOICE_CHAT_TRANSCRIPTION_RECEIVED
 * @member SET_CHAT_AUDIO_INPUT_COMPLETED
 * @member SET_CHAT_AUDIO_OUTPUT_COMPLETED
 * @member LOCAL_CHAT_AUDIO_INPUT_CHANGED
 * @member LOCAL_CHAT_AUDIO_OUTPUT_CHANGED
 * @member SET_TEXT_TO_SPEECH_PROFILE_COMPLETED
 * @member SYNTHESIZE_TEXT_TO_SPEECH_COMPLETED
 * @member CHAT_CONTROL_PROPERTIES_CHANGED
 * @member CHAT_CONTROL_JOINED_NETWORK
 * @member CHAT_CONTROL_LEFT_NETWORK
 * @member CONNECT_CHAT_CONTROL_COMPLETED
 * @member DISCONNECT_CHAT_CONTROL_COMPLETED
 * @member POPULATE_AVAILABLE_TEXT_TO_SPEECH_PROFILES_COMPLETED
 * @member CREATE_INVITATION_COMPLETED
 * @member REVOKE_INVITATION_COMPLETED
 * @member INVITATION_CREATED
 * @member INVITATION_DESTROYED
 * @member SET_LANGUAGE_COMPLETED
 * @member SET_TRANSCRIPTION_OPTIONS_COMPLETED
 * @member SET_TEXT_CHAT_OPTIONS_COMPLETED
 * @member CONFIGURE_AUDIO_MANIPULATION_VOICE_STREAM_COMPLETED
 * @member CONFIGURE_AUDIO_MANIPULATION_CAPTURE_STREAM_COMPLETED
 * @member CONFIGURE_AUDIO_MANIPULATION_RENDER_STREAM_COMPLETED
 * @enum_end
 */

/**
 * @enum_partial PartyStateChangeResult
 * @member PARTY_STATE_CHANGE_RESULT_SUCCEEDED
 * @member PARTY_STATE_CHANGE_RESULT_UNKNOWN_ERROR
 * @member PARTY_STATE_CHANGE_RESULT_CANCELED_BY_TITLE
 * @member PARTY_STATE_CHANGE_RESULT_INTERNET_CONNECTIVITY_ERROR
 * @member PARTY_STATE_CHANGE_RESULT_PARTY_SERVICE_ERROR
 * @member PARTY_STATE_CHANGE_RESULT_NO_SERVERS_AVAILABLE
 * @member PARTY_STATE_CHANGE_RESULT_USER_NOT_AUTHORIZED
 * @member PARTY_STATE_CHANGE_RESULT_USER_CREATE_NETWORK_THROTTLED
 * @member PARTY_STATE_CHANGE_RESULT_TITLE_NOT_ENABLED_FOR_PARTY
 * @member PARTY_STATE_CHANGE_RESULT_NETWORK_LIMIT_REACHED
 * @member PARTY_STATE_CHANGE_RESULT_NETWORK_NO_LONGER_EXISTS
 * @member PARTY_STATE_CHANGE_RESULT_NETWORK_NOT_JOINABLE
 * @member PARTY_STATE_CHANGE_RESULT_VERSION_MISMATCH
 * @member PARTY_STATE_CHANGE_RESULT_LEAVE_NETWORK_CALLED
 * @member PARTY_STATE_CHANGE_RESULT_FAILED_TO_BIND_TO_LOCAL_UDP_SOCKET
 * @enum_end
 */

/**
 * @enum_partial PartyLocalUserRemovedReason
 * @member AUTHENTICATION_FAILED
 * @member REMOVE_LOCAL_USER
 * @member DESTROY_LOCAL_USER
 * @member DESTROY_NETWORK
 * @enum_end
 */

/**
 * @enum_partial PartyDestroyedReason
 * @member REQUESTED
 * @member DISCONNECTED
 * @member KICKED
 * @member DEVICE_LOST_AUTHENTICATION
 * @member CREATION_FAILED
 * @enum_end
 */

/**
 * @enum_partial PartyTextChatFilterLevel
 * @member FAMILY_FRIENDLY
 * @member MEDIUM
 * @member MATURE
 * @enum_end
 */

/**
 * @enum_partial PartyOption
 * @member LOCAL_UDP_SOCKET_BIND_ADDRESS
 * @member LOCAL_DEVICE_DIRECT_PEER_CONNECTIVITY_OPTIONS_MASK
 * @member TEXT_CHAT_FILTER_LEVEL
 * @enum_end
 */

/**
 * @enum_partial PartyThreadId
 * @member AUDIO
 * @member NETWORKING
 * @enum_end
 */

/**
 * @enum_partial PartyWorkMode
 * @member AUTOMATIC
 * @member MANUAL
 * @enum_end
 */

/**
 * @enum_partial PartySendMessageOptions
 * @member DEFAULT
 * @member GUARANTEED_DELIVERY
 * @member BEST_EFFORT_DELIVERY
 * @member SEQUENTIAL_DELIVERY
 * @member NONSEQUENTIAL_DELIVERY
 * @member COPY_DATA_BUFFERS
 * @member DONT_COPY_DATA_BUFFERS
 * @member COALESCE_OPPORTUNISTICALLY
 * @member ALWAYS_COALESCE_UNTIL_FLUSHED
 * @member REQUIRE_TIMELY_ACKNOWLEDGEMENT
 * @member ALLOW_LAZY_ACKNOWLEDGEMENT
 * @enum_end
 */

/**
 * @enum_partial PartyMessageReceivedOptions
 * @member NONE
 * @member GUARANTEED_DELIVERY
 * @member SEQUENTIAL_DELIVERY
 * @member REQUIRED_FRAGMENTATION
 * @enum_end
 */

/**
 * @enum_partial PartyCancelMessagesFilterExpression
 * @member NONE
 * @member IDENTITY_AND_MASK_EQUALS_MATCH_VALUE
 * @member IDENTITY_AND_MASK_DOES_NOT_EQUAL_MATCH_VALUE
 * @enum_end
 */

/**
 * @enum_partial PartySynchronizeMessagesBetweenEndpointsOptions
 * @member NONE
 * @member SYNCHRONIZE_MESSAGES_WITH_SHARED_PROPERTIES
 * @enum_end
 */

/**
 * @enum_partial PartyNetworkStatistic
 * @member AVERAGE_RELAY_SERVER_ROUND_TRIP_LATENCY_IN_MILLISECONDS
 * @member SENT_PROTOCOL_PACKETS
 * @member SENT_PROTOCOL_BYTES
 * @member RETRIED_PROTOCOL_PACKETS
 * @member RETRIED_PROTOCOL_BYTES
 * @member DROPPED_PROTOCOL_PACKETS
 * @member RECEIVED_PROTOCOL_PACKETS
 * @member RECEIVED_PROTOCOL_BYTES
 * @member CURRENTLY_QUEUED_SEND_MESSAGES
 * @member CURRENTLY_QUEUED_SEND_MESSAGE_BYTES
 * @member CURRENTLY_ACTIVE_SEND_MESSAGES
 * @member CURRENTLY_ACTIVE_SEND_MESSAGE_BYTES
 * @member TIMED_OUT_SEND_MESSAGES
 * @member TIMED_OUT_SEND_MESSAGE_BYTES
 * @member CANCELED_SEND_MESSAGES
 * @member CANCELED_SEND_MESSAGE_BYTES
 * @enum_end
 */

/**
 * @enum_partial PartyEndpointStatistic
 * @member CURRENTLY_QUEUED_SEND_MESSAGES
 * @member CURRENTLY_QUEUED_SEND_MESSAGE_BYTES
 * @member CURRENTLY_ACTIVE_SEND_MESSAGES
 * @member CURRENTLY_ACTIVE_SEND_MESSAGE_BYTES
 * @member TIMED_OUT_SEND_MESSAGES
 * @member TIMED_OUT_SEND_MESSAGE_BYTES
 * @member CANCELED_SEND_MESSAGES
 * @member CANCELED_SEND_MESSAGE_BYTES
 * @member AVERAGE_DEVICE_ROUND_TRIP_LATENCY_IN_MILLISECONDS
 * @enum_end
 */

/**
 * @enum_partial PartyInvitationRevocability
 * @member CREATOR
 * @member ANYONE
 * @enum_end
 */

/**
 * @enum_partial PartyChatPermissionOptions
 * @member NONE
 * @member SEND_MICROPHONE_AUDIO
 * @member SEND_TEXT_TO_SPEECH_AUDIO
 * @member SEND_AUDIO
 * @member RECEIVE_MICROPHONE_AUDIO
 * @member RECEIVE_TEXT_TO_SPEECH_AUDIO
 * @member RECEIVE_AUDIO
 * @member RECEIVE_TEXT
 * @enum_end
 */

/**
 * @enum_partial PartyAudioDeviceSelectionType
 * @member NONE
 * @member SYSTEM_DEFAULT
 * @member PLATFORM_USER_DEFAULT
 * @member MANUAL
 * @enum_end
 */

/**
 * @enum_partial PartyAudioInputState
 * @member NO_INPUT
 * @member INITIALIZED
 * @member NOT_FOUND
 * @member USER_CONSENT_DENIED
 * @member UNSUPPORTED_FORMAT
 * @member ALREADY_IN_USE
 * @member UNKNOWN_ERROR
 * @enum_end
 */

/**
 * @enum_partial PartyAudioOutputState
 * @member NO_OUTPUT
 * @member INITIALIZED
 * @member NOT_FOUND
 * @member UNSUPPORTED_FORMAT
 * @member ALREADY_IN_USE
 * @member UNKNOWN_ERROR
 * @enum_end
 */

/**
 * @enum_partial PartyLocalChatControlChatIndicator
 * @member SILENT
 * @member TALKING
 * @member AUDIO_INPUT_MUTED
 * @member NO_AUDIO_INPUT
 * @enum_end
 */

/**
 * @enum_partial PartyChatControlChatIndicator
 * @member SILENT
 * @member TALKING
 * @member INCOMING_VOICE_DISABLED
 * @member INCOMING_COMMUNICATIONS_MUTED
 * @member NO_REMOTE_INPUT
 * @member REMOTE_AUDIO_INPUT_MUTED
 * @enum_end
 */

/**
 * @enum_partial PartyGender
 * @member NEUTRAL
 * @member FEMALE
 * @member MALE
 * @enum_end
 */

/**
 * @enum_partial PartyAudioSourceType
 * @member MICROPHONE
 * @member TEXT_TO_SPEECH
 * @enum_end
 */

/**
 * @enum_partial PartyVoiceChatTranscriptionPhraseType
 * @member HYPOTHESIS
 * @member FINAL
 * @enum_end
 */

/**
 * @enum_partial PartyVoiceChatTranscriptionOptions
 * @member NONE
 * @member TRANSCRIBE_SELF
 * @member TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_MATCHING_LANGUAGES
 * @member TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_NON_MATCHING_LANGUAGES
 * @member DISABLE_HYPOTHESIS_PHRASES
 * @member TRANSLATE_TO_LOCAL_LANGUAGE
 * @member DISABLE_PROFANITY_MASKING
 * @member TRANSCRIBE_SELF_REGARDLESS_OF_NETWORK_STATE
 * @enum_end
 */

/**
 * @enum_partial PartyTextChatOptions
 * @member NONE
 * @member TRANSLATE_TO_LOCAL_LANGUAGE
 * @member FILTER_OFFENSIVE_TEXT
 * @enum_end
 */

/**
 * @enum_partial PartyTranslationReceivedOptions
 * @member NONE
 * @member TRUNCATED
 * @enum_end
 */

/**
 * @enum_partial PartySynthesizeTextToSpeechType
 * @member NARRATION
 * @member VOICE_CHAT
 * @enum_end
 */

/**
 * @enum_partial PartyAudioSampleType
 * @member INTEGER
 * @member FLOAT
 * @enum_end
 */

/**
 * @enum_partial PartyLocalUdpSocketBindAddressOptions
 * @member NONE
 * @member EXCLUDE_GAME_CORE_PREFERRED_UDP_MULTIPLAYER_PORT
 * @enum_end
 */

/**
 * @enum_partial PartyDirectPeerConnectivityOptions
 * @member NONE
 * @member SAME_PLATFORM_TYPE
 * @member DIFFERENT_PLATFORM_TYPE
 * @member ANY_PLATFORM_TYPE
 * @member SAME_ENTITY_LOGIN_PROVIDER
 * @member DIFFERENT_ENTITY_LOGIN_PROVIDER
 * @member ANY_ENTITY_LOGIN_PROVIDER
 * @enum_end
 */

/**
 * @enum_partial PartyDeviceConnectionType
 * @member RELAY_SERVER
 * @member DIRECT_PEER_CONNECTION
 * @enum_end
 */

/**
 * @enum_partial PartyChatTextReceivedOptions
 * @member NONE
 * @member FILTERED_OFFENSIVE_TERMS
 * @member FILTERED_ENTIRE_MESSAGE
 * @member FILTERED_DUE_TO_ERROR
 * @enum_end
 */

/**
 * @enum_partial PartyVoiceAudioOptions
 * @member NONE
 * @member NOISE_SUPPRESSION
 * @enum_end
 */

/**
 * @enum_partial PartyExtensionError
 * @member NONE
 * @member NOT_INITIALIZED
 * @member NO_LOCAL_USER
 * @member NO_CHAT_CONTROL
 * @member NO_NETWORK
 * @member NO_ENDPOINT
 * @member NOT_FOUND
 * @member INVALID_ARGUMENT
 * @enum_end
 */

/**
 * @const_partial macros
 * @member PARTY_MAX_NETWORK_CONFIGURATION_MAX_DEVICE_COUNT (value: '128')
 * @member PARTY_MAX_DIRECT_PEER_CONNECTIONS_PER_DEVICE (value: '7')
 * @member PARTY_MAX_NETWORK_CONFIGURATION_MAX_ENDPOINTS_PER_DEVICE_COUNT (value: '32')
 * @member PARTY_MAX_LOCAL_USERS_PER_DEVICE_COUNT (value: '8')
 * @member PARTY_OPAQUE_CONNECTION_INFORMATION_BYTE_COUNT (value: '300')
 * @member PARTY_MAX_INVITATION_IDENTIFIER_STRING_LENGTH (value: '127')
 * @member PARTY_MAX_INVITATION_ENTITY_ID_COUNT (value: '1024')
 * @member PARTY_MAX_ENTITY_ID_STRING_LENGTH (value: '20')
 * @member PARTY_NETWORK_IDENTIFIER_STRING_LENGTH (value: '36')
 * @member PARTY_MAX_REGION_NAME_STRING_LENGTH (value: '19')
 * @member PARTY_MAX_SERIALIZED_NETWORK_DESCRIPTOR_STRING_LENGTH (value: '448')
 * @member PARTY_MAX_AUDIO_DEVICE_IDENTIFIER_STRING_LENGTH (value: '999')
 * @member PARTY_MAX_LANGUAGE_CODE_STRING_LENGTH (value: '84')
 * @member PARTY_MAX_CHAT_TEXT_MESSAGE_STRING_LENGTH (value: '1023')
 * @member PARTY_MAX_CHAT_TRANSCRIPTION_MESSAGE_STRING_LENGTH (value: '1023')
 * @member PARTY_MAX_TEXT_TO_SPEECH_PROFILE_IDENTIFIER_STRING_LENGTH (value: '255')
 * @member PARTY_MAX_TEXT_TO_SPEECH_PROFILE_NAME_STRING_LENGTH (value: '127')
 * @member PARTY_MAX_TEXT_TO_SPEECH_INPUT_STRING_LENGTH (value: '1023')
 * @member PARTY_MIN_SEND_MESSAGE_QUEUING_PRIORITY (value: '-5')
 * @member PARTY_CHAT_SEND_MESSAGE_QUEUING_PRIORITY (value: '-3')
 * @member PARTY_DEFAULT_SEND_MESSAGE_QUEUING_PRIORITY (value: '0')
 * @member PARTY_MAX_SEND_MESSAGE_QUEUING_PRIORITY (value: '5')
 * @const_end
 */

