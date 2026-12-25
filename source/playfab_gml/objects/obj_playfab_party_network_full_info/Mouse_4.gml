
show_debug_message("----------Network Info----------")
show_debug_message("Descriptor: " + playfab_party_network_get_network_descriptor())
show_debug_message("Invitations: " + json_stringify(playfab_party_network_get_invitations(),true))
show_debug_message("Configuration: " + json_stringify(playfab_party_network_get_network_configuration(),true))
show_debug_message("Statistics: " + json_stringify(playfab_party_network_get_network_statistics(),true))
show_debug_message("--------------------------------")

