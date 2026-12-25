// ##### extgen :: Auto-generated file do not edit!! #####

#import "GMPlayFabPartyInternal_ios.h"
#import "native/GMPlayFabPartyInternal_exports.h"
#import <objc/runtime.h>


extern "C" const char* extOptGetString(char* _ext, char* _opt);

// Adapter: matches const signature expected by the C++ API
static const char* ExtOptGetString(const char* ext, const char* opt)
{
    return extOptGetString(const_cast<char*>(ext), const_cast<char*>(opt));
}

static BOOL GMIsSubclassOf(Class cls, Class base)
{
    for (Class c = cls; c != Nil; c = class_getSuperclass(c)) {
        if (c == base) return YES;
    }
    return NO;
}

static void GMInjectSelectorsIntoSubclass(Class subclass, Class base)
{
    // Build set of methods already defined on subclass
    unsigned subCount = 0;
    Method *subList = class_copyMethodList(subclass, &subCount);

    CFMutableSetRef owned = CFSetCreateMutable(kCFAllocatorDefault, 0, NULL);
    for (unsigned i = 0; i < subCount; ++i) {
        CFSetAddValue(owned, method_getName(subList[i]));
    }

    // Walk base class methods
    unsigned baseCount = 0;
    Method *baseList = class_copyMethodList(base, &baseCount);

    for (unsigned i = 0; i < baseCount; ++i) {
        SEL sel = method_getName(baseList[i]);
        const char *name = sel_getName(sel);

        // Only inject extension selectors (methods prefixed with __EXT_NATIVE__)
        if (!name || strncmp(name, "__EXT_NATIVE__", 13) != 0) continue;

        // Add only if subclass doesn't already have it
        if (!CFSetContainsValue(owned, sel)) {
            IMP imp = method_getImplementation(baseList[i]);
            const char *types = method_getTypeEncoding(baseList[i]);
            if (class_addMethod(subclass, sel, imp, types)) {
                CFSetAddValue(owned, sel);
            }
        }
    }

    if (subList) free(subList);
    if (baseList) free(baseList);
    if (owned) CFRelease(owned);
}

@implementation GMPlayFabPartyInternal

+ (void)load
{
    // Find all loaded classes
    int num = objc_getClassList(NULL, 0);
    if (num <= 0) return;

    Class *classes = (Class *)malloc(sizeof(Class) * (unsigned)num);
    num = objc_getClassList(classes, num);

    Class base = [GMPlayFabPartyInternal class];

    for (int i = 0; i < num; ++i) {
        Class cls = classes[i];
        if (cls == base) continue;

        // We only care about direct or indirect subclasses
        if (GMIsSubclassOf(cls, base)) {
            GMInjectSelectorsIntoSubclass(cls, base);
        }
    }

    free(classes);

    gm::details::GMRTRunnerInterface ri{};
    ri.ExtOptGetString = &ExtOptGetString;
    GMExtensionInitialise(&ri, sizeof(ri));
}

