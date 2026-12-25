{
  "$GMExtension": "",
  "%Name": "GMPlayFabParty",
  "androidactivityinject": null,
  "androidclassname": "GMPlayFabParty",
  "androidcodeinjection": "\r\n\r\n\u003CYYAndroidGradleDependencies\u003E\r\n\r\nimplementation(name: \u0027libparty-full-release\u0027, ext: \u0027aar\u0027)\r\n\r\n//implementation \u0027com.playfab:client-sdk:0.82.181218\u0027\r\nimplementation \u0027com.squareup.okhttp3:okhttp:4.9.1\u0027\r\n\r\nrepositories\r\n{\r\nflatDir {\r\ndirs \u0027libs-aar\u0027\r\n}\r\n}\r\n\r\n\u003C/YYAndroidGradleDependencies\u003E\r\n\r\n",
  "androidinject": null,
  "androidmanifestinject": null,
  "androidPermissions": [
    "android.permission.RECORD_AUDIO",
    "android.permission.BLUETOOTH_CONNECT"
  ],
  "androidProps": true,
  "androidsourcedir": "",
  "author": "",
  "classname": "GMPlayFabParty",
  "copyToTargets": 3026418981805228270,
  "description": "",
  "exportToGame": true,
  "extensionVersion": "0.0.1",
  "files": [
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": -1,
      "filename": "GMPlayFabParty.ext",
      "final": "playfab_party_extension_finish",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_last_error",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_get_error_message",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} error\n@returns {String}",
          "externalName": "__EXT_NATIVE__playfab_party_get_error_message",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_get_error_message",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_initialize",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} title_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_initialize",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_initialize",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_cleanup",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_cleanup",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_cleanup",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_is_initialized",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_is_initialized",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_is_initialized",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_extension_finish",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_extension_finish",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_extension_finish",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_get_regions",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_get_regions",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_get_regions",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_create_local_user",
          "argCount": 2,
          "args": [
            1,
            1
          ],
          "documentation": "@param {String} entity_id\n@param {String} entity_token\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_create_local_user",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_create_local_user",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_user_get_entity_id",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__playfab_party_local_user_get_entity_id",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_user_get_entity_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_user_update_entity_token",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} entity_token\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_user_update_entity_token",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_user_update_entity_token",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_create_local_chat_control",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} language_code\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_create_local_chat_control",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_create_local_chat_control",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_destroy_local_chat_control",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_destroy_local_chat_control",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_destroy_local_chat_control",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_entity_id",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_entity_id",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_entity_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_synthesize_text_to_speech",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_synthesize_text_to_speech",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_synthesize_text_to_speech",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_audio_input",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_audio_input",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_audio_input",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_audio_output",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_audio_output",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_audio_output",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_populate_available_text_to_speech_profiles",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_populate_available_text_to_speech_profiles",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_populate_available_text_to_speech_profiles",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_text_chat_options",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_text_chat_options",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_text_chat_options",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_voice_audio_options",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_voice_audio_options",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_voice_audio_options",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_set_language",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} language_code\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_language",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_set_language",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_set_audio_encoder_bitrate",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} bitrate\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_audio_encoder_bitrate",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_set_audio_encoder_bitrate",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_set_incoming_audio_muted",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {String} chat_control_entity_id\n@param {Real} muted\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_incoming_audio_muted",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_set_incoming_audio_muted",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_incoming_audio_muted",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_incoming_audio_muted",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_incoming_audio_muted",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_set_incoming_text_muted",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {String} chat_control_entity_id\n@param {Real} muted\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_incoming_text_muted",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_set_incoming_text_muted",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_incoming_text_muted",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_incoming_text_muted",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_incoming_text_muted",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_permissions",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_permissions",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_permissions",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_permissions",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_permissions",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_permissions",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_set_audio_input_muted",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} muted\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_audio_input_muted",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_set_audio_input_muted",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_audio_input_muted",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_input_muted",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_audio_input_muted",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_text_to_speech_profile",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_text_to_speech_profile",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_text_to_speech_profile",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_set_transcription_options",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_transcription_options",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_set_transcription_options",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_send_text",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_send_text",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_send_text",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_configure_audio_manipulation_voice_stream",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_configure_audio_manipulation_capture_stream",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_configure_audio_manipulation_render_stream",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_configure_audio_manipulation_render_stream",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_configure_audio_manipulation_render_stream",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_audio_manipulation_voice_stream",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_voice_stream",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_audio_manipulation_voice_stream",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_audio_manipulation_capture_stream",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_capture_stream",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_audio_manipulation_capture_stream",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_audio_manipulation_render_stream",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_manipulation_render_stream",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_audio_manipulation_render_stream",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_get_audio_input",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_input",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_get_audio_input",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_get_audio_output",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_output",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_get_audio_output",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_set_audio_render_volume",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {String} chat_control_entity_id\n@param {Real} volume\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_set_audio_render_volume",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_set_audio_render_volume",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_audio_render_volume",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_render_volume",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_audio_render_volume",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_available_text_to_speech_profiles_count",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_available_text_to_speech_profiles_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_local_chat_control_get_available_text_to_speech_profiles",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} index\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_available_text_to_speech_profiles",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_local_chat_control_get_available_text_to_speech_profiles",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_language",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_language",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_language",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_local_chat_indicator",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_local_chat_indicator",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_local_chat_indicator",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_chat_indicator",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_chat_indicator",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_chat_indicator",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_local_chat_control_get_audio_encoder_bitrate",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_local_chat_control_get_audio_encoder_bitrate",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_local_chat_control_get_audio_encoder_bitrate",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_create_new_network",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_create_new_network",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_create_new_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_connect_to_network",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} serialized_network_descriptor\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_connect_to_network",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_connect_to_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_remove_local_user",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_remove_local_user",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_remove_local_user",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_network_create_invitation",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_create_invitation",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_network_create_invitation",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_revoke_invitation",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_revoke_invitation",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_revoke_invitation",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_network_get_invitations",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_invitations",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_network_get_invitations",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_destroy_endpoint",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_destroy_endpoint",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_destroy_endpoint",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_leave_network",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_leave_network",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_leave_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_network_get_endpoints",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_endpoints",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_network_get_endpoints",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_get_network_descriptor",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_network_descriptor",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_get_network_descriptor",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_network_get_network_configuration",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_network_configuration",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_network_get_network_configuration",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_kick_device",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_kick_device",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_kick_device",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_kick_user",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_kick_user",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_kick_user",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_disconnect_chat_control",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_disconnect_chat_control",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_disconnect_chat_control",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_network_get_chat_controls",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_chat_controls",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_network_get_chat_controls",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_network_get_network_statistics",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_network_statistics",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_network_get_network_statistics",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_get_device_connection_type",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} chat_control_entity_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_get_device_connection_type",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_get_device_connection_type",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_authenticate_local_user",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} invitation_identifier\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_authenticate_local_user",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_authenticate_local_user",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_connect_chat_control",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_connect_chat_control",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_connect_chat_control",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_network_create_endpoint",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_network_create_endpoint",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_network_create_endpoint",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_endpoint_send_message",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_endpoint_send_message",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_endpoint_send_message",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_endpoint_send_message_ext",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_endpoint_send_message_ext",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_endpoint_send_message_ext",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_endpoint_flush_messages",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_endpoint_flush_messages",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_endpoint_flush_messages",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_endpoint_get_endpoint_statistics",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_endpoint_get_endpoint_statistics",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_endpoint_get_endpoint_statistics",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_info_message",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_info_message",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_info_message",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_read_message",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_read_message",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_read_message",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_read_message_done",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_read_message_done",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_read_message_done",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_read_messages_clear",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_read_messages_clear",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_read_messages_clear",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "playfab_party_processing_state_changes",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_processing_state_changes",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "playfab_party_processing_state_changes",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_regions_changed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_regions_changed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_regions_changed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_destroy_local_user_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_destroy_local_user_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_destroy_local_user_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_create_new_network",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_create_new_network",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_create_new_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_connect_to_network_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_connect_to_network_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_connect_to_network_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_create_endpoint_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_create_endpoint_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_create_endpoint_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_endpoint_created",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_endpoint_created",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_endpoint_created",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_endpoint_destroyed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_endpoint_destroyed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_endpoint_destroyed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_chat_text_received",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_chat_text_received",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_chat_text_received",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_authenticate_local_user_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_authenticate_local_user_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_authenticate_local_user_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_local_user_removed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_local_user_removed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_local_user_removed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_leave_network_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_leave_network_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_leave_network_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_network_destroyed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_network_destroyed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_network_destroyed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_network_configuration_made_available",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_network_configuration_made_available",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_network_configuration_made_available",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_remote_device_created",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_remote_device_created",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_remote_device_created",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_remote_device_joined_network",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_remote_device_joined_network",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_remote_device_joined_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_remote_device_destroyed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_remote_device_destroyed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_remote_device_destroyed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_remote_device_left_network",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_remote_device_left_network",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_remote_device_left_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_chat_control_joined_network",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_chat_control_joined_network",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_chat_control_joined_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_chat_control_left_network",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_chat_control_left_network",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_chat_control_left_network",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_chat_control_destroyed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_chat_control_destroyed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_chat_control_destroyed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_chat_control_created",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_chat_control_created",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_chat_control_created",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_connect_chat_control_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_connect_chat_control_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_connect_chat_control_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_create_chat_control_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_create_chat_control_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_create_chat_control_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_local_chat_audio_input_changed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_local_chat_audio_input_changed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_local_chat_audio_input_changed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_set_chat_audio_input_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_set_chat_audio_input_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_set_chat_audio_input_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_set_chat_audio_output_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_set_chat_audio_output_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_set_chat_audio_output_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_local_chat_audio_output_changed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_local_chat_audio_output_changed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_local_chat_audio_output_changed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_voice_chat_transcription_received",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_voice_chat_transcription_received",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_voice_chat_transcription_received",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_set_transcription_options_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_set_transcription_options_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_set_transcription_options_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_synthesize_text_to_speech_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_synthesize_text_to_speech_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_synthesize_text_to_speech_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_set_text_to_speech_profile_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_set_text_to_speech_profile_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_set_text_to_speech_profile_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_set_language_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_set_language_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_set_language_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_invitation_created",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_invitation_created",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_invitation_created",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_populate_available_text_to_speech_profiles_completed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_unknown_state_change",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_unknown_state_change",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_unknown_state_change",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__playfab_party_set_callback_endpoint_message_received",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__playfab_party_set_callback_endpoint_message_received",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__playfab_party_set_callback_endpoint_message_received",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMPlayFabParty_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMPlayFabParty_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMPlayFabParty_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMPlayFabParty_queue_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMPlayFabParty_queue_buffer",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMPlayFabParty_queue_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 4,
      "name": "",
      "origname": "",
      "ProxyFiles": [
        {
          "$GMProxyFile": "",
          "%Name": "GMPlayFabParty.dll",
          "name": "GMPlayFabParty.dll",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 6
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMPlayFabParty.dylib",
          "name": "libGMPlayFabParty.dylib",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 1
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMPlayFabParty.so",
          "name": "libGMPlayFabParty.so",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 7
        }
      ],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    },
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 64,
      "filename": "PartyWin.dll",
      "final": "",
      "functions": [],
      "init": "",
      "kind": 1,
      "name": "",
      "origname": "",
      "ProxyFiles": [],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    },
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 2,
      "filename": "PlayFabPartyMac",
      "final": "",
      "functions": [],
      "init": "",
      "kind": 1,
      "name": "",
      "origname": "",
      "ProxyFiles": [],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    },
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 128,
      "filename": "libParty.so",
      "final": "",
      "functions": [],
      "init": "",
      "kind": 1,
      "name": "",
      "origname": "",
      "ProxyFiles": [],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    }
  ],
  "gradleinject": null,
  "hasConvertedCodeInjection": true,
  "helpfile": "",
  "HTML5CodeInjection": "",
  "html5Props": false,
  "IncludedResources": [],
  "installdir": "",
  "iosCocoaPodDependencies": "",
  "iosCocoaPods": "",
  "ioscodeinjection": "\u003CYYIosPlist\u003E\r\n\u003Ckey\u003ENSMicrophoneUsageDescription\u003C/key\u003E\r\n\t\u003Cstring\u003EMultiplayer Microphone Comunication\u003C/string\u003E\r\n\r\n\u003Ckey\u003ENSAppTransportSecurity\u003C/key\u003E\r\n\u003Cdict\u003E\r\n  \u003Ckey\u003ENSAllowsArbitraryLoads\u003C/key\u003E\r\n      \u003Ctrue/\u003E\r\n\u003C/dict\u003E\r\n\r\n\r\n\u003C/YYIosPlist\u003E\r\n\r\n",
  "iosdelegatename": "",
  "iosplistinject": null,
  "iosProps": true,
  "iosSystemFrameworkEntries": [],
  "iosThirdPartyFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "GMPlayFabParty.xcframework",
      "embed": 0,
      "name": "GMPlayFabParty.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "PlayFabParty.xcframework",
      "embed": 1,
      "name": "PlayFabParty.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "license": "",
  "maccompilerflags": "",
  "maclinkerflags": "-ObjC",
  "macsourcedir": "",
  "name": "GMPlayFabParty",
  "options": [],
  "optionsFile": "options.json",
  "packageId": "",
  "parent": {
    "name": "Core System (Don\u0027t Edit)",
    "path": "folders/PlayFab Party/Core System (Don\u0027t Edit).yy"
  },
  "productId": "",
  "resourceType": "GMExtension",
  "resourceVersion": "2.0",
  "sourcedir": "",
  "supportedTargets": -1,
  "tvosclassname": null,
  "tvosCocoaPodDependencies": "",
  "tvosCocoaPods": "",
  "tvoscodeinjection": "",
  "tvosdelegatename": null,
  "tvosmaccompilerflags": "",
  "tvosmaclinkerflags": "",
  "tvosplistinject": null,
  "tvosProps": false,
  "tvosSystemFrameworkEntries": [],
  "tvosThirdPartyFrameworkEntries": []
}