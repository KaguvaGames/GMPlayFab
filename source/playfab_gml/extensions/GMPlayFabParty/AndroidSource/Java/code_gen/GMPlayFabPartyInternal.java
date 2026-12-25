package ${YYAndroidPackageName};
import static com.gamemaker.ExtensionCore.ExtBridge.GMPlayFabPartyBridge.*;
import java.lang.String;
import java.nio.ByteBuffer;

public class GMPlayFabPartyInternal extends RunnerSocial {
    public double __EXT_NATIVE__GMPlayFabParty_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__GMPlayFabParty_invocation_handler(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__GMPlayFabParty_queue_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__GMPlayFabParty_queue_buffer(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_last_error()
    {
        return __EXT_JNI__playfab_party_last_error();
    }
    public String __EXT_NATIVE__playfab_party_get_error_message(double error)
    {
        return __EXT_JNI__playfab_party_get_error_message(error);
    }
    public double __EXT_NATIVE__playfab_party_initialize(String title_id)
    {
        return __EXT_JNI__playfab_party_initialize(title_id);
    }
    public double __EXT_NATIVE__playfab_party_cleanup()
    {
        return __EXT_JNI__playfab_party_cleanup();
    }
    public double __EXT_NATIVE__playfab_party_is_initialized()
    {
        return __EXT_JNI__playfab_party_is_initialized();
    }
    public double __EXT_NATIVE__playfab_party_extension_finish()
    {
        return __EXT_JNI__playfab_party_extension_finish();
    }
    public double __EXT_NATIVE__playfab_party_get_regions(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_get_regions(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_create_local_user(String entity_id, String entity_token)
    {
        return __EXT_JNI__playfab_party_create_local_user(entity_id, entity_token);
    }
    public String __EXT_NATIVE__playfab_party_local_user_get_entity_id()
    {
        return __EXT_JNI__playfab_party_local_user_get_entity_id();
    }
    public double __EXT_NATIVE__playfab_party_local_user_update_entity_token(String entity_token)
    {
        return __EXT_JNI__playfab_party_local_user_update_entity_token(entity_token);
    }
    public double __EXT_NATIVE__playfab_party_create_local_chat_control(String language_code)
    {
        return __EXT_JNI__playfab_party_create_local_chat_control(language_code);
    }
    public double __EXT_NATIVE__playfab_party_destroy_local_chat_control()
    {
        return __EXT_JNI__playfab_party_destroy_local_chat_control();
    }
    public String __EXT_NATIVE__playfab_party_local_chat_control_get_entity_id()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_entity_id();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_synthesize_text_to_speech(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_synthesize_text_to_speech(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_input(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_audio_input(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_output(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_audio_output(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_populate_available_text_to_speech_profiles()
    {
        return __EXT_JNI__playfab_party_local_chat_control_populate_available_text_to_speech_profiles();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_text_chat_options(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_text_chat_options(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_voice_audio_options(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_voice_audio_options(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_language(String language_code)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_language(language_code);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_encoder_bitrate(double bitrate)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_audio_encoder_bitrate(bitrate);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_incoming_audio_muted(String chat_control_entity_id, double muted)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_incoming_audio_muted(chat_control_entity_id, muted);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_incoming_audio_muted(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_incoming_audio_muted(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_incoming_text_muted(String chat_control_entity_id, double muted)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_incoming_text_muted(chat_control_entity_id, muted);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_incoming_text_muted(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_incoming_text_muted(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_permissions(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_permissions(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_permissions(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_permissions(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_input_muted(double muted)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_audio_input_muted(muted);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_input_muted()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_input_muted();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_text_to_speech_profile(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_text_to_speech_profile(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_transcription_options(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_transcription_options(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_send_text(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_send_text(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_render_stream(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_configure_audio_manipulation_render_stream(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_voice_stream()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_manipulation_voice_stream();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_capture_stream()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_manipulation_capture_stream();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_render_stream()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_manipulation_render_stream();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_input(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_input(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_output(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_output(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_set_audio_render_volume(String chat_control_entity_id, double volume)
    {
        return __EXT_JNI__playfab_party_local_chat_control_set_audio_render_volume(chat_control_entity_id, volume);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_render_volume(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_render_volume(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles_count()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_available_text_to_speech_profiles_count();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles(double index, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_available_text_to_speech_profiles(index, __ret_buffer, __ret_buffer_length);
    }
    public String __EXT_NATIVE__playfab_party_local_chat_control_get_language()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_language();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_local_chat_indicator()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_local_chat_indicator();
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_chat_indicator(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_chat_indicator(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_local_chat_control_get_audio_encoder_bitrate()
    {
        return __EXT_JNI__playfab_party_local_chat_control_get_audio_encoder_bitrate();
    }
    public double __EXT_NATIVE__playfab_party_create_new_network(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_create_new_network(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_connect_to_network(String serialized_network_descriptor)
    {
        return __EXT_JNI__playfab_party_connect_to_network(serialized_network_descriptor);
    }
    public double __EXT_NATIVE__playfab_party_network_remove_local_user()
    {
        return __EXT_JNI__playfab_party_network_remove_local_user();
    }
    public double __EXT_NATIVE__playfab_party_network_create_invitation(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_network_create_invitation(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_network_revoke_invitation()
    {
        return __EXT_JNI__playfab_party_network_revoke_invitation();
    }
    public double __EXT_NATIVE__playfab_party_network_get_invitations(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_network_get_invitations(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_network_destroy_endpoint()
    {
        return __EXT_JNI__playfab_party_network_destroy_endpoint();
    }
    public double __EXT_NATIVE__playfab_party_network_leave_network()
    {
        return __EXT_JNI__playfab_party_network_leave_network();
    }
    public double __EXT_NATIVE__playfab_party_network_get_endpoints(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_network_get_endpoints(__ret_buffer, __ret_buffer_length);
    }
    public String __EXT_NATIVE__playfab_party_network_get_network_descriptor()
    {
        return __EXT_JNI__playfab_party_network_get_network_descriptor();
    }
    public double __EXT_NATIVE__playfab_party_network_get_network_configuration(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_network_get_network_configuration(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_network_kick_device(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_network_kick_device(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_network_kick_user(String entity_id)
    {
        return __EXT_JNI__playfab_party_network_kick_user(entity_id);
    }
    public double __EXT_NATIVE__playfab_party_network_disconnect_chat_control()
    {
        return __EXT_JNI__playfab_party_network_disconnect_chat_control();
    }
    public double __EXT_NATIVE__playfab_party_network_get_chat_controls(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_network_get_chat_controls(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_network_get_network_statistics(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_network_get_network_statistics(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_network_get_device_connection_type(String chat_control_entity_id)
    {
        return __EXT_JNI__playfab_party_network_get_device_connection_type(chat_control_entity_id);
    }
    public double __EXT_NATIVE__playfab_party_network_authenticate_local_user(String invitation_identifier)
    {
        return __EXT_JNI__playfab_party_network_authenticate_local_user(invitation_identifier);
    }
    public double __EXT_NATIVE__playfab_party_network_connect_chat_control()
    {
        return __EXT_JNI__playfab_party_network_connect_chat_control();
    }
    public double __EXT_NATIVE__playfab_party_network_create_endpoint()
    {
        return __EXT_JNI__playfab_party_network_create_endpoint();
    }
    public double __EXT_NATIVE__playfab_party_endpoint_send_message(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_endpoint_send_message(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_endpoint_send_message_ext(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_endpoint_send_message_ext(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_endpoint_flush_messages(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_endpoint_flush_messages(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_endpoint_get_endpoint_statistics(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_endpoint_get_endpoint_statistics(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_info_message(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__playfab_party_info_message(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_read_message(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_read_message(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_read_message_done()
    {
        return __EXT_JNI__playfab_party_read_message_done();
    }
    public double __EXT_NATIVE__playfab_party_read_messages_clear()
    {
        return __EXT_JNI__playfab_party_read_messages_clear();
    }
    public double __EXT_NATIVE__playfab_party_processing_state_changes()
    {
        return __EXT_JNI__playfab_party_processing_state_changes();
    }
    public double __EXT_NATIVE__playfab_party_set_callback_regions_changed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_regions_changed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_destroy_local_user_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_destroy_local_user_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_create_new_network(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_create_new_network(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_connect_to_network_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_connect_to_network_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_create_endpoint_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_create_endpoint_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_endpoint_created(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_endpoint_created(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_endpoint_destroyed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_endpoint_destroyed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_chat_text_received(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_chat_text_received(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_authenticate_local_user_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_authenticate_local_user_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_local_user_removed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_local_user_removed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_leave_network_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_leave_network_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_network_destroyed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_network_destroyed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_network_configuration_made_available(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_network_configuration_made_available(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_remote_device_created(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_remote_device_created(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_remote_device_joined_network(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_remote_device_joined_network(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_remote_device_destroyed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_remote_device_destroyed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_remote_device_left_network(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_remote_device_left_network(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_chat_control_joined_network(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_chat_control_joined_network(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_chat_control_left_network(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_chat_control_left_network(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_chat_control_destroyed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_chat_control_destroyed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_chat_control_created(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_chat_control_created(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_connect_chat_control_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_connect_chat_control_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_create_chat_control_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_create_chat_control_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_local_chat_audio_input_changed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_local_chat_audio_input_changed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_set_chat_audio_input_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_set_chat_audio_input_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_set_chat_audio_output_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_set_chat_audio_output_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_local_chat_audio_output_changed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_local_chat_audio_output_changed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_voice_chat_transcription_received(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_voice_chat_transcription_received(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_set_transcription_options_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_set_transcription_options_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_synthesize_text_to_speech_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_synthesize_text_to_speech_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_set_text_to_speech_profile_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_set_text_to_speech_profile_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_set_language_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_set_language_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_invitation_created(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_invitation_created(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_unknown_state_change(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_unknown_state_change(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__playfab_party_set_callback_endpoint_message_received(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__playfab_party_set_callback_endpoint_message_received(__arg_buffer, __arg_buffer_length);
    }
}