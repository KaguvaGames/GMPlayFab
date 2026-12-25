
//{"status":"OK","code":200.0,"data":{"Lobby":{"ConnectionString":"cv2:cd430ba4-e59f-4041-a30a-0269fc41703f.r-20230509|154467|kv1:AvFhW0jknPgtbWi7KkR9tstqT8ZEsdEGZIjdyBPOnT0=","MaxPlayers":32.0,"Owner":{"TypeString":"title_player_account","Id":"5FB633EC3F419CBB","Type":"title_player_account"},"ChangeNumber":5.0,"UseConnections":true,"OwnerMigrationPolicy":"None","Members":[{"PubSubConnectionHandle":"1.Y2VudHJhbC11c35wdWJzdWItc2lnbmFsci1wcm9kLXdlc3R1czMtMDAyfk9JU3Q2eGNFR1dGSWhrSXFsQUhmWFE2eXQyZVE2MDI=","MemberEntity":{"TypeString":"title_player_account","Id":"5FB633EC3F419CBB","Type":"title_player_account"},"MemberData":{"name":"Kaguva"}}],"AccessPolicy":"Public","MembershipLock":"Unlocked","LobbyId":"cd430ba4-e59f-4041-a30a-0269fc41703f.r-20230509"}}}

draw_set_valign(fa_left)
draw_set_halign(fa_left)
draw_set_font(fnt_gm_8)
if(struct_exists(lobby_struct,"data"))
	draw_text(50,50,json_stringify(lobby_struct.data,true))
	//draw_text(50,50,json_stringify(lobby_struct.data.Lobby.Members,true))