- (double)__EXT_NATIVE__playfab_party_last_error
{
    return __EXT_NATIVE__playfab_party_last_error();
}
- (char*)__EXT_NATIVE__playfab_party_get_error_message:(double)error
{
    return __EXT_NATIVE__playfab_party_get_error_message(error);
}
- (double)__EXT_NATIVE__playfab_party_initialize:(char*)title_id
{
    return __EXT_NATIVE__playfab_party_initialize(title_id);
}
- (double)__EXT_NATIVE__playfab_party_cleanup
{
    return __EXT_NATIVE__playfab_party_cleanup();
}
- (double)__EXT_NATIVE__playfab_party_is_initialized
{
    return __EXT_NATIVE__playfab_party_is_initialized();
}
- (double)__EXT_NATIVE__playfab_party_extension_finish
{
    return __EXT_NATIVE__playfab_party_extension_finish();
}
- (double)__EXT_NATIVE__playfab_party_get_regions:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_get_regions(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_create_local_user:(char*)entity_id arg1:(char*)entity_token
{
    return __EXT_NATIVE__playfab_party_create_local_user(entity_id, entity_token);
}
- (char*)__EXT_NATIVE__playfab_party_local_user_get_entity_id
{
    return __EXT_NATIVE__playfab_party_local_user_get_entity_id();
}
- (double)__EXT_NATIVE__playfab_party_local_user_update_entity_token:(char*)entity_token
{
    return __EXT_NATIVE__playfab_party_local_user_update_entity_token(entity_token);
}
- (double)__EXT_NATIVE__playfab_party_create_local_chat_control:(char*)language_code
{
    return __EXT_NATIVE__playfab_party_create_local_chat_control(language_code);
}
- (double)__EXT_NATIVE__playfab_party_destroy_local_chat_control
{
    return __EXT_NATIVE__playfab_party_destroy_local_chat_control();
}
- (char*)__EXT_NATIVE__playfab_party_local_chat_control_get_entity_id
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_entity_id();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_synthesize_text_to_speech:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_synthesize_text_to_speech(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_audio_input:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_audio_input(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_audio_output:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_audio_output(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_populate_available_text_to_speech_profiles
{
    return __EXT_NATIVE__playfab_party_local_chat_control_populate_available_text_to_speech_profiles();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_text_chat_options:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_text_chat_options(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_voice_audio_options:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_voice_audio_options(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_language:(char*)language_code
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_language(language_code);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_audio_encoder_bitrate:(double)bitrate
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_audio_encoder_bitrate(bitrate);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_incoming_audio_muted:(char*)chat_control_entity_id arg1:(double)muted
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_incoming_audio_muted(chat_control_entity_id, muted);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_incoming_audio_muted:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_incoming_audio_muted(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_incoming_text_muted:(char*)chat_control_entity_id arg1:(double)muted
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_incoming_text_muted(chat_control_entity_id, muted);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_incoming_text_muted:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_incoming_text_muted(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_permissions:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_permissions(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_permissions:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_permissions(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_audio_input_muted:(double)muted
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_audio_input_muted(muted);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_input_muted
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_input_muted();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_text_to_speech_profile:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_text_to_speech_profile(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_transcription_options:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_transcription_options(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_send_text:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_send_text(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_render_stream:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_render_stream(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_voice_stream
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_voice_stream();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_capture_stream
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_capture_stream();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_render_stream
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_render_stream();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_input:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_input(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_output:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_output(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_set_audio_render_volume:(char*)chat_control_entity_id arg1:(double)volume
{
    return __EXT_NATIVE__playfab_party_local_chat_control_set_audio_render_volume(chat_control_entity_id, volume);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_render_volume:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_render_volume(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles_count
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles_count();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles:(double)index arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles(index, __ret_buffer, __ret_buffer_length);
}
- (char*)__EXT_NATIVE__playfab_party_local_chat_control_get_language
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_language();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_local_chat_indicator
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_local_chat_indicator();
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_chat_indicator:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_chat_indicator(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_local_chat_control_get_audio_encoder_bitrate
{
    return __EXT_NATIVE__playfab_party_local_chat_control_get_audio_encoder_bitrate();
}
- (double)__EXT_NATIVE__playfab_party_create_new_network:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_create_new_network(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_connect_to_network:(char*)serialized_network_descriptor
{
    return __EXT_NATIVE__playfab_party_connect_to_network(serialized_network_descriptor);
}
- (double)__EXT_NATIVE__playfab_party_network_remove_local_user
{
    return __EXT_NATIVE__playfab_party_network_remove_local_user();
}
- (double)__EXT_NATIVE__playfab_party_network_create_invitation:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_network_create_invitation(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_network_revoke_invitation
{
    return __EXT_NATIVE__playfab_party_network_revoke_invitation();
}
- (double)__EXT_NATIVE__playfab_party_network_get_invitations:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_network_get_invitations(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_network_destroy_endpoint
{
    return __EXT_NATIVE__playfab_party_network_destroy_endpoint();
}
- (double)__EXT_NATIVE__playfab_party_network_leave_network
{
    return __EXT_NATIVE__playfab_party_network_leave_network();
}
- (double)__EXT_NATIVE__playfab_party_network_get_endpoints:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_network_get_endpoints(__ret_buffer, __ret_buffer_length);
}
- (char*)__EXT_NATIVE__playfab_party_network_get_network_descriptor
{
    return __EXT_NATIVE__playfab_party_network_get_network_descriptor();
}
- (double)__EXT_NATIVE__playfab_party_network_get_network_configuration:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_network_get_network_configuration(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_network_kick_device:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_network_kick_device(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_network_kick_user:(char*)entity_id
{
    return __EXT_NATIVE__playfab_party_network_kick_user(entity_id);
}
- (double)__EXT_NATIVE__playfab_party_network_disconnect_chat_control
{
    return __EXT_NATIVE__playfab_party_network_disconnect_chat_control();
}
- (double)__EXT_NATIVE__playfab_party_network_get_chat_controls:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_network_get_chat_controls(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_network_get_network_statistics:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_network_get_network_statistics(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_network_get_device_connection_type:(char*)chat_control_entity_id
{
    return __EXT_NATIVE__playfab_party_network_get_device_connection_type(chat_control_entity_id);
}
- (double)__EXT_NATIVE__playfab_party_network_authenticate_local_user:(char*)invitation_identifier
{
    return __EXT_NATIVE__playfab_party_network_authenticate_local_user(invitation_identifier);
}
- (double)__EXT_NATIVE__playfab_party_network_connect_chat_control
{
    return __EXT_NATIVE__playfab_party_network_connect_chat_control();
}
- (double)__EXT_NATIVE__playfab_party_network_create_endpoint
{
    return __EXT_NATIVE__playfab_party_network_create_endpoint();
}
- (double)__EXT_NATIVE__playfab_party_endpoint_send_message:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_endpoint_send_message(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_endpoint_send_message_ext:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_endpoint_send_message_ext(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_endpoint_flush_messages:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_endpoint_flush_messages(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_endpoint_get_endpoint_statistics:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_endpoint_get_endpoint_statistics(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_info_message:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__playfab_party_info_message(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_read_message:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_read_message(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_read_message_done
{
    return __EXT_NATIVE__playfab_party_read_message_done();
}
- (double)__EXT_NATIVE__playfab_party_read_messages_clear
{
    return __EXT_NATIVE__playfab_party_read_messages_clear();
}
- (double)__EXT_NATIVE__playfab_party_processing_state_changes
{
    return __EXT_NATIVE__playfab_party_processing_state_changes();
}
- (double)__EXT_NATIVE__playfab_party_set_callback_regions_changed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_regions_changed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_destroy_local_user_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_destroy_local_user_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_create_new_network:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_create_new_network(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_connect_to_network_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_connect_to_network_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_create_endpoint_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_create_endpoint_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_endpoint_created:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_endpoint_created(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_endpoint_destroyed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_endpoint_destroyed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_chat_text_received:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_chat_text_received(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_authenticate_local_user_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_authenticate_local_user_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_local_user_removed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_local_user_removed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_leave_network_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_leave_network_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_network_destroyed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_network_destroyed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_network_configuration_made_available:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_network_configuration_made_available(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_remote_device_created:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_remote_device_created(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_remote_device_joined_network:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_remote_device_joined_network(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_remote_device_destroyed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_remote_device_destroyed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_remote_device_left_network:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_remote_device_left_network(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_chat_control_joined_network:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_chat_control_joined_network(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_chat_control_left_network:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_chat_control_left_network(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_chat_control_destroyed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_chat_control_destroyed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_chat_control_created:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_chat_control_created(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_connect_chat_control_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_connect_chat_control_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_create_chat_control_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_create_chat_control_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_local_chat_audio_input_changed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_local_chat_audio_input_changed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_set_chat_audio_input_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_set_chat_audio_input_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_set_chat_audio_output_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_set_chat_audio_output_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_local_chat_audio_output_changed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_local_chat_audio_output_changed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_voice_chat_transcription_received:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_voice_chat_transcription_received(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_set_transcription_options_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_set_transcription_options_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_synthesize_text_to_speech_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_synthesize_text_to_speech_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_set_text_to_speech_profile_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_set_text_to_speech_profile_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_set_language_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_set_language_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_invitation_created:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_invitation_created(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_unknown_state_change:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_unknown_state_change(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__playfab_party_set_callback_endpoint_message_received:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__playfab_party_set_callback_endpoint_message_received(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__GMPlayFabParty_invocation_handler:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__GMPlayFabParty_invocation_handler(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__GMPlayFabParty_queue_buffer:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__GMPlayFabParty_queue_buffer(__arg_buffer, __arg_buffer_length);
}
@end

