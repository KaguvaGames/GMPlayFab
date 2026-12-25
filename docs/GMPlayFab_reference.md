# GMPlayFab function reference

Generated from PlayFab API_Specs 21dd4a1 2026-12-08: 845 calls. Every function is
`playfab_<api>_<call>([request], [callback])`; see `docs/GMPlayFab.md` for the result struct and errors.


## Client

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_client_accept_trade` | SessionTicket | OfferingPlayerId, TradeId | Accepts an open trade (one that has not yet been accepted or cancelled), if the locally signed-in player is in the allowed player list for the trade, or it is open to all players. If the call is successful, the offere... |
| `playfab_client_add_friend` | SessionTicket | - | Adds the PlayFab user, based upon a match against a supplied unique identifier, to the friend list of the local user. At least one of FriendPlayFabId,FriendUsername,FriendEmail, or FriendTitleDisplayName should be ini... |
| `playfab_client_add_generic_id` | SessionTicket | GenericId | Adds the specified generic service identifier to the player's PlayFab account. This is designed to allow for a PlayFab ID lookup of any arbitrary service identifier a title wants to add. This identifier should never b... |
| `playfab_client_add_or_update_contact_email` | SessionTicket | EmailAddress | Adds or updates a contact email to the player's profile. |
| `playfab_client_add_shared_group_members` | SessionTicket | PlayFabIds, SharedGroupId | Adds users to the set of those able to update both the shared data, as well as the set of users in the group. Only users in the group can add new members. Shared Groups are designed for sharing data between a very sma... |
| `playfab_client_add_user_virtual_currency` | SessionTicket | Amount, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Increments the user's balance of the specified virtual currency by the stated amount |
| `playfab_client_add_username_password` | SessionTicket | Email, Password, Username | Adds playfab username/password auth to an existing account created via an anonymous auth method, e.g. automatic device ID login. |
| `playfab_client_android_device_push_notification_registration` | SessionTicket | DeviceToken | Registers the Android device to receive push notifications |
| `playfab_client_attribute_install` | SessionTicket | - | Attributes an install for advertisment. |
| `playfab_client_cancel_trade` | SessionTicket | TradeId | Cancels an open trade (one that has not yet been accepted or cancelled). Note that only the player who created the trade can cancel it via this API call, to prevent griefing of the trade system (cancelling trades in o... |
| `playfab_client_confirm_purchase` | SessionTicket | OrderId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Confirms with the payment provider that the purchase was approved (if applicable) and ... |
| `playfab_client_consume_item` | SessionTicket | ConsumeCount, ItemInstanceId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Consume uses of a consumable item. When all uses are consumed, it will be removed from... |
| `playfab_client_consume_microsoft_store_entitlements` | SessionTicket | MarketplaceSpecificData | Grants the player's current entitlements from Microsoft Store's Collection API |
| `playfab_client_consume_ps5_entitlements` | SessionTicket | MarketplaceSpecificData | Checks for any new consumable entitlements. If any are found, they are consumed (if they're consumables) and added as PlayFab items |
| `playfab_client_consume_psn_entitlements` | SessionTicket | ServiceLabel | Checks for any new consumable entitlements. If any are found, they are consumed and added as PlayFab items |
| `playfab_client_consume_xbox_entitlements` | SessionTicket | XboxToken | Grants the player's current entitlements from Xbox Live, consuming all availble items in Xbox and granting them to the player's PlayFab inventory. This call is idempotent and will not grant previously granted items to... |
| `playfab_client_create_shared_group` | SessionTicket | - | Requests the creation of a shared group object, containing key/value pairs which may be updated by all members of the group. Upon creation, the current user will be the only member of the group. Shared Groups are desi... |
| `playfab_client_delete_player_custom_properties` | SessionTicket | PropertyNames | Deletes title-specific custom properties for a player |
| `playfab_client_execute_cloud_script` | SessionTicket | FunctionName | Executes a CloudScript function, with the 'currentPlayerId' set to the PlayFab ID of the authenticated player. The PlayFab ID is the entity ID of the player's master_player_account entity. |
| `playfab_client_get_account_info` | SessionTicket | - | Retrieves the user's PlayFab account details |
| `playfab_client_get_ad_placements` | SessionTicket | AppId | Returns a list of ad placements and a reward for each |
| `playfab_client_get_all_users_characters` | SessionTicket | - | Lists all of the characters that belong to a specific user. CharacterIds are not globally unique; characterId must be evaluated with the parent PlayFabId to guarantee uniqueness. |
| `playfab_client_get_catalog_items` | SessionTicket | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified version of the title's catalog of virtual goods, including all... |
| `playfab_client_get_character_data` | SessionTicket | CharacterId | Retrieves the title-specific custom data for the character which is readable and writable by the client |
| `playfab_client_get_character_inventory` | SessionTicket | CharacterId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified character's current inventory of virtual goods |
| `playfab_client_get_character_leaderboard` | SessionTicket | StartPosition, StatisticName | Retrieves a list of ranked characters for the given statistic, starting from the indicated point in the leaderboard |
| `playfab_client_get_character_read_only_data` | SessionTicket | CharacterId | Retrieves the title-specific custom data for the character which can only be read by the client |
| `playfab_client_get_character_statistics` | SessionTicket | CharacterId | Retrieves the details of all title-specific statistics for the user |
| `playfab_client_get_cloud_script_url` | SessionTicket | - | Retrieves the title-specific URL for Cloud Script servers. This must be queried once, prior to making any calls to RunCloudScript. **Deprecated.** |
| `playfab_client_get_content_download_url` | SessionTicket | Key | This API retrieves a pre-signed URL for accessing a content file for the title. A subsequent HTTP GET to the returned URL will attempt to download the content. A HEAD query to the returned URL will attempt to retrieve... |
| `playfab_client_get_current_games` | SessionTicket | - | Get details about all current running game servers matching the given parameters. **Deprecated.** |
| `playfab_client_get_friend_leaderboard` | SessionTicket | StartPosition, StatisticName | Retrieves a list of ranked friends of the current player for the given statistic, starting from the indicated point in the leaderboard |
| `playfab_client_get_friend_leaderboard_around_current_user` | SessionTicket | StatisticName | Retrieves a list of ranked friends of the current player for the given statistic, centered on the currently signed-in user **Deprecated.** |
| `playfab_client_get_friend_leaderboard_around_player` | SessionTicket | StatisticName | Retrieves a list of ranked friends of the current player for the given statistic, centered on the requested PlayFab user. If PlayFabId is empty or null will return currently logged in user. |
| `playfab_client_get_friends_list` | SessionTicket | - | Retrieves the current friend list for the local user, constrained to users who have PlayFab accounts. Friends from linked accounts (Facebook, Steam) are also included. You may optionally exclude some linked services' ... |
| `playfab_client_get_game_server_regions` | SessionTicket | BuildVersion | Get details about the regions hosting game servers matching the given parameters. **Deprecated.** |
| `playfab_client_get_leaderboard` | SessionTicket | StartPosition, StatisticName | Retrieves a list of ranked users for the given statistic, starting from the indicated point in the leaderboard |
| `playfab_client_get_leaderboard_around_character` | SessionTicket | CharacterId, StatisticName | Retrieves a list of ranked characters for the given statistic, centered on the requested Character ID |
| `playfab_client_get_leaderboard_around_current_user` | SessionTicket | StatisticName | Retrieves a list of ranked users for the given statistic, centered on the currently signed-in user **Deprecated.** |
| `playfab_client_get_leaderboard_around_player` | SessionTicket | StatisticName | Retrieves a list of ranked users for the given statistic, centered on the requested player. If PlayFabId is empty or null will return currently logged in user. |
| `playfab_client_get_leaderboard_for_user_characters` | SessionTicket | StatisticName | Retrieves a list of all of the user's characters for the given statistic. |
| `playfab_client_get_payment_token` | SessionTicket | TokenProvider | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ For payments flows where the provider requires playfab (the fulfiller) to initiate the... |
| `playfab_client_get_photon_authentication_token` | SessionTicket | PhotonApplicationId | Gets a Photon custom authentication token that can be used to securely join the player into a Photon room. See https://docs.microsoft.com/gaming/playfab/features/multiplayer/photon/quickstart for more details. |
| `playfab_client_get_player_combined_info` | SessionTicket | InfoRequestParameters | Retrieves all of the user's different kinds of info. |
| `playfab_client_get_player_custom_property` | SessionTicket | PropertyName | Retrieves a title-specific custom property value for a player. |
| `playfab_client_get_player_profile` | SessionTicket | - | Retrieves the player's profile |
| `playfab_client_get_player_segments` | SessionTicket | - | List all segments that a player currently belongs to at this moment in time. |
| `playfab_client_get_player_statistic_versions` | SessionTicket | - | Retrieves the information on the available versions of the specified statistic. |
| `playfab_client_get_player_statistics` | SessionTicket | - | Retrieves the indicated statistics (current version and values for all statistics, if none are specified), for the local player. |
| `playfab_client_get_player_tags` | SessionTicket | PlayFabId | Get all tags with a given Namespace (optional) from a player profile. |
| `playfab_client_get_player_trades` | SessionTicket | - | Gets all trades the player has either opened or accepted, optionally filtered by trade status. |
| `playfab_client_get_playfab_ids_from_battle_net_account_ids` | SessionTicket | BattleNetAccountIds | Retrieves the unique PlayFab identifiers for the given set of Battle.net account identifiers. |
| `playfab_client_get_playfab_ids_from_facebook_ids` | SessionTicket | FacebookIDs | Retrieves the unique PlayFab identifiers for the given set of Facebook identifiers. |
| `playfab_client_get_playfab_ids_from_facebook_instant_games_ids` | SessionTicket | FacebookInstantGamesIds | Retrieves the unique PlayFab identifiers for the given set of Facebook Instant Game identifiers. |
| `playfab_client_get_playfab_ids_from_game_center_ids` | SessionTicket | GameCenterIDs | Retrieves the unique PlayFab identifiers for the given set of Game Center identifiers (referenced in the Game Center Programming Guide as the Player Identifier). |
| `playfab_client_get_playfab_ids_from_generic_ids` | SessionTicket | GenericIDs | Retrieves the unique PlayFab identifiers for the given set of generic service identifiers. A generic identifier is the service name plus the service-specific ID for the player, as specified by the title when the gener... |
| `playfab_client_get_playfab_ids_from_google_ids` | SessionTicket | GoogleIDs | Retrieves the unique PlayFab identifiers for the given set of Google identifiers. The Google identifiers are the IDs for the user accounts, available as "id" in the Google+ People API calls. |
| `playfab_client_get_playfab_ids_from_google_play_games_player_ids` | SessionTicket | GooglePlayGamesPlayerIDs | Retrieves the unique PlayFab identifiers for the given set of Google Play Games identifiers. The Google Play Games identifiers are the IDs for the user accounts, available as "playerId" in the Google Play Games Servic... |
| `playfab_client_get_playfab_ids_from_kongregate_ids` | SessionTicket | KongregateIDs | Retrieves the unique PlayFab identifiers for the given set of Kongregate identifiers. The Kongregate identifiers are the IDs for the user accounts, available as "user_id" from the Kongregate API methods(ex: http://dev... |
| `playfab_client_get_playfab_ids_from_nintendo_service_account_ids` | SessionTicket | NintendoAccountIds | Retrieves the unique PlayFab identifiers for the given set of Nintendo Service Account identifiers. |
| `playfab_client_get_playfab_ids_from_nintendo_switch_device_ids` | SessionTicket | NintendoSwitchDeviceIds | Retrieves the unique PlayFab identifiers for the given set of Nintendo Switch Device identifiers. |
| `playfab_client_get_playfab_ids_from_openid_subject_identifiers` | SessionTicket | OpenIdSubjectIdentifiers | Retrieves the unique PlayFab identifiers for the given set of OpenId subject identifiers. A OpenId identifier is the service name plus the service-specific ID for the player, as specified by the title when the OpenId ... |
| `playfab_client_get_playfab_ids_from_psn_account_ids` | SessionTicket | PSNAccountIDs | Retrieves the unique PlayFab identifiers for the given set of PlayStation :tm: Network identifiers. |
| `playfab_client_get_playfab_ids_from_psn_online_ids` | SessionTicket | PSNOnlineIDs | Retrieves the unique PlayFab identifiers for the given set of PlayStation :tm: Network identifiers. |
| `playfab_client_get_playfab_ids_from_steam_ids` | SessionTicket | - | Retrieves the unique PlayFab identifiers for the given set of Steam identifiers. The Steam identifiers are the profile IDs for the user accounts, available as SteamId in the Steamworks Community API calls. |
| `playfab_client_get_playfab_ids_from_steam_names` | SessionTicket | SteamNames | Retrieves the unique PlayFab identifiers for the given set of Steam identifiers. The Steam identifiers are persona names. |
| `playfab_client_get_playfab_ids_from_twitch_ids` | SessionTicket | TwitchIds | Retrieves the unique PlayFab identifiers for the given set of Twitch identifiers. The Twitch identifiers are the IDs for the user accounts, available as "_id" from the Twitch API methods (ex: https://github.com/justin... |
| `playfab_client_get_playfab_ids_from_xbox_live_ids` | SessionTicket | XboxLiveAccountIDs | Retrieves the unique PlayFab identifiers for the given set of XboxLive identifiers. |
| `playfab_client_get_publisher_data` | SessionTicket | Keys | Retrieves the key-value store of custom publisher settings |
| `playfab_client_get_purchase` | SessionTicket | OrderId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves a purchase along with its current PlayFab status. Returns inventory items fr... |
| `playfab_client_get_shared_group_data` | SessionTicket | SharedGroupId | Retrieves data stored in a shared group object, as well as the list of members in the group. Non-members of the group may use this to retrieve group data, including membership, but they will not receive data for keys ... |
| `playfab_client_get_store_items` | SessionTicket | StoreId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the set of items defined for the specified store, including all prices defined |
| `playfab_client_get_time` | SessionTicket | - | Retrieves the current server time |
| `playfab_client_get_title_data` | SessionTicket | - | Retrieves the key-value store of custom title settings |
| `playfab_client_get_title_news` | SessionTicket | - | Retrieves the title news feed, as configured in the developer portal |
| `playfab_client_get_title_public_key` | None | TitleSharedSecret | Returns the title's base 64 encoded RSA CSP blob. |
| `playfab_client_get_trade_status` | SessionTicket | OfferingPlayerId, TradeId | Gets the current status of an existing trade. |
| `playfab_client_get_user_combined_info` | SessionTicket | - | NOTE: This call will be deprecated soon. For fetching the data for a given user use GetPlayerCombinedInfo. For looking up users from the client api, we are in the process of adding a new api call. Once that call is re... **Deprecated.** |
| `playfab_client_get_user_data` | SessionTicket | - | Retrieves the title-specific custom data for the user which is readable and writable by the client |
| `playfab_client_get_user_inventory` | SessionTicket | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the user's current inventory of virtual goods |
| `playfab_client_get_user_publisher_data` | SessionTicket | - | Retrieves the publisher-specific custom data for the user which is readable and writable by the client |
| `playfab_client_get_user_publisher_read_only_data` | SessionTicket | - | Retrieves the publisher-specific custom data for the user which can only be read by the client |
| `playfab_client_get_user_read_only_data` | SessionTicket | - | Retrieves the title-specific custom data for the user which can only be read by the client |
| `playfab_client_get_user_statistics` | SessionTicket | - | Retrieves the details of all title-specific statistics for the user **Deprecated.** |
| `playfab_client_grant_character_to_user` | SessionTicket | CharacterName, ItemId | Grants the specified character type to the user. CharacterIds are not globally unique; characterId must be evaluated with the parent PlayFabId to guarantee uniqueness. |
| `playfab_client_link_android_device_id` | SessionTicket | AndroidDeviceId | Links the Android device identifier to the user's PlayFab account |
| `playfab_client_link_apple` | SessionTicket | IdentityToken | Links the Apple account associated with the token to the user's PlayFab account. |
| `playfab_client_link_battle_net_account` | SessionTicket | IdentityToken | Links the Battle.net account associated with the token to the user's PlayFab account. |
| `playfab_client_link_custom_id` | SessionTicket | CustomId | Links the custom identifier, generated by the title, to the user's PlayFab account |
| `playfab_client_link_facebook_account` | SessionTicket | - | Links the Facebook account associated with the provided Facebook access token to the user's PlayFab account |
| `playfab_client_link_facebook_instant_games_id` | SessionTicket | FacebookInstantGamesSignature | Links the Facebook Instant Games Id to the user's PlayFab account |
| `playfab_client_link_game_center_account` | SessionTicket | GameCenterId | Links the Game Center account associated with the provided Game Center ID to the user's PlayFab account. Logging in with a Game Center ID is insecure if you do not include the optional PublicKeyUrl, Salt, Signature, a... |
| `playfab_client_link_google_account` | SessionTicket | - | Links the currently signed-in user account to their Google account, using their Google account credentials |
| `playfab_client_link_google_play_games_services_account` | SessionTicket | ServerAuthCode | Links the currently signed-in user account to their Google Play Games account, using their Google Play Games account credentials |
| `playfab_client_link_ios_device_id` | SessionTicket | DeviceId | Links the vendor-specific iOS device identifier to the user's PlayFab account |
| `playfab_client_link_kongregate` | SessionTicket | AuthTicket, KongregateId | Links the Kongregate identifier to the user's PlayFab account |
| `playfab_client_link_nintendo_service_account` | SessionTicket | IdentityToken | Links the Nintendo account associated with the token to the user's PlayFab account. |
| `playfab_client_link_nintendo_switch_device_id` | SessionTicket | NintendoSwitchDeviceId | Links the NintendoSwitchDeviceId to the user's PlayFab account |
| `playfab_client_link_openid_connect` | SessionTicket | ConnectionId, IdToken | Links an OpenID Connect account to a user's PlayFab account, based on an existing relationship between a title and an Open ID Connect provider and the OpenId Connect JWT from that provider. |
| `playfab_client_link_psn_account` | SessionTicket | AuthCode, RedirectUri | Links the PlayStation :tm: Network account associated with the provided access code to the user's PlayFab account |
| `playfab_client_link_steam_account` | SessionTicket | SteamTicket | Links the Steam account associated with the provided Steam authentication ticket to the user's PlayFab account |
| `playfab_client_link_twitch` | SessionTicket | AccessToken | Links the Twitch account associated with the token to the user's PlayFab account. |
| `playfab_client_link_xbox_account` | SessionTicket | XboxToken | Links the Xbox Live account associated with the provided access code to the user's PlayFab account |
| `playfab_client_list_player_custom_properties` | SessionTicket | - | Retrieves title-specific custom property values for a player. |
| `playfab_client_log_event` | SessionTicket | ProfileSetEvent | Logs a custom analytics event **Deprecated.** |
| `playfab_client_login_with_android_device_id` | None | - | Signs the user in using the Android device identifier, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_apple` | None | IdentityToken | Signs in the user with a Sign in with Apple identity token. |
| `playfab_client_login_with_battle_net` | None | IdentityToken | Sign in the user with a Battle.net identity token |
| `playfab_client_login_with_custom_id` | None | - | Signs the user in using a custom unique identifier generated by the title, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_email_address` | None | Email, Password | Signs the user into the PlayFab account, returning a session identifier that can subsequently be used for API calls which require an authenticated user. Unlike most other login API calls, LoginWithEmailAddress does no... |
| `playfab_client_login_with_facebook` | None | - | Signs the user in using a Facebook access token, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_facebook_instant_games_id` | None | FacebookInstantGamesSignature | Signs the user in using a Facebook Instant Games ID, returning a session identifier that can subsequently be used for API calls which require an authenticated user. Requires Facebook Instant Games to be configured. |
| `playfab_client_login_with_game_center` | None | - | Signs the user in using an iOS Game Center player identifier, returning a session identifier that can subsequently be used for API calls which require an authenticated user. Logging in with a Game Center ID is insecur... |
| `playfab_client_login_with_google_account` | None | - | Signs the user in using their Google account credentials |
| `playfab_client_login_with_google_play_games_services` | None | - | Signs the user in using their Google Play Games account credentials |
| `playfab_client_login_with_ios_device_id` | None | - | Signs the user in using the vendor-specific iOS device identifier, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_kongregate` | None | - | Signs the user in using a Kongregate player account. |
| `playfab_client_login_with_nintendo_service_account` | None | IdentityToken | Signs in the user with a Nintendo service account token. |
| `playfab_client_login_with_nintendo_switch_device_id` | None | - | Signs the user in using a Nintendo Switch Device ID, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_openid_connect` | None | ConnectionId, IdToken | Logs in a user with an Open ID Connect JWT created by an existing relationship between a title and an Open ID Connect provider. |
| `playfab_client_login_with_playfab` | None | Password, Username | Signs the user into the PlayFab account, returning a session identifier that can subsequently be used for API calls which require an authenticated user. Unlike most other login API calls, LoginWithPlayFab does not per... |
| `playfab_client_login_with_psn` | None | - | Signs the user in using a PlayStation :tm: Network authentication code, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_steam` | None | - | Signs the user in using a Steam authentication ticket, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_login_with_twitch` | None | - | Signs the user in using a Twitch access token. |
| `playfab_client_login_with_xbox` | None | - | Signs the user in using a Xbox Live Token, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_client_matchmake` | SessionTicket | - | Attempts to locate a game session matching the given parameters. If the goal is to match the player into a specific active session, only the LobbyId is required. Otherwise, the BuildVersion, GameMode, and Region are a... **Deprecated.** |
| `playfab_client_open_trade` | SessionTicket | - | Opens a new outstanding trade. Note that a given item instance may only be in one open trade at a time. |
| `playfab_client_pay_for_purchase` | SessionTicket | Currency, OrderId, ProviderName | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Selects a payment option for purchase order created via StartPurchase |
| `playfab_client_purchase_item` | SessionTicket | ItemId, Price, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Buys a single item with virtual currency. You must specify both the virtual currency t... |
| `playfab_client_redeem_coupon` | SessionTicket | CouponCode | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds the virtual goods associated with the coupon to the user's inventory. Coupons can... |
| `playfab_client_refresh_psn_auth_token` | SessionTicket | AuthCode, RedirectUri | Uses the supplied OAuth code to refresh the internally cached player PlayStation :tm: Network auth token |
| `playfab_client_register_for_ios_push_notification` | SessionTicket | DeviceToken | Registers the iOS device to receive push notifications |
| `playfab_client_register_playfab_user` | None | - | Registers a new Playfab user account, returning a session identifier that can subsequently be used for API calls which require an authenticated user. You must supply a username and an email address. |
| `playfab_client_remove_contact_email` | SessionTicket | - | Removes a contact email from the player's profile. |
| `playfab_client_remove_friend` | SessionTicket | FriendPlayFabId | Removes a specified user from the friend list of the local user |
| `playfab_client_remove_generic_id` | SessionTicket | GenericId | Removes the specified generic service identifier from the player's PlayFab account. |
| `playfab_client_remove_shared_group_members` | SessionTicket | PlayFabIds, SharedGroupId | Removes users from the set of those able to update the shared data and the set of users in the group. Only users in the group can remove members. If as a result of the call, zero users remain with access, the group an... |
| `playfab_client_report_ad_activity` | SessionTicket | Activity, PlacementId, RewardId | Report player's ad activity |
| `playfab_client_report_device_info` | SessionTicket | - | Write a PlayStream event to describe the provided player device information. This API method is not designed to be called directly by developers. Each PlayFab client SDK will eventually report this information automat... |
| `playfab_client_report_player` | SessionTicket | ReporteeId | Submit a report for another player (due to bad bahavior, etc.), so that customer service representatives for the title can take action concerning potentially toxic players. |
| `playfab_client_restore_ios_purchases` | SessionTicket | ReceiptData | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Restores all in-app purchases based on the given restore receipt |
| `playfab_client_reward_ad_activity` | SessionTicket | PlacementId, RewardId | Reward player's ad activity |
| `playfab_client_run_cloud_script` | SessionTicket | ActionId | Triggers a particular server action, passing the provided inputs to the hosted Cloud Script. An action in this context is a handler in the JavaScript. NOTE: Before calling this API, you must call GetCloudScriptUrl to ... **Deprecated.** |
| `playfab_client_send_account_recovery_email` | None | Email | Forces an email to be sent to the registered email address for the user's account, with a link allowing the user to change the password.If an account recovery email template ID is provided, an email using the custom e... |
| `playfab_client_set_friend_tags` | SessionTicket | FriendPlayFabId, Tags | Updates the tag list for a specified user in the friend list of the local user |
| `playfab_client_set_player_secret` | SessionTicket | - | Sets the player's secret if it is not already set. Player secrets are used to sign API requests. To reset a player's secret use the Admin or Server API method SetPlayerSecret. |
| `playfab_client_start_game` | SessionTicket | BuildVersion, GameMode, Region | Start a new game server with a given configuration, add the current player and return the connection information. **Deprecated.** |
| `playfab_client_start_purchase` | SessionTicket | Items | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Creates an order for a list of items from the title catalog |
| `playfab_client_subtract_user_virtual_currency` | SessionTicket | Amount, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Decrements the user's balance of the specified virtual currency by the stated amount. ... |
| `playfab_client_unlink_android_device_id` | SessionTicket | - | Unlinks the related Android device identifier from the user's PlayFab account |
| `playfab_client_unlink_apple` | SessionTicket | - | Unlinks the related Apple account from the user's PlayFab account. |
| `playfab_client_unlink_battle_net_account` | SessionTicket | - | Unlinks the related Battle.net account from the user's PlayFab account. |
| `playfab_client_unlink_custom_id` | SessionTicket | - | Unlinks the related custom identifier from the user's PlayFab account |
| `playfab_client_unlink_facebook_account` | SessionTicket | - | Unlinks the related Facebook account from the user's PlayFab account |
| `playfab_client_unlink_facebook_instant_games_id` | SessionTicket | - | Unlinks the related Facebook Instant Game Ids from the user's PlayFab account |
| `playfab_client_unlink_game_center_account` | SessionTicket | - | Unlinks the related Game Center account from the user's PlayFab account |
| `playfab_client_unlink_google_account` | SessionTicket | - | Unlinks the related Google account from the user's PlayFab account (https://developers.google.com/android/reference/com/google/android/gms/auth/GoogleAuthUtil#public-methods). |
| `playfab_client_unlink_google_play_games_services_account` | SessionTicket | - | Unlinks the related Google Play Games account from the user's PlayFab account. |
| `playfab_client_unlink_ios_device_id` | SessionTicket | - | Unlinks the related iOS device identifier from the user's PlayFab account |
| `playfab_client_unlink_kongregate` | SessionTicket | - | Unlinks the related Kongregate identifier from the user's PlayFab account |
| `playfab_client_unlink_nintendo_service_account` | SessionTicket | - | Unlinks the related Nintendo account from the user's PlayFab account. |
| `playfab_client_unlink_nintendo_switch_device_id` | SessionTicket | - | Unlinks the related NintendoSwitchDeviceId from the user's PlayFab account |
| `playfab_client_unlink_openid_connect` | SessionTicket | ConnectionId | Unlinks an OpenID Connect account from a user's PlayFab account, based on the connection ID of an existing relationship between a title and an Open ID Connect provider. |
| `playfab_client_unlink_psn_account` | SessionTicket | - | Unlinks the related PlayStation :tm: Network account from the user's PlayFab account |
| `playfab_client_unlink_steam_account` | SessionTicket | - | Unlinks the related Steam account from the user's PlayFab account |
| `playfab_client_unlink_twitch` | SessionTicket | - | Unlinks the related Twitch account from the user's PlayFab account. |
| `playfab_client_unlink_xbox_account` | SessionTicket | - | Unlinks the related Xbox Live account from the user's PlayFab account |
| `playfab_client_unlock_container_instance` | SessionTicket | ContainerItemInstanceId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Opens the specified container, with the specified key (when required), and returns the... |
| `playfab_client_unlock_container_item` | SessionTicket | ContainerItemId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Searches target inventory for an ItemInstance matching the given CatalogItemId, if nec... |
| `playfab_client_update_avatar_url` | SessionTicket | ImageUrl | Update the avatar URL of the player |
| `playfab_client_update_character_data` | SessionTicket | CharacterId | Creates and updates the title-specific custom data for the user's character which is readable and writable by the client |
| `playfab_client_update_character_statistics` | SessionTicket | CharacterId | Updates the values of the specified title-specific statistics for the specific character. By default, clients are not permitted to update statistics. Developers may override this setting in the Game Manager > Settings... |
| `playfab_client_update_player_custom_properties` | SessionTicket | Properties | Updates the title-specific custom property values for a player |
| `playfab_client_update_player_statistics` | SessionTicket | Statistics | Updates the values of the specified title-specific statistics for the user. By default, clients are not permitted to update statistics. Developers may override this setting in the Game Manager > Settings > API Features. |
| `playfab_client_update_shared_group_data` | SessionTicket | SharedGroupId | Adds, updates, and removes data keys for a shared group object. If the permission is set to Public, all fields updated or added in this call will be readable by users not in the group. By default, data permissions are... |
| `playfab_client_update_user_data` | SessionTicket | - | Creates and updates the title-specific custom data for the user which is readable and writable by the client |
| `playfab_client_update_user_publisher_data` | SessionTicket | - | Creates and updates the publisher-specific custom data for the user which is readable and writable by the client |
| `playfab_client_update_user_statistics` | SessionTicket | - | Updates the values of the specified title-specific statistics for the user. By default, clients are not permitted to update statistics. Developers may override this setting in the Game Manager > Settings > API Features. **Deprecated.** |
| `playfab_client_update_user_title_display_name` | SessionTicket | DisplayName | Updates the title specific display name for the user |
| `playfab_client_validate_amazon_iap_receipt` | SessionTicket | PurchasePrice, ReceiptId, UserId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Validates with Amazon that the receipt for an Amazon App Store in-app purchase is vali... |
| `playfab_client_validate_google_play_purchase` | SessionTicket | ReceiptJson, Signature | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Validates a Google Play purchase and gives the corresponding item to the player. |
| `playfab_client_validate_ios_receipt` | SessionTicket | PurchasePrice | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Validates with the Apple store that the receipt for an iOS in-app purchase is valid an... |
| `playfab_client_validate_windows_store_receipt` | SessionTicket | CurrencyCode, PurchasePrice, Receipt | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Validates with Windows that the receipt for an Windows App Store in-app purchase is va... |
| `playfab_client_write_character_event` | SessionTicket | CharacterId, EventName | Writes a character-based event into PlayStream. |
| `playfab_client_write_player_event` | SessionTicket | EventName | Writes a player-based event into PlayStream. |
| `playfab_client_write_title_event` | SessionTicket | EventName | Writes a title-based event into PlayStream. |

## Server

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_server_add_character_virtual_currency` | SecretKey | Amount, CharacterId, PlayFabId, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Increments the character's balance of the specified virtual currency by the stated amount |
| `playfab_server_add_friend` | SecretKey | PlayFabId | Adds the Friend user to the friendlist of the user with PlayFabId. At least one of FriendPlayFabId,FriendUsername,FriendEmail, or FriendTitleDisplayName should be initialized. |
| `playfab_server_add_generic_id` | SecretKey | GenericId, PlayFabId | Adds the specified generic service identifier to the player's PlayFab account. This is designed to allow for a PlayFab ID lookup of any arbitrary service identifier a title wants to add. This identifier should never b... |
| `playfab_server_add_or_update_contact_email` | SecretKey | EmailAddress, PlayFabId | Adds or updates a contact email to the specified player's profile. |
| `playfab_server_add_player_tag` | SecretKey | PlayFabId, TagName | Adds a given tag to a player profile. The tag's namespace is automatically generated based on the source of the tag. |
| `playfab_server_add_shared_group_members` | SecretKey | PlayFabIds, SharedGroupId | Adds users to the set of those able to update both the shared data, as well as the set of users in the group. Only users in the group (and the server) can add new members. Shared Groups are designed for sharing data b... |
| `playfab_server_add_user_virtual_currency` | SecretKey | Amount, PlayFabId, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Increments the user's balance of the specified virtual currency by the stated amount |
| `playfab_server_authenticate_session_ticket` | SecretKey | SessionTicket | Validated a client's session ticket, and if successful, returns details for that user |
| `playfab_server_award_steam_achievement` | SecretKey | Achievements | Awards the specified users the specified Steam achievements |
| `playfab_server_ban_users` | SecretKey | Bans | Bans users by PlayFab ID for the provided game. |
| `playfab_server_consume_item` | SecretKey | ConsumeCount, ItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Consume uses of a consumable item. When all uses are consumed, it will be removed from... |
| `playfab_server_create_shared_group` | SecretKey | - | Requests the creation of a shared group object, containing key/value pairs which may be updated by all members of the group. When created by a server, the group will initially have no members. Shared Groups are design... |
| `playfab_server_delete_character_from_user` | SecretKey | CharacterId, PlayFabId, SaveCharacterInventory | Deletes the specific character ID from the specified user. |
| `playfab_server_delete_player` | SecretKey | PlayFabId | Removes a user's player account from a title and deletes all associated data |
| `playfab_server_delete_player_custom_properties` | SecretKey | PlayFabId, PropertyNames | Deletes title-specific custom properties for a player |
| `playfab_server_delete_push_notification_template` | SecretKey | PushNotificationTemplateId | Deletes push notification template for title |
| `playfab_server_delete_shared_group` | SecretKey | SharedGroupId | Deletes a shared group, freeing up the shared group ID to be reused for a new group. Shared Groups are designed for sharing data between a very small number of players, please see our guide: https://docs.microsoft.com... |
| `playfab_server_delete_users` | SecretKey | PlayFabIds | Deletes custom data, all account linkages, and statistics. **Deprecated.** |
| `playfab_server_deregister_game` | SecretKey | LobbyId | Inform the matchmaker that a Game Server Instance is removed. **Deprecated.** |
| `playfab_server_evaluate_random_result_table` | SecretKey | TableId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Returns the result of an evaluation of a Random Result Table - the ItemId from the gam... |
| `playfab_server_execute_cloud_script` | SecretKey | FunctionName, PlayFabId | Executes a CloudScript function, with the 'currentPlayerId' set to the PlayFab ID of the authenticated player. The PlayFab ID is the entity ID of the player's master_player_account entity. |
| `playfab_server_export_players_in_segment` | SecretKey | SegmentId | Starts an export for the player profiles in a segment. This API creates a snapshot of all the player profiles which match the segment definition at the time of the API call. Profiles which change while an export is in... |
| `playfab_server_get_all_action_groups` | SecretKey | - | Retrieve a list of all PlayStream actions groups. **Deprecated.** |
| `playfab_server_get_all_segments` | SecretKey | - | Retrieves an array of player segment definitions. Results from this can be used in subsequent API calls such as ExportPlayersInSegment which requires a Segment ID. While segment names can change the ID for that segmen... |
| `playfab_server_get_all_users_characters` | SecretKey | PlayFabId | Lists all of the characters that belong to a specific user. CharacterIds are not globally unique; characterId must be evaluated with the parent PlayFabId to guarantee uniqueness. |
| `playfab_server_get_catalog_items` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified version of the title's catalog of virtual goods, including all... |
| `playfab_server_get_character_data` | SecretKey | CharacterId, PlayFabId | Retrieves the title-specific custom data for the user which is readable and writable by the client |
| `playfab_server_get_character_internal_data` | SecretKey | CharacterId, PlayFabId | Retrieves the title-specific custom data for the user's character which cannot be accessed by the client |
| `playfab_server_get_character_inventory` | SecretKey | CharacterId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified character's current inventory of virtual goods |
| `playfab_server_get_character_leaderboard` | SecretKey | MaxResultsCount, StartPosition, StatisticName | Retrieves a list of ranked characters for the given statistic, starting from the indicated point in the leaderboard |
| `playfab_server_get_character_read_only_data` | SecretKey | CharacterId, PlayFabId | Retrieves the title-specific custom data for the user's character which can only be read by the client |
| `playfab_server_get_character_statistics` | SecretKey | CharacterId, PlayFabId | Retrieves the details of all title-specific statistics for the specific character |
| `playfab_server_get_content_download_url` | SecretKey | Key | This API retrieves a pre-signed URL for accessing a content file for the title. A subsequent HTTP GET to the returned URL will attempt to download the content. A HEAD query to the returned URL will attempt to retrieve... |
| `playfab_server_get_friend_leaderboard` | SecretKey | MaxResultsCount, PlayFabId, StartPosition, StatisticName | Retrieves a list of ranked friends of the given player for the given statistic, starting from the indicated point in the leaderboard |
| `playfab_server_get_friends_list` | SecretKey | PlayFabId | Retrieves the current friends for the user with PlayFabId, constrained to users who have PlayFab accounts. Friends from linked accounts (Facebook, Steam) are also included. You may optionally exclude some linked servi... |
| `playfab_server_get_leaderboard` | SecretKey | MaxResultsCount, StartPosition, StatisticName | Retrieves a list of ranked users for the given statistic, starting from the indicated point in the leaderboard |
| `playfab_server_get_leaderboard_around_character` | SecretKey | CharacterId, MaxResultsCount, PlayFabId, StatisticName | Retrieves a list of ranked characters for the given statistic, centered on the requested user |
| `playfab_server_get_leaderboard_around_user` | SecretKey | MaxResultsCount, PlayFabId, StatisticName | Retrieves a list of ranked users for the given statistic, centered on the currently signed-in user |
| `playfab_server_get_leaderboard_for_user_characters` | SecretKey | PlayFabId, StatisticName | Retrieves a list of all of the user's characters for the given statistic. |
| `playfab_server_get_player_combined_info` | SecretKey | InfoRequestParameters, PlayFabId | Returns whatever info is requested in the response for the user. Note that PII (like email address, facebook id) may be returned. All parameters default to false. |
| `playfab_server_get_player_custom_property` | SecretKey | PlayFabId, PropertyName | Retrieves a title-specific custom property value for a player. |
| `playfab_server_get_player_profile` | SecretKey | PlayFabId | Retrieves the player's profile |
| `playfab_server_get_player_segments` | SecretKey | PlayFabId | List all segments that a player currently belongs to at this moment in time. |
| `playfab_server_get_player_statistic_versions` | SecretKey | - | Retrieves the information on the available versions of the specified statistic. |
| `playfab_server_get_player_statistics` | SecretKey | PlayFabId | Retrieves the current version and values for the indicated statistics, for the local player. |
| `playfab_server_get_player_tags` | SecretKey | PlayFabId | Get all tags with a given Namespace (optional) from a player profile. |
| `playfab_server_get_playfab_ids_from_battle_net_account_ids` | SecretKey | BattleNetAccountIds | Retrieves the unique PlayFab identifiers for the given set of Battle.net account identifiers. |
| `playfab_server_get_playfab_ids_from_facebook_ids` | SecretKey | FacebookIDs | Retrieves the unique PlayFab identifiers for the given set of Facebook identifiers. |
| `playfab_server_get_playfab_ids_from_facebook_instant_games_ids` | SecretKey | FacebookInstantGamesIds | Retrieves the unique PlayFab identifiers for the given set of Facebook Instant Games identifiers. |
| `playfab_server_get_playfab_ids_from_generic_ids` | SecretKey | GenericIDs | Retrieves the unique PlayFab identifiers for the given set of generic service identifiers. A generic identifier is the service name plus the service-specific ID for the player, as specified by the title when the gener... |
| `playfab_server_get_playfab_ids_from_nintendo_service_account_ids` | SecretKey | NintendoAccountIds | Retrieves the unique PlayFab identifiers for the given set of Nintendo Service Account identifiers. |
| `playfab_server_get_playfab_ids_from_nintendo_switch_device_ids` | SecretKey | NintendoSwitchDeviceIds | Retrieves the unique PlayFab identifiers for the given set of Nintendo Switch Device identifiers. |
| `playfab_server_get_playfab_ids_from_openid_subject_identifiers` | SecretKey | OpenIdSubjectIdentifiers | Retrieves the unique PlayFab identifiers for the given set of OpenId subject identifiers. A OpenId subject identifier is the OpenId issuer plus the OpenId subject for the player, as specified by the title when the Ope... |
| `playfab_server_get_playfab_ids_from_psn_account_ids` | SecretKey | PSNAccountIDs | Retrieves the unique PlayFab identifiers for the given set of PlayStation :tm: Network identifiers. |
| `playfab_server_get_playfab_ids_from_psn_online_ids` | SecretKey | PSNOnlineIDs | Retrieves the unique PlayFab identifiers for the given set of PlayStation :tm: Network identifiers. |
| `playfab_server_get_playfab_ids_from_server_custom_ids` | SecretKey | ServerCustomIds | Retrieves the associated PlayFab account identifiers for the given set of server custom player identifiers. |
| `playfab_server_get_playfab_ids_from_steam_ids` | SecretKey | - | Retrieves the unique PlayFab identifiers for the given set of Steam identifiers. The Steam identifiers are the profile IDs for the user accounts, available as SteamId in the Steamworks Community API calls. |
| `playfab_server_get_playfab_ids_from_steam_names` | SecretKey | SteamNames | Retrieves the unique PlayFab identifiers for the given set of Steam identifiers. The Steam identifiers are persona names. |
| `playfab_server_get_playfab_ids_from_twitch_ids` | SecretKey | TwitchIds | Retrieves the unique PlayFab identifiers for the given set of Twitch identifiers. The Twitch identifiers are the IDs for the user accounts, available as "_id" from the Twitch API methods (ex: https://github.com/justin... |
| `playfab_server_get_playfab_ids_from_xbox_live_ids` | SecretKey | XboxLiveAccountIDs | Retrieves the unique PlayFab identifiers for the given set of XboxLive identifiers. |
| `playfab_server_get_publisher_data` | SecretKey | Keys | Retrieves the key-value store of custom publisher settings |
| `playfab_server_get_random_result_tables` | SecretKey | TableIDs | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the configuration information for the specified random results tables for th... |
| `playfab_server_get_segment_export` | SecretKey | ExportId | Retrieves the result of an export started by ExportPlayersInSegment API. If the ExportPlayersInSegment is successful and complete, this API returns the IndexUrl from which the index file can be downloaded. The index f... |
| `playfab_server_get_segment_player_count` | SecretKey | SegmentId | Returns the total number of players in a given segment. |
| `playfab_server_get_server_custom_ids_from_playfab_ids` | SecretKey | PlayFabIDs | Retrieves the associated PlayFab account identifiers for the given set of server custom identifiers. |
| `playfab_server_get_shared_group_data` | SecretKey | SharedGroupId | Retrieves data stored in a shared group object, as well as the list of members in the group. The server can access all public and private group data. Shared Groups are designed for sharing data between a very small nu... |
| `playfab_server_get_store_items` | SecretKey | StoreId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the set of items defined for the specified store, including all prices defin... |
| `playfab_server_get_time` | SecretKey | - | Retrieves the current server time |
| `playfab_server_get_title_data` | SecretKey | - | Retrieves the key-value store of custom title settings |
| `playfab_server_get_title_internal_data` | SecretKey | - | Retrieves the key-value store of custom internal title settings |
| `playfab_server_get_title_news` | SecretKey | - | Retrieves the title news feed, as configured in the developer portal |
| `playfab_server_get_user_account_info` | SecretKey | PlayFabId | Retrieves the relevant details for a specified user |
| `playfab_server_get_user_bans` | SecretKey | PlayFabId | Gets all bans for a user. |
| `playfab_server_get_user_data` | SecretKey | PlayFabId | Retrieves the title-specific custom data for the user which is readable and writable by the client |
| `playfab_server_get_user_internal_data` | SecretKey | PlayFabId | Retrieves the title-specific custom data for the user which cannot be accessed by the client |
| `playfab_server_get_user_inventory` | SecretKey | PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified user's current inventory of virtual goods |
| `playfab_server_get_user_publisher_data` | SecretKey | PlayFabId | Retrieves the publisher-specific custom data for the user which is readable and writable by the client |
| `playfab_server_get_user_publisher_internal_data` | SecretKey | PlayFabId | Retrieves the publisher-specific custom data for the user which cannot be accessed by the client |
| `playfab_server_get_user_publisher_read_only_data` | SecretKey | PlayFabId | Retrieves the publisher-specific custom data for the user which can only be read by the client |
| `playfab_server_get_user_read_only_data` | SecretKey | PlayFabId | Retrieves the title-specific custom data for the user which can only be read by the client |
| `playfab_server_get_user_statistics` | SecretKey | PlayFabId | Retrieves the details of all title-specific statistics for the user **Deprecated.** |
| `playfab_server_grant_character_to_user` | SecretKey | CharacterName, CharacterType, PlayFabId | Grants the specified character type to the user. CharacterIds are not globally unique; characterId must be evaluated with the parent PlayFabId to guarantee uniqueness. |
| `playfab_server_grant_items_to_character` | SecretKey | CharacterId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds the specified items to the specified character's inventory |
| `playfab_server_grant_items_to_user` | SecretKey | ItemIds, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds the specified items to the specified user's inventory |
| `playfab_server_grant_items_to_users` | SecretKey | ItemGrants | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds the specified items to the specified user inventories |
| `playfab_server_link_battle_net_account` | SecretKey | IdentityToken, PlayFabId | Links the Battle.net account associated with the token to the user's PlayFab account. |
| `playfab_server_link_nintendo_service_account` | SecretKey | IdentityToken, PlayFabId | Links the Nintendo account associated with the token to the user's PlayFab account |
| `playfab_server_link_nintendo_service_account_subject` | SecretKey | PlayFabId, Subject | Links the Nintendo account associated with the Nintendo Service Account subject or id to the user's PlayFab account |
| `playfab_server_link_nintendo_switch_device_id` | SecretKey | NintendoSwitchDeviceId, PlayFabId | Links the NintendoSwitchDeviceId to the user's PlayFab account |
| `playfab_server_link_psn_account` | SecretKey | AuthCode, PlayFabId, RedirectUri | Links the PlayStation :tm: Network account associated with the provided access code to the user's PlayFab account |
| `playfab_server_link_psn_id` | SecretKey | PlayFabId, PSNUserId | Links the PlayStation :tm: Network account associated with the provided user id to the user's PlayFab account |
| `playfab_server_link_server_custom_id` | SecretKey | PlayFabId, ServerCustomId | Links the custom server identifier, generated by the title, to the user's PlayFab account. |
| `playfab_server_link_steam_id` | SecretKey | PlayFabId, SteamId | Links the Steam account associated with the provided Steam ID to the user's PlayFab account |
| `playfab_server_link_twitch_account` | SecretKey | AccessToken, PlayFabId | Links the Twitch account associated with the token to the user's PlayFab account. |
| `playfab_server_link_xbox_account` | SecretKey | PlayFabId, XboxToken | Links the Xbox Live account associated with the provided access code to the user's PlayFab account |
| `playfab_server_link_xbox_id` | SecretKey | PlayFabId, Sandbox, XboxId | Links the Xbox Live account associated with the provided Xbox ID and Sandbox to the user's PlayFab account |
| `playfab_server_list_player_custom_properties` | SecretKey | PlayFabId | Retrieves title-specific custom property values for a player. |
| `playfab_server_log_event` | SecretKey | ProfileSetEvent | Logs a custom analytics event **Deprecated.** |
| `playfab_server_login_with_android_device_id` | SecretKey | AndroidDeviceId | Signs the user in using the Android device identifier, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_login_with_battle_net` | SecretKey | IdentityToken | Sign in the user with a Battle.net identity token |
| `playfab_server_login_with_custom_id` | SecretKey | CustomId | Signs the user in using a custom unique identifier generated by the title, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_login_with_ios_device_id` | SecretKey | DeviceId | Signs the user in using the iOS device identifier, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_login_with_nintendo_service_account` | SecretKey | IdentityToken | Signs in the user with a Nintendo service account token from a trusted server, returning a session identifier. |
| `playfab_server_login_with_psn` | SecretKey | AuthCode, RedirectUri | Signs the user in using a PlayStation :tm: Network authentication code, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_login_with_server_custom_id` | SecretKey | ServerCustomId | Securely login a game client from an external server backend using a custom identifier for that player. Server Custom ID and Client Custom ID are mutually exclusive and cannot be used to retrieve the same player account. |
| `playfab_server_login_with_steam_id` | SecretKey | SteamId | Signs the user in using an Steam ID, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_login_with_twitch` | SecretKey | AccessToken, PlayFabId | Sign in the user with a Twitch access token |
| `playfab_server_login_with_xbox` | SecretKey | XboxToken | Signs the user in using a Xbox Live Token from an external server backend, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_login_with_xbox_id` | SecretKey | Sandbox, XboxId | Signs the user in using an Xbox ID and Sandbox ID, returning a session identifier that can subsequently be used for API calls which require an authenticated user |
| `playfab_server_modify_item_uses` | SecretKey | ItemInstanceId, PlayFabId, UsesToAdd | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Modifies the number of remaining uses of a player's inventory item |
| `playfab_server_move_item_to_character_from_character` | SecretKey | GivingCharacterId, ItemInstanceId, PlayFabId, ReceivingCharacterId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Moves an item from a character's inventory into another of the users's character's inv... |
| `playfab_server_move_item_to_character_from_user` | SecretKey | CharacterId, ItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Moves an item from a user's inventory into their character's inventory. |
| `playfab_server_move_item_to_user_from_character` | SecretKey | CharacterId, ItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Moves an item from a character's inventory into the owning user's inventory. |
| `playfab_server_notify_matchmaker_player_left` | SecretKey | LobbyId, PlayFabId | Informs the PlayFab match-making service that the user specified has left the Game Server Instance **Deprecated.** |
| `playfab_server_redeem_coupon` | SecretKey | CouponCode, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds the virtual goods associated with the coupon to the user's inventory. Coupons can... |
| `playfab_server_redeem_matchmaker_ticket` | SecretKey | LobbyId, Ticket | Validates a Game Server session ticket and returns details about the user **Deprecated.** |
| `playfab_server_refresh_game_server_instance_heartbeat` | SecretKey | LobbyId | Set the state of the indicated Game Server Instance. Also update the heartbeat for the instance. **Deprecated.** |
| `playfab_server_register_game` | SecretKey | Build, GameMode, Region, ServerPort | Inform the matchmaker that a new Game Server Instance is added. **Deprecated.** |
| `playfab_server_remove_friend` | SecretKey | FriendPlayFabId, PlayFabId | Removes the specified friend from the the user's friend list |
| `playfab_server_remove_generic_id` | SecretKey | GenericId, PlayFabId | Removes the specified generic service identifier from the player's PlayFab account. |
| `playfab_server_remove_player_tag` | SecretKey | PlayFabId, TagName | Remove a given tag from a player profile. The tag's namespace is automatically generated based on the source of the tag. |
| `playfab_server_remove_shared_group_members` | SecretKey | PlayFabIds, SharedGroupId | Removes users from the set of those able to update the shared data and the set of users in the group. Only users in the group can remove members. If as a result of the call, zero users remain with access, the group an... |
| `playfab_server_report_player` | SecretKey | ReporteeId, ReporterId | Submit a report about a player (due to bad bahavior, etc.) on behalf of another player, so that customer service representatives for the title can take action concerning potentially toxic players. |
| `playfab_server_revoke_all_bans_for_user` | SecretKey | PlayFabId | Revoke all active bans for a user. |
| `playfab_server_revoke_bans` | SecretKey | BanIds | Revoke all active bans specified with BanId. |
| `playfab_server_revoke_inventory_item` | SecretKey | ItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Revokes access to an item in a user's inventory |
| `playfab_server_revoke_inventory_items` | SecretKey | Items | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Revokes access for up to 25 items across multiple users and characters. |
| `playfab_server_save_push_notification_template` | SecretKey | Name | Saves push notification template for title |
| `playfab_server_send_custom_account_recovery_email` | SecretKey | EmailTemplateId | Forces an email to be sent to the registered contact email address for the user's account based on an account recovery email template |
| `playfab_server_send_email_from_template` | SecretKey | EmailTemplateId, PlayFabId | Sends an email based on an email template to a player's contact email |
| `playfab_server_send_push_notification` | SecretKey | Recipient | Sends an iOS/Android Push Notification to a specific user, if that user's device has been configured for Push Notifications in PlayFab. If a user has linked both Android and iOS devices, both will be notified. |
| `playfab_server_send_push_notification_from_template` | SecretKey | PushNotificationTemplateId, Recipient | Sends an iOS/Android Push Notification template to a specific user, if that user's device has been configured for Push Notifications in PlayFab. If a user has linked both Android and iOS devices, both will be notified. |
| `playfab_server_set_friend_tags` | SecretKey | FriendPlayFabId, PlayFabId, Tags | Updates the tag list for a specified user in the friend list of another user |
| `playfab_server_set_game_server_instance_data` | SecretKey | GameServerData, LobbyId | Sets the custom data of the indicated Game Server Instance **Deprecated.** |
| `playfab_server_set_game_server_instance_state` | SecretKey | LobbyId, State | Set the state of the indicated Game Server Instance. **Deprecated.** |
| `playfab_server_set_game_server_instance_tags` | SecretKey | LobbyId, Tags | Set custom tags for the specified Game Server Instance **Deprecated.** |
| `playfab_server_set_player_secret` | SecretKey | PlayFabId | Sets the player's secret if it is not already set. Player secrets are used to sign API requests. To reset a player's secret use the Admin or Server API method SetPlayerSecret. |
| `playfab_server_set_publisher_data` | SecretKey | Key | Updates the key-value store of custom publisher settings |
| `playfab_server_set_title_data` | SecretKey | Key | Updates the key-value store of custom title settings |
| `playfab_server_set_title_internal_data` | SecretKey | Key | Updates the key-value store of custom title settings |
| `playfab_server_subtract_character_virtual_currency` | SecretKey | Amount, CharacterId, PlayFabId, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Decrements the character's balance of the specified virtual currency by the stated amo... |
| `playfab_server_subtract_user_virtual_currency` | SecretKey | Amount, PlayFabId, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Decrements the user's balance of the specified virtual currency by the stated amount. ... |
| `playfab_server_unlink_apple` | SecretKey | PlayFabId | Unlinks the related Apple account from the specified user's PlayFab account. |
| `playfab_server_unlink_battle_net_account` | SecretKey | PlayFabId | Unlinks the related Battle.net account from the user's PlayFab account. |
| `playfab_server_unlink_facebook_account` | SecretKey | PlayFabId | Unlinks the related Facebook account from the user's PlayFab account |
| `playfab_server_unlink_facebook_instant_games_id` | SecretKey | PlayFabId | Unlinks the related Facebook Instant Games identifier from the user's PlayFab account |
| `playfab_server_unlink_game_center_account` | SecretKey | PlayFabId | Unlinks the related Game Center account from the specified user's PlayFab account. |
| `playfab_server_unlink_nintendo_service_account` | SecretKey | PlayFabId | Unlinks the related Nintendo account from the user's PlayFab account |
| `playfab_server_unlink_nintendo_switch_device_id` | SecretKey | PlayFabId | Unlinks the related NintendoSwitchDeviceId from the user's PlayFab account |
| `playfab_server_unlink_psn_account` | SecretKey | PlayFabId | Unlinks the related PlayStation :tm: Network account from the user's PlayFab account |
| `playfab_server_unlink_server_custom_id` | SecretKey | PlayFabId, ServerCustomId | Unlinks the custom server identifier from the user's PlayFab account. |
| `playfab_server_unlink_steam_id` | SecretKey | PlayFabId | Unlinks the Steam account associated with the provided Steam ID to the user's PlayFab account |
| `playfab_server_unlink_twitch_account` | SecretKey | PlayFabId | Unlinks the related Twitch account from the user's PlayFab account. |
| `playfab_server_unlink_xbox_account` | SecretKey | PlayFabId | Unlinks the related Xbox Live account from the user's PlayFab account |
| `playfab_server_unlock_container_instance` | SecretKey | ContainerItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Opens a specific container (ContainerItemInstanceId), with a specific key (KeyItemInst... |
| `playfab_server_unlock_container_item` | SecretKey | ContainerItemId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Searches Player or Character inventory for any ItemInstance matching the given Catalog... |
| `playfab_server_update_avatar_url` | SecretKey | ImageUrl, PlayFabId | Update the avatar URL of the specified player |
| `playfab_server_update_bans` | SecretKey | Bans | Updates information of a list of existing bans specified with Ban Ids. |
| `playfab_server_update_character_data` | SecretKey | CharacterId, PlayFabId | Updates the title-specific custom data for the user's character which is readable and writable by the client |
| `playfab_server_update_character_internal_data` | SecretKey | CharacterId, PlayFabId | Updates the title-specific custom data for the user's character which cannot be accessed by the client |
| `playfab_server_update_character_read_only_data` | SecretKey | CharacterId, PlayFabId | Updates the title-specific custom data for the user's character which can only be read by the client |
| `playfab_server_update_character_statistics` | SecretKey | CharacterId, PlayFabId | Updates the values of the specified title-specific statistics for the specific character |
| `playfab_server_update_player_custom_properties` | SecretKey | PlayFabId, Properties | Updates the title-specific custom property values for a player |
| `playfab_server_update_player_statistics` | SecretKey | PlayFabId, Statistics | Updates the values of the specified title-specific statistics for the user |
| `playfab_server_update_shared_group_data` | SecretKey | SharedGroupId | Adds, updates, and removes data keys for a shared group object. If the permission is set to Public, all fields updated or added in this call will be readable by users not in the group. By default, data permissions are... |
| `playfab_server_update_user_data` | SecretKey | PlayFabId | Updates the title-specific custom data for the user which is readable and writable by the client |
| `playfab_server_update_user_internal_data` | SecretKey | PlayFabId | Updates the title-specific custom data for the user which cannot be accessed by the client |
| `playfab_server_update_user_inventory_item_custom_data` | SecretKey | ItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Updates the key-value pair data tagged to the specified item, which is read-only from ... |
| `playfab_server_update_user_publisher_data` | SecretKey | PlayFabId | Updates the publisher-specific custom data for the user which is readable and writable by the client |
| `playfab_server_update_user_publisher_internal_data` | SecretKey | PlayFabId | Updates the publisher-specific custom data for the user which cannot be accessed by the client |
| `playfab_server_update_user_publisher_read_only_data` | SecretKey | PlayFabId | Updates the publisher-specific custom data for the user which can only be read by the client |
| `playfab_server_update_user_read_only_data` | SecretKey | PlayFabId | Updates the title-specific custom data for the user which can only be read by the client |
| `playfab_server_update_user_statistics` | SecretKey | PlayFabId | Updates the values of the specified title-specific statistics for the user. By default, clients are not permitted to update statistics. Developers may override this setting in the Game Manager > Settings > API Features. **Deprecated.** |
| `playfab_server_write_character_event` | SecretKey | CharacterId, EventName, PlayFabId | Writes a character-based event into PlayStream. |
| `playfab_server_write_player_event` | SecretKey | EventName, PlayFabId | Writes a player-based event into PlayStream. |
| `playfab_server_write_title_event` | SecretKey | EventName | Writes a title-based event into PlayStream. |

## Authentication

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_authentication_authenticate_game_server_with_custom_id` | EntityToken | CustomId | Create a game_server entity token and return a new or existing game_server entity. |
| `playfab_authentication_delete` | EntityToken | Entity | Delete a game_server entity. |
| `playfab_authentication_get_entity_token` | None | - | Method to exchange a legacy AuthenticationTicket or title SecretKey for an Entity Token or to refresh a still valid Entity Token. |
| `playfab_authentication_validate_entity_token` | EntityToken | EntityToken | Method for a server to validate a client provided EntityToken. Only callable by the title entity. |

## CloudScript

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_cloudscript_execute_entity_cloud_script` | EntityToken | FunctionName | Cloud Script is one of PlayFab's most versatile features. It allows client code to request execution of any kind of custom server-side functionality you can implement, and it can be used in conjunction with virtually ... |
| `playfab_cloudscript_execute_function` | EntityToken | FunctionName | Cloud Script is one of PlayFab's most versatile features. It allows client code to request execution of any kind of custom server-side functionality you can implement, and it can be used in conjunction with virtually ... |
| `playfab_cloudscript_get_function` | EntityToken | FunctionName | Gets registered Azure Functions for a given title id and function name. |
| `playfab_cloudscript_list_event_hub_functions` | EntityToken | - | Lists all currently registered Event Hub triggered Azure Functions for a given title. |
| `playfab_cloudscript_list_functions` | EntityToken | - | Lists all currently registered Azure Functions for a given title. |
| `playfab_cloudscript_list_http_functions` | EntityToken | - | Lists all currently registered HTTP triggered Azure Functions for a given title. |
| `playfab_cloudscript_list_queued_functions` | EntityToken | - | Lists all currently registered Queue triggered Azure Functions for a given title. |
| `playfab_cloudscript_post_function_result_for_entity_triggered_action` | EntityToken | Entity, FunctionResult | Generate an entity PlayStream event for the provided function result. |
| `playfab_cloudscript_post_function_result_for_function_execution` | EntityToken | Entity, FunctionResult | Generate an entity PlayStream event for the provided function result. |
| `playfab_cloudscript_post_function_result_for_player_triggered_action` | EntityToken | FunctionResult, PlayerProfile | Generate a player PlayStream event for the provided function result. |
| `playfab_cloudscript_post_function_result_for_scheduled_task` | EntityToken | FunctionResult, ScheduledTaskId | Generate a PlayStream event for the provided function result. |
| `playfab_cloudscript_register_event_hub_function` | EntityToken | ConnectionString, EventHubName, FunctionName | Registers an event hub triggered Azure Function with a title. |
| `playfab_cloudscript_register_http_function` | EntityToken | FunctionName, FunctionUrl | Registers an HTTP triggered Azure function with a title. |
| `playfab_cloudscript_register_queued_function` | EntityToken | ConnectionString, FunctionName, QueueName | Registers a queue triggered Azure Function with a title. |
| `playfab_cloudscript_unregister_function` | EntityToken | FunctionName | Unregisters an Azure Function with a title. |

## Data

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_data_abort_file_uploads` | EntityToken | Entity, FileNames | Abort pending file uploads to an entity's profile. |
| `playfab_data_delete_files` | EntityToken | Entity, FileNames | Delete files on an entity's profile. |
| `playfab_data_finalize_file_uploads` | EntityToken | Entity, FileNames, ProfileVersion | Finalize file uploads to an entity's profile. |
| `playfab_data_get_files` | EntityToken | Entity | Retrieves file metadata from an entity's profile. |
| `playfab_data_get_objects` | EntityToken | Entity | Retrieves objects from an entity's profile. |
| `playfab_data_initiate_file_uploads` | EntityToken | Entity, FileNames | Initiates file uploads to an entity's profile. |
| `playfab_data_set_objects` | EntityToken | Entity, Objects | Sets objects on an entity's profile. |

## Economy

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_economy_add_inventory_items` | EntityToken | - | Add inventory items. Up to 10,000 stacks of items can be added to a single inventory collection. Stack size is uncapped. |
| `playfab_economy_complete_versioned_catalog_upload` | EntityToken | - | Given an existing Versioned Catalog, begin the process of validating the uploaded JSON and creating the described items. |
| `playfab_economy_create_draft_item` | EntityToken | Publish | Creates a new item in the working catalog using provided metadata. Note: SAS tokens provided are valid for 1 hour. |
| `playfab_economy_create_upload_urls` | EntityToken | - | Creates one or more upload URLs which can be used by the client to upload raw file data. Content URls and uploaded content will be garbage collected after 24 hours if not attached to a draft or published item. Detaile... |
| `playfab_economy_create_versioned_catalog_upload_url` | EntityToken | - | Given an existing Catalog Version, create an URL location where titles can upload a JSON schema of a catalog, if the catalog is empty. |
| `playfab_economy_create_view` | EntityToken | - | Creates a new view in the catalog using provided metadata. |
| `playfab_economy_delete_entity_item_reviews` | EntityToken | - | Deletes all reviews, helpfulness votes, and ratings submitted by the entity specified. |
| `playfab_economy_delete_inventory_collection` | EntityToken | - | Delete an Inventory Collection. More information about Inventory Collections can be found here: https://learn.microsoft.com/en-us/gaming/playfab/features/economy-v2/inventory/collections |
| `playfab_economy_delete_inventory_items` | EntityToken | - | Delete inventory items |
| `playfab_economy_delete_item` | EntityToken | - | Removes an item from working catalog and all published versions from the public catalog. |
| `playfab_economy_delete_versioned_catalog` | EntityToken | - | Delete versioned catalog. |
| `playfab_economy_delete_view` | EntityToken | - | Deletes a catalog view and the associated blob. |
| `playfab_economy_execute_inventory_operations` | EntityToken | - | Execute a list of Inventory Operations. A maximum list of 50 operations can be performed by a single request. There is also a limit to 300 items that can be modified/added in a single request. For example, adding a bu... |
| `playfab_economy_execute_transfer_operations` | EntityToken | - | Transfer a list of inventory items. A maximum list of 50 operations can be performed by a single request. When the response code is 202, one or more operations did not complete within the timeframe of the request. You... |
| `playfab_economy_export_versioned_catalog` | EntityToken | ReadFromBlobCatalog | Export versioned catalog. |
| `playfab_economy_get_catalog_config` | EntityToken | - | Gets the configuration for the catalog. Only Title Entities can call this API. There is a limit of 100 requests in 10 seconds for this API. More information about the Catalog Config can be found here: https://learn.mi... |
| `playfab_economy_get_draft_item` | EntityToken | - | Retrieves an item from the working catalog. This item represents the current working state of the item. GetDraftItem does not work off a cache of the Catalog and should be used when trying to get recent item updates. ... |
| `playfab_economy_get_draft_items` | EntityToken | - | Retrieves a paginated list of the items from the draft catalog. Up to 50 IDs can be retrieved in a single request. GetDraftItems does not work off a cache of the Catalog and should be used when trying to get recent it... |
| `playfab_economy_get_entity_draft_items` | EntityToken | Count | Retrieves a paginated list of the items from the draft catalog created by the Entity. Up to 50 items can be returned at once. You can use continuation tokens to paginate through results that return greater than the li... |
| `playfab_economy_get_entity_item_review` | EntityToken | - | Gets the submitted review for the specified item by the authenticated entity. Individual ratings and reviews data update in near real time with delays within a few seconds. |
| `playfab_economy_get_inventory_collection_ids` | EntityToken | Count | Get Inventory Collection Ids. Up to 50 Ids can be returned at once (or 250 with response compression enabled). You can use continuation tokens to paginate through results that return greater than the limit. It can tak... |
| `playfab_economy_get_inventory_items` | EntityToken | Count | Get current inventory items. |
| `playfab_economy_get_inventory_operation_status` | EntityToken | - | Get the status of an inventory operation using an OperationToken. You can check on the operation status at anytime within 1 day of the request by passing the OperationToken to the this API. |
| `playfab_economy_get_item` | EntityToken | - | Retrieves an item from the public catalog. GetItem does not work off a cache of the Catalog and should be used when trying to get recent item updates. However, please note that item references data is cached and may t... |
| `playfab_economy_get_item_containers` | EntityToken | Count | Search for a given item and return a set of bundles and stores containing the item. Up to 50 items can be returned at once. You can use continuation tokens to paginate through results that return greater than the limi... |
| `playfab_economy_get_item_moderation_state` | EntityToken | - | Gets the moderation state for an item, including the concern category and string reason. More information about moderation states can be found here: https://learn.microsoft.com/en-us/gaming/playfab/features/economy-v2... |
| `playfab_economy_get_item_publish_status` | EntityToken | - | Gets the status of a publish of an item. |
| `playfab_economy_get_item_review_summary` | EntityToken | - | Get a summary of all ratings and reviews associated with the specified item. Summary ratings data is cached with update data coming within 15 minutes. |
| `playfab_economy_get_item_reviews` | EntityToken | Count | Get a paginated set of reviews associated with the specified item. Individual ratings and reviews data update in near real time with delays within a few seconds. |
| `playfab_economy_get_items` | EntityToken | - | Retrieves items from the public catalog. Up to 50 items can be returned at once. GetItems does not work off a cache of the Catalog and should be used when trying to get recent item updates. However, please note that i... |
| `playfab_economy_get_transaction_history` | EntityToken | Count | Get transaction history for a player. Up to 50 Events can be returned at once (or 250 with response compression enabled). You can use continuation tokens to paginate through results that return greater than the limit.... |
| `playfab_economy_get_versioned_catalog_item` | EntityToken | - | Get versioned catalog item. |
| `playfab_economy_get_versioned_catalog_upload_status` | EntityToken | - | Returns the current status of a Versioned Catalog upload. |
| `playfab_economy_get_view` | EntityToken | - | Retrieves a specific catalog view. |
| `playfab_economy_get_views` | EntityToken | - | Retrieves a paginated list of the catalog views. |
| `playfab_economy_get_xsolla_payment_token` | EntityToken | Item | Get an Xsolla payment token for an item. |
| `playfab_economy_list_versioned_catalogs` | EntityToken | - | List versioned catalogs. |
| `playfab_economy_publish_draft_item` | EntityToken | - | Initiates a publish of an item from the working catalog to the public catalog. You can use the GetItemPublishStatus API to track the state of the item publish. |
| `playfab_economy_purchase_inventory_items` | EntityToken | DeleteEmptyStacks | Purchase an item or bundle. Up to 10,000 stacks of items can be added to a single inventory collection. Stack size is uncapped. |
| `playfab_economy_redeem_apple_app_store_inventory_items` | EntityToken | - | Redeem items. |
| `playfab_economy_redeem_apple_app_store_with_jws_inventory_items` | EntityToken | JWSTransactions | Redeem items. |
| `playfab_economy_redeem_google_play_inventory_items` | EntityToken | - | Redeem items. |
| `playfab_economy_redeem_microsoft_store_inventory_items` | EntityToken | - | Redeem items from the Microsoft Store. Supported entitlement types are Developer Manager Consumable and Durable. |
| `playfab_economy_redeem_nintendo_e_shop_inventory_items` | EntityToken | - | Redeem items. |
| `playfab_economy_redeem_play_station_store_inventory_items` | EntityToken | - | Redeem items. |
| `playfab_economy_redeem_steam_inventory_items` | EntityToken | - | Redeem items. |
| `playfab_economy_redeem_xsolla_inventory_items` | EntityToken | OrderId, XsollaToken | Redeem items. |
| `playfab_economy_report_item` | EntityToken | - | Submit a report for an item, indicating in what way the item is inappropriate. |
| `playfab_economy_report_item_review` | EntityToken | - | Submit a report for a review |
| `playfab_economy_review_item` | EntityToken | - | Creates or updates a review for the specified item. More information around the caching surrounding item ratings and reviews can be found here: https://learn.microsoft.com/en-us/gaming/playfab/features/economy-v2/cata... |
| `playfab_economy_search_items` | EntityToken | Count | Executes a search against the public catalog using the provided search parameters and returns a set of paginated results. SearchItems uses a cache of the catalog with item updates taking up to a few minutes to propaga... |
| `playfab_economy_set_item_moderation_state` | EntityToken | - | Sets the moderation state for an item, including the concern category and string reason. More information about moderation states can be found here: https://learn.microsoft.com/en-us/gaming/playfab/features/economy-v2... |
| `playfab_economy_submit_item_review_vote` | EntityToken | - | Submit a vote for a review, indicating whether the review was helpful or unhelpful. |
| `playfab_economy_subtract_inventory_items` | EntityToken | DeleteEmptyStacks | Subtract inventory items. |
| `playfab_economy_takedown_item_reviews` | EntityToken | - | Submit a request to takedown one or more reviews. |
| `playfab_economy_transfer_inventory_items` | EntityToken | DeleteEmptyStacks | Transfer inventory items. When transferring across collections, a 202 response indicates that the transfer did not complete within the timeframe of the request. You can identify the pending operations by looking for O... |
| `playfab_economy_update_catalog_config` | EntityToken | - | Updates the configuration for the catalog. Only Title Entities can call this API. There is a limit of 10 requests in 10 seconds for this API. More information about the Catalog Config can be found here: https://learn.... |
| `playfab_economy_update_draft_item` | EntityToken | Publish | Update the metadata for an item in the working catalog. Note: SAS tokens provided are valid for 1 hour. |
| `playfab_economy_update_inventory_items` | EntityToken | - | Update inventory items |
| `playfab_economy_update_view` | EntityToken | - | Updates an existing view in the catalog using provided metadata. |

## Events

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_events_create_telemetry_key` | EntityToken | KeyName | Creates a new telemetry key for the title. |
| `playfab_events_delete_data_connection` | EntityToken | Name | Deletes a Data Connection from a title. |
| `playfab_events_delete_event_sampling_ratio` | EntityToken | EventName, EventNamespace | Deletes the sampling ratio for an event. |
| `playfab_events_delete_telemetry_key` | EntityToken | KeyName | Deletes a telemetry key configured for the title. |
| `playfab_events_get_data_connection` | EntityToken | Name | Retrieves a single Data Connection associated with a title. |
| `playfab_events_get_event_sampling_ratio` | EntityToken | EventName, EventNamespace | Gets the sampling ratio for an event. |
| `playfab_events_get_event_sampling_ratios` | EntityToken | - | Gets the event sampling ratios for a title. |
| `playfab_events_get_telemetry_key` | EntityToken | KeyName | Gets information about a telemetry key configured for the title. |
| `playfab_events_list_data_connections` | EntityToken | - | Retrieves the list of Data Connections associated with a title. |
| `playfab_events_list_telemetry_keys` | EntityToken | - | Lists all telemetry keys configured for the title. |
| `playfab_events_set_data_connection` | EntityToken | ConnectionSettings, IsActive, Name, Type | Creates or updates a Data Connection on a title. |
| `playfab_events_set_data_connection_active` | EntityToken | Active, Name | Sets a Data Connection for the title to either the active or deactivated state. |
| `playfab_events_set_event_sampling_ratio` | EntityToken | EventName, EventNamespace, Ratio | Sets the sampling ratio for an event. |
| `playfab_events_set_telemetry_key_active` | EntityToken | Active, KeyName | Sets a telemetry key to the active or deactivated state. |
| `playfab_events_write_events` | EntityToken | Events | Write batches of entity based events to PlayStream. The namespace of the Event must be 'custom' or start with 'custom.'. |
| `playfab_events_write_telemetry_events` | EntityToken | Events | Write batches of entity based events to as Telemetry events (bypass PlayStream). The namespace must be 'custom' or start with 'custom.' |

## Experimentation

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_experimentation_create_exclusion_group` | EntityToken | Name | Creates a new experiment exclusion group for a title. |
| `playfab_experimentation_create_experiment` | EntityToken | Name, StartDate, Variants | Creates a new experiment for a title. |
| `playfab_experimentation_delete_exclusion_group` | EntityToken | ExclusionGroupId | Deletes an existing exclusion group for a title. |
| `playfab_experimentation_delete_experiment` | EntityToken | ExperimentId | Deletes an existing experiment for a title. |
| `playfab_experimentation_get_exclusion_group_traffic` | EntityToken | ExclusionGroupId | Gets the details of all exclusion groups for a title. |
| `playfab_experimentation_get_exclusion_groups` | EntityToken | - | Gets the details of all exclusion groups for a title. |
| `playfab_experimentation_get_experiments` | EntityToken | - | Gets the details of all experiments for a title. |
| `playfab_experimentation_get_latest_scorecard` | EntityToken | - | Gets the latest scorecard of the experiment for the title. |
| `playfab_experimentation_get_treatment_assignment` | EntityToken | - | Gets the treatment assignments for a player for every running experiment in the title. |
| `playfab_experimentation_start_experiment` | EntityToken | ExperimentId | Starts an existing experiment for a title. |
| `playfab_experimentation_stop_experiment` | EntityToken | ExperimentId | Stops an existing experiment for a title. |
| `playfab_experimentation_update_exclusion_group` | EntityToken | ExclusionGroupId, Name | Updates an existing exclusion group for a title. |
| `playfab_experimentation_update_experiment` | EntityToken | Id, Name, StartDate, Variants | Updates an existing experiment for a title. |

## Groups

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_groups_accept_group_application` | EntityToken | Entity, Group | Accepts an outstanding invitation to to join a group |
| `playfab_groups_accept_group_invitation` | EntityToken | Group | Accepts an invitation to join a group |
| `playfab_groups_add_members` | EntityToken | Group, Members | Adds members to a group or role. |
| `playfab_groups_apply_to_group` | EntityToken | Group | Applies to join a group |
| `playfab_groups_block_entity` | EntityToken | Entity, Group | Blocks a list of entities from joining a group. |
| `playfab_groups_change_member_role` | EntityToken | Group, Members, OriginRoleId | Changes the role membership of a list of entities from one role to another. |
| `playfab_groups_create_group` | EntityToken | GroupName | Creates a new group. |
| `playfab_groups_create_role` | EntityToken | Group, RoleId, RoleName | Creates a new group role. |
| `playfab_groups_delete_group` | EntityToken | Group | Deletes a group and all roles, invitations, join requests, and blocks associated with it. |
| `playfab_groups_delete_role` | EntityToken | Group | Deletes an existing role in a group. |
| `playfab_groups_get_group` | EntityToken | - | Gets information about a group and its roles |
| `playfab_groups_invite_to_group` | EntityToken | Entity, Group | Invites a player to join a group |
| `playfab_groups_is_member` | EntityToken | Entity, Group | Checks to see if an entity is a member of a group or role within the group |
| `playfab_groups_list_group_applications` | EntityToken | Group | Lists all outstanding requests to join a group |
| `playfab_groups_list_group_blocks` | EntityToken | Group | Lists all entities blocked from joining a group |
| `playfab_groups_list_group_invitations` | EntityToken | Group | Lists all outstanding invitations for a group |
| `playfab_groups_list_group_members` | EntityToken | Group | Lists all members for a group |
| `playfab_groups_list_membership` | EntityToken | - | Lists all groups and roles for an entity |
| `playfab_groups_list_membership_opportunities` | EntityToken | - | Lists all outstanding invitations and group applications for an entity |
| `playfab_groups_remove_group_application` | EntityToken | Entity, Group | Removes an application to join a group |
| `playfab_groups_remove_group_invitation` | EntityToken | Entity, Group | Removes an invitation join a group |
| `playfab_groups_remove_members` | EntityToken | Group, Members | Removes members from a group. |
| `playfab_groups_unblock_entity` | EntityToken | Entity, Group | Unblocks a list of entities from joining a group |
| `playfab_groups_update_group` | EntityToken | Group | Updates non-membership data about a group. |
| `playfab_groups_update_role` | EntityToken | Group, RoleName | Updates metadata about a role. |

## Insights

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_insights_get_details` | EntityToken | - | Gets the current values for the Insights performance and data storage retention, list of pending operations, and the performance and data storage retention limits. |
| `playfab_insights_get_limits` | EntityToken | - | Retrieves the range of allowed values for performance and data storage retention values as well as the submeter details for each performance level. |
| `playfab_insights_get_operation_status` | EntityToken | - | Gets the status of a SetPerformance or SetStorageRetention operation. |
| `playfab_insights_get_pending_operations` | EntityToken | - | Gets a list of pending SetPerformance and/or SetStorageRetention operations for the title. |
| `playfab_insights_set_performance` | EntityToken | PerformanceLevel | Sets the Insights performance level value for the title. |
| `playfab_insights_set_storage_retention` | EntityToken | RetentionDays | Sets the Insights data storage retention days value for the title. |

## Leaderboards

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_leaderboards_create_leaderboard_definition` | EntityToken | Columns, EntityType, Name, SizeLimit, VersionConfiguration | Creates a new leaderboard definition. |
| `playfab_leaderboards_create_statistic_definition` | EntityToken | Name | Create a new entity statistic definition. |
| `playfab_leaderboards_delete_leaderboard_definition` | EntityToken | Name | Deletes a leaderboard definition. |
| `playfab_leaderboards_delete_leaderboard_entries` | EntityToken | Name | Deletes the specified entries from the given leaderboard. |
| `playfab_leaderboards_delete_statistic_definition` | EntityToken | Name | Delete an entity statistic definition. Will delete all statistics on entity profiles and leaderboards. |
| `playfab_leaderboards_delete_statistics` | EntityToken | Statistics | Delete statistics on an entity profile. This will remove all rankings from associated leaderboards. |
| `playfab_leaderboards_get_friend_leaderboard_for_entity` | EntityToken | LeaderboardName | Get the friend leaderboard for the specified entity. A maximum of 100 friend entries are listed in the leaderboard. |
| `playfab_leaderboards_get_leaderboard` | EntityToken | LeaderboardName, PageSize | Get the leaderboard for a specific entity type and statistic. |
| `playfab_leaderboards_get_leaderboard_around_entity` | EntityToken | LeaderboardName, MaxSurroundingEntries | Get the leaderboard around a specific entity. |
| `playfab_leaderboards_get_leaderboard_definition` | EntityToken | Name | Gets the specified leaderboard definition. |
| `playfab_leaderboards_get_leaderboard_for_entities` | EntityToken | EntityIds, LeaderboardName | Get the leaderboard limited to a set of entities. |
| `playfab_leaderboards_get_statistic_definition` | EntityToken | Name | Get current statistic definition information |
| `playfab_leaderboards_get_statistic_definitions` | EntityToken | - | Get all current statistic definitions information |
| `playfab_leaderboards_get_statistics` | EntityToken | - | Gets statistics for the specified entity. |
| `playfab_leaderboards_get_statistics_for_entities` | EntityToken | Entities | Gets statistics for the specified collection of entities. |
| `playfab_leaderboards_increment_leaderboard_version` | EntityToken | Name | Increment a leaderboard version. |
| `playfab_leaderboards_increment_statistic_version` | EntityToken | Name | Increment an entity statistic definition version. |
| `playfab_leaderboards_list_leaderboard_definitions` | EntityToken | - | Lists the leaderboard definitions defined for the Title. |
| `playfab_leaderboards_list_statistic_definitions` | EntityToken | - | Get all current statistic definitions information |
| `playfab_leaderboards_unlink_leaderboard_from_statistic` | EntityToken | Name, StatisticName | Unlinks a leaderboard definition from it's linked statistic definition. |
| `playfab_leaderboards_update_leaderboard_entries` | EntityToken | LeaderboardName | Adds or updates entries on the specified leaderboard. |
| `playfab_leaderboards_update_statistics` | EntityToken | Statistics | Update statistics on an entity profile. Depending on the statistic definition, this may result in entity being ranked on various leaderboards. |

## Localization

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_localization_get_language_list` | EntityToken | - | Retrieves the list of allowed languages, only accessible by title entities |

## Multiplayer

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_multiplayer_cancel_all_matchmaking_tickets_for_player` | EntityToken | QueueName | Cancel all active tickets the player is a member of in a given queue. |
| `playfab_multiplayer_cancel_all_server_backfill_tickets_for_player` | EntityToken | Entity, QueueName | Cancel all active backfill tickets the player is a member of in a given queue. |
| `playfab_multiplayer_cancel_matchmaking_ticket` | EntityToken | QueueName, TicketId | Cancel a matchmaking ticket. |
| `playfab_multiplayer_cancel_model` | EntityToken | ModelId, ScenarioId | Cancel a batch model creation. |
| `playfab_multiplayer_cancel_server_backfill_ticket` | EntityToken | QueueName, TicketId | Cancel a server backfill ticket. |
| `playfab_multiplayer_create_base_model` | EntityToken | ModelName, ScenarioId | Create a base model with default settings. |
| `playfab_multiplayer_create_batch_model` | EntityToken | MatchResultEndTimeUtc, MatchResultStartTimeUtc, MaxIterations, ModelName, ScenarioId | Creates a batch model that is learned from a title's match results in a scenario. |
| `playfab_multiplayer_create_build_alias` | EntityToken | AliasName | Creates a multiplayer server build alias. |
| `playfab_multiplayer_create_build_with_custom_container` | EntityToken | BuildName, MultiplayerServerCountPerVm, Ports, RegionConfigurations | Creates a multiplayer server build with a custom container. |
| `playfab_multiplayer_create_build_with_managed_container` | EntityToken | BuildName, GameAssetReferences, MultiplayerServerCountPerVm, Ports, RegionConfigurations, StartMultiplayerServerCommand | Creates a multiplayer server build with a managed container. |
| `playfab_multiplayer_create_build_with_process_based_server` | EntityToken | BuildName, GameAssetReferences, MultiplayerServerCountPerVm, Ports, RegionConfigurations, StartMultiplayerServerCommand | Creates a multiplayer server build with the server running as a process. |
| `playfab_multiplayer_create_lobby` | EntityToken | MaxPlayers, Owner, RestrictInvitesToLobbyOwner, UseConnections | Create a lobby. |
| `playfab_multiplayer_create_matchmaking_ticket` | EntityToken | Creator, GiveUpAfterSeconds, QueueName | Create a player-style matchmaking ticket. |
| `playfab_multiplayer_create_remote_user` | EntityToken | BuildId, Region, Username, VmId | Creates a remote user to log on to a VM for a multiplayer server build. |
| `playfab_multiplayer_create_scenario` | EntityToken | Name | Create a scenario to specify which conditions, conditions values and events will be allowed when submitting match results. |
| `playfab_multiplayer_create_server_backfill_ticket` | EntityToken | GiveUpAfterSeconds, Members, QueueName | Create a backfill matchmaking ticket as a server. A backfill ticket represents an ongoing game. The matchmaking service automatically starts matching the backfill ticket against other matchmaking tickets. Backfill tic... |
| `playfab_multiplayer_create_server_matchmaking_ticket` | EntityToken | GiveUpAfterSeconds, Members, QueueName | Create a matchmaking ticket as a server. The matchmaking service automatically starts matching the ticket against other matchmaking tickets. |
| `playfab_multiplayer_create_title_multiplayer_servers_quota_change` | EntityToken | Changes | Creates a request to change a title's multiplayer server quotas. |
| `playfab_multiplayer_deactivate_model` | EntityToken | ModelId, ScenarioId | Switch a model's state from Active to Deactivated. |
| `playfab_multiplayer_delete_asset` | EntityToken | FileName | Deletes a multiplayer server game asset for a title. |
| `playfab_multiplayer_delete_build` | EntityToken | BuildId | Deletes a multiplayer server build. |
| `playfab_multiplayer_delete_build_alias` | EntityToken | AliasId | Deletes a multiplayer server build alias. |
| `playfab_multiplayer_delete_build_region` | EntityToken | BuildId, Region | Removes a multiplayer server build's region. |
| `playfab_multiplayer_delete_certificate` | EntityToken | Name | Deletes a multiplayer server game certificate. |
| `playfab_multiplayer_delete_container_image_repository` | EntityToken | - | Deletes a container image repository. |
| `playfab_multiplayer_delete_lobby` | EntityToken | - | Delete a lobby. |
| `playfab_multiplayer_delete_model` | EntityToken | ModelId, ScenarioId | Delete a model. |
| `playfab_multiplayer_delete_remote_user` | EntityToken | BuildId, Region, Username, VmId | Deletes a remote user to log on to a VM for a multiplayer server build. |
| `playfab_multiplayer_delete_scenario` | EntityToken | ForceDelete, ScenarioId | Delete a scenario. |
| `playfab_multiplayer_delete_secret` | EntityToken | Name | Deletes a multiplayer server game secret. |
| `playfab_multiplayer_enable_multiplayer_servers_for_title` | EntityToken | - | Enables the multiplayer server feature for a title. |
| `playfab_multiplayer_enable_parties_for_title` | EntityToken | - | Enables the parties feature for a title. |
| `playfab_multiplayer_find_friend_lobbies` | EntityToken | - | Find lobbies which match certain criteria, and which friends are in. |
| `playfab_multiplayer_find_lobbies` | EntityToken | - | Find all the lobbies that match certain criteria. |
| `playfab_multiplayer_get_asset_download_url` | EntityToken | FileName | Gets a URL that can be used to download the specified asset. A sample pre-authenticated url - https://sampleStorageAccount.blob.core.windows.net/gameassets/gameserver.zip?sv=2015-04-05&ss=b&srt=sco&sp=rw&st=startDate&... |
| `playfab_multiplayer_get_asset_upload_url` | EntityToken | FileName | Gets the URL to upload assets to. A sample pre-authenticated url - https://sampleStorageAccount.blob.core.windows.net/gameassets/gameserver.zip?sv=2015-04-05&ss=b&srt=sco&sp=rw&st=startDate&se=endDate&spr=https&sig=sa... |
| `playfab_multiplayer_get_build` | EntityToken | BuildId | Gets a multiplayer server build. |
| `playfab_multiplayer_get_build_alias` | EntityToken | AliasId | Gets a multiplayer server build alias. |
| `playfab_multiplayer_get_cognitive_services_locales` | EntityToken | CognitiveServicesType, Region | Gets supported locales for the cognitive services based on the specified service type. |
| `playfab_multiplayer_get_cognitive_services_token` | EntityToken | CognitiveServicesType, Region | Gets a token for the cognitive services based on the specified service type. |
| `playfab_multiplayer_get_container_registry_credentials` | EntityToken | - | Gets the credentials to the container registry. |
| `playfab_multiplayer_get_lobby` | EntityToken | - | Get a lobby. |
| `playfab_multiplayer_get_match` | EntityToken | EscapeObject, MatchId, QueueName, ReturnMemberAttributes | Get a match. |
| `playfab_multiplayer_get_matchmaking_queue` | EntityToken | - | SDK support is limited to C# and Java for this API. Get a matchmaking queue configuration. |
| `playfab_multiplayer_get_matchmaking_ticket` | EntityToken | EscapeObject, QueueName, TicketId | Get a matchmaking ticket by ticket Id. |
| `playfab_multiplayer_get_model_details` | EntityToken | ModelId, ScenarioId | Gets the details of a Model. |
| `playfab_multiplayer_get_models_by_scenario` | EntityToken | ScenarioId | Get all of the models assigned to a specific scenario. |
| `playfab_multiplayer_get_multiplayer_server_and_token` | EntityToken | SessionId, TokenPlayerIds | Gets multiplayer server session details and associated user connection tokens for a build. |
| `playfab_multiplayer_get_multiplayer_server_details` | EntityToken | SessionId | Gets multiplayer server session details for a build. |
| `playfab_multiplayer_get_multiplayer_server_logs` | EntityToken | ServerId | Gets multiplayer server logs after a server has terminated. |
| `playfab_multiplayer_get_multiplayer_session_logs_by_session_id` | EntityToken | SessionId | Gets multiplayer server logs after a server has terminated. |
| `playfab_multiplayer_get_player_skill` | EntityToken | IncludeSkillBreakdown, Players, ScenarioId | Gets skill values of a set of players from the primary model of a given scenario. |
| `playfab_multiplayer_get_player_skill_for_conditions` | EntityToken | Conditions, IncludeSkillBreakdown, Players, ScenarioId | Gets skill values of a set of players for multiple sets of conditions from the primary model of a given scenario. |
| `playfab_multiplayer_get_player_skill_for_conditions_from_model` | EntityToken | Conditions, IncludeSkillBreakdown, ModelId, Players, ScenarioId | Gets skill values of a set of players for multiple sets of conditions from a specific model. |
| `playfab_multiplayer_get_player_skill_from_model` | EntityToken | IncludeSkillBreakdown, ModelId, Players, ScenarioId | Gets skill values of a set of players from a specific model. |
| `playfab_multiplayer_get_queue_statistics` | EntityToken | QueueName | Get the statistics for a queue. |
| `playfab_multiplayer_get_remote_login_endpoint` | EntityToken | BuildId, Region, VmId | Gets a remote login endpoint to a VM that is hosting a multiplayer server build. |
| `playfab_multiplayer_get_scenario_configuration` | EntityToken | ScenarioId | Get a scenario configuration. |
| `playfab_multiplayer_get_scenario_configurations` | EntityToken | - | Gets all scenario configurations that belong to the title. |
| `playfab_multiplayer_get_server_backfill_ticket` | EntityToken | EscapeObject, QueueName, TicketId | Get a matchmaking backfill ticket by ticket Id. |
| `playfab_multiplayer_get_title_enabled_for_multiplayer_servers_status` | EntityToken | - | Gets the status of whether a title is enabled for the multiplayer server feature. |
| `playfab_multiplayer_get_title_multiplayer_servers_quota_change` | EntityToken | RequestId | Gets a title's server quota change request. |
| `playfab_multiplayer_get_title_multiplayer_servers_quotas` | EntityToken | - | Gets the quotas for a title in relation to multiplayer servers. |
| `playfab_multiplayer_invite_to_lobby` | EntityToken | - | Send a notification to invite a player to a lobby. |
| `playfab_multiplayer_join_arranged_lobby` | EntityToken | ArrangementString, MaxPlayers, MemberEntity, RestrictInvitesToLobbyOwner, UseConnections | Join an Arranged lobby. |
| `playfab_multiplayer_join_lobby` | EntityToken | - | Join a lobby. |
| `playfab_multiplayer_join_lobby_as_server` | EntityToken | ConnectionString, ServerEntity | Preview: Join a lobby as a server entity. This is restricted to client lobbies which are using connections. |
| `playfab_multiplayer_join_matchmaking_ticket` | EntityToken | Member, QueueName, TicketId | Join a matchmaking ticket. |
| `playfab_multiplayer_leave_lobby` | EntityToken | - | Leave a lobby. |
| `playfab_multiplayer_leave_lobby_as_server` | EntityToken | LobbyId, ServerEntity | Preview: Request for server to leave a lobby. This is restricted to client owned lobbies which are using connections. |
| `playfab_multiplayer_list_archived_multiplayer_servers` | EntityToken | BuildId, Region | Lists archived multiplayer server sessions for a build. |
| `playfab_multiplayer_list_asset_summaries` | EntityToken | - | Lists multiplayer server game assets for a title. |
| `playfab_multiplayer_list_build_aliases` | EntityToken | - | Lists details of all build aliases for a title. Accepts tokens for title and if game client access is enabled, allows game client to request list of builds with player entity token. |
| `playfab_multiplayer_list_build_summaries` | EntityToken | - | Lists summarized details of all multiplayer server builds for a title. Accepts tokens for title and if game client access is enabled, allows game client to request list of builds with player entity token. **Deprecated.** |
| `playfab_multiplayer_list_build_summaries_v2` | EntityToken | - | Lists summarized details of all multiplayer server builds for a title. Accepts tokens for title and if game client access is enabled, allows game client to request list of builds with player entity token. |
| `playfab_multiplayer_list_certificate_summaries` | EntityToken | - | Lists multiplayer server game certificates for a title. |
| `playfab_multiplayer_list_container_image_tags` | EntityToken | - | Lists the tags for a custom container image. |
| `playfab_multiplayer_list_container_images` | EntityToken | - | Lists custom container images for a title. |
| `playfab_multiplayer_list_matchmaking_queues` | EntityToken | - | SDK support is limited to C# and Java for this API. List all matchmaking queue configs. |
| `playfab_multiplayer_list_matchmaking_tickets_for_player` | EntityToken | QueueName | List all matchmaking ticket Ids the user is a member of. |
| `playfab_multiplayer_list_multiplayer_servers` | EntityToken | BuildId, Region | Lists multiplayer server sessions for a build. |
| `playfab_multiplayer_list_party_qos_servers` | None | - | Lists quality of service servers for party. |
| `playfab_multiplayer_list_qos_servers` | None | - | Lists quality of service servers. **Deprecated.** |
| `playfab_multiplayer_list_qos_servers_for_title` | EntityToken | - | Lists quality of service servers for the title. By default, servers are only returned for regions where a Multiplayer Servers build has been deployed. |
| `playfab_multiplayer_list_secret_summaries` | EntityToken | - | Lists multiplayer server game secrets for a title. |
| `playfab_multiplayer_list_server_backfill_tickets_for_player` | EntityToken | Entity, QueueName | List all server backfill ticket Ids the user is a member of. |
| `playfab_multiplayer_list_title_multiplayer_servers_quota_changes` | EntityToken | - | List all server quota change requests for a title. |
| `playfab_multiplayer_list_virtual_machine_summaries` | EntityToken | BuildId, Region | Lists virtual machines for a title. |
| `playfab_multiplayer_remove_matchmaking_queue` | EntityToken | - | SDK support is limited to C# and Java for this API. Remove a matchmaking queue config. |
| `playfab_multiplayer_remove_member` | EntityToken | PreventRejoin | Remove a member from a lobby. |
| `playfab_multiplayer_request_multiplayer_server` | EntityToken | PreferredRegions, SessionId | Request a multiplayer server session. Accepts tokens for title and if game client access is enabled, allows game client to request a server with player entity token. |
| `playfab_multiplayer_request_multiplayer_server_and_token` | EntityToken | PreferredRegions, SessionId, TokenPlayerIds | Request a multiplayer server session and associated user connection tokens. Accepts tokens for title and if game client access is enabled, allows game client to request a server with player entity token. |
| `playfab_multiplayer_request_party` | EntityToken | PartyId, PreferredRegions | Request a party session. |
| `playfab_multiplayer_request_party_service` | EntityToken | NetworkConfiguration, PreferredRegions | Request a party session. |
| `playfab_multiplayer_rollover_container_registry_credentials` | EntityToken | - | Rolls over the credentials to the container registry. |
| `playfab_multiplayer_set_matchmaking_queue` | EntityToken | MatchmakingQueue | SDK support is limited to C# and Java for this API. Create or update a matchmaking queue configuration. |
| `playfab_multiplayer_shutdown_multiplayer_server` | EntityToken | SessionId | Shuts down a multiplayer server session. |
| `playfab_multiplayer_subscribe_to_lobby_resource` | EntityToken | EntityKey, PubSubConnectionHandle, ResourceId, SubscriptionVersion, Type | Subscribe to lobby resource notifications. |
| `playfab_multiplayer_subscribe_to_matchmaking_resource` | EntityToken | EntityKey, PubSubConnectionHandle, ResourceId, SubscriptionVersion, Type | Subscribe to match resource notifications. |
| `playfab_multiplayer_unsubscribe_from_lobby_resource` | EntityToken | EntityKey, PubSubConnectionHandle, ResourceId, SubscriptionVersion, Type | Unsubscribe from lobby notifications. |
| `playfab_multiplayer_unsubscribe_from_matchmaking_resource` | EntityToken | EntityKey, PubSubConnectionHandle, ResourceId, SubscriptionVersion, Type | Unsubscribe from match resource notifications. |
| `playfab_multiplayer_untag_container_image` | EntityToken | - | Untags a container image. |
| `playfab_multiplayer_update_build_alias` | EntityToken | AliasId | Creates a multiplayer server build alias. |
| `playfab_multiplayer_update_build_name` | EntityToken | BuildId, BuildName | Updates a multiplayer server build's name. |
| `playfab_multiplayer_update_build_region` | EntityToken | BuildId, BuildRegion | Updates a multiplayer server build's region. If the region is not yet created, it will be created |
| `playfab_multiplayer_update_build_regions` | EntityToken | BuildId, BuildRegions | Updates a multiplayer server build's regions. |
| `playfab_multiplayer_update_lobby` | EntityToken | - | Update a lobby. |
| `playfab_multiplayer_update_lobby_as_server` | EntityToken | LobbyId | Preview: Update fields related to a joined server in the lobby the server is in. Servers can keep a lobby from expiring by being the one to "update" the lobby in some way. Servers have no impact on last member leave/l... |
| `playfab_multiplayer_update_model` | EntityToken | ModelId, ScenarioId | Update a model. |
| `playfab_multiplayer_update_primary_model` | EntityToken | ModelId, ScenarioId | Mark a model as primary for a scenario. |
| `playfab_multiplayer_update_scenario_configuration` | EntityToken | ScenarioId | Update a scenario configuration. |
| `playfab_multiplayer_upload_certificate` | EntityToken | GameCertificate | Uploads a multiplayer server game certificate. |
| `playfab_multiplayer_upload_match_result` | EntityToken | MatchResult | Uploads a match result. |
| `playfab_multiplayer_upload_secret` | EntityToken | GameSecret | Uploads a multiplayer server game secret. |

## Profiles

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_profiles_get_global_policy` | EntityToken | - | Gets the global title access policy |
| `playfab_profiles_get_profile` | EntityToken | IncludeStatistics | Retrieves the entity's profile. |
| `playfab_profiles_get_profiles` | EntityToken | Entities, IncludeStatistics | Retrieves the entity's profile. |
| `playfab_profiles_get_title_players_from_master_player_account_ids` | EntityToken | MasterPlayerAccountIds | Retrieves the title player accounts associated with the given master player account. |
| `playfab_profiles_get_title_players_from_xbox_live_ids` | EntityToken | Sandbox, XboxLiveIds | Retrieves the title player accounts associated with the given XUIDs. |
| `playfab_profiles_set_avatar_url` | EntityToken | AvatarUrl | Update the avatar url of the entity |
| `playfab_profiles_set_display_name` | EntityToken | - | Update the display name of the entity |
| `playfab_profiles_set_global_policy` | EntityToken | - | Sets the global title access policy |
| `playfab_profiles_set_profile_language` | EntityToken | - | Updates the entity's language. The precedence hierarchy for communication to the player is Title Player Account language, Master Player Account language, and then title default language if the first two aren't set or ... |
| `playfab_profiles_set_profile_policy` | EntityToken | Entity, Statements | Sets the profiles access policy |

## Progression

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_progression_unlink_aggregation_source_from_statistic` | EntityToken | Name, SourceStatisticName | Unlinks an aggregation source from a statistic definition. |
| `playfab_progression_update_leaderboard_definition` | EntityToken | Name | Updates a leaderboard definition. |
| `playfab_progression_update_statistic_definition` | EntityToken | Name | Update an existing entity statistic definition. |

## Addon

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_addon_configure_psn_event_streams` | EntityToken | - | Configures PSN event streams for an existing PSN addon on a title, without requiring a full addon upsert. |
| `playfab_addon_create_or_update_apple` | EntityToken | AppBundleId | Creates the Apple addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_facebook` | EntityToken | AppID, AppSecret, NotificationEmail | Creates the Facebook addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_facebook_instant_games` | EntityToken | AppID, AppSecret | Creates the Facebook Instant Games addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_google` | EntityToken | - | Creates the Google addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_kongregate` | EntityToken | SecretAPIKey | Creates the Kongregate addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_nintendo` | EntityToken | - | Creates the Nintendo addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_psn` | EntityToken | - | Creates the PSN addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_steam` | EntityToken | ApplicationId, SecretKey | Creates the Steam addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_tox_mod` | EntityToken | AccountId, AccountKey, Enabled | Creates the ToxMod addon on a title, or updates it if it already exists. |
| `playfab_addon_create_or_update_twitch` | EntityToken | - | Creates the Twitch addon on a title, or updates it if it already exists. |
| `playfab_addon_delete_apple` | EntityToken | - | Deletes the Apple addon on a title. |
| `playfab_addon_delete_facebook` | EntityToken | - | Deletes the Facebook addon on a title. |
| `playfab_addon_delete_facebook_instant_games` | EntityToken | - | Deletes the Facebook addon on a title. |
| `playfab_addon_delete_google` | EntityToken | - | Deletes the Google addon on a title. |
| `playfab_addon_delete_kongregate` | EntityToken | - | Deletes the Kongregate addon on a title. |
| `playfab_addon_delete_nintendo` | EntityToken | - | Deletes the Nintendo addon on a title. |
| `playfab_addon_delete_psn` | EntityToken | - | Deletes the PSN addon on a title. |
| `playfab_addon_delete_steam` | EntityToken | - | Deletes the Steam addon on a title. |
| `playfab_addon_delete_tox_mod` | EntityToken | - | Deletes the ToxMod addon on a title. |
| `playfab_addon_delete_twitch` | EntityToken | - | Deletes the Twitch addon on a title. |
| `playfab_addon_get_apple` | EntityToken | - | Gets information of the Apple addon on a title, omits secrets. |
| `playfab_addon_get_facebook` | EntityToken | - | Gets information of the Facebook addon on a title, omits secrets. |
| `playfab_addon_get_facebook_instant_games` | EntityToken | - | Gets information of the Facebook Instant Games addon on a title, omits secrets. |
| `playfab_addon_get_google` | EntityToken | - | Gets information of the Google addon on a title, omits secrets. |
| `playfab_addon_get_kongregate` | EntityToken | - | Gets information of the Kongregate addon on a title, omits secrets. |
| `playfab_addon_get_nintendo` | EntityToken | - | Gets information of the Nintendo addon on a title, omits secrets. |
| `playfab_addon_get_psn` | EntityToken | - | Gets information of the PSN addon on a title, omits secrets. |
| `playfab_addon_get_steam` | EntityToken | - | Gets information of the Steam addon on a title, omits secrets. |
| `playfab_addon_get_tox_mod` | EntityToken | - | Gets information of the ToxMod addon on a title, omits secrets. |
| `playfab_addon_get_twitch` | EntityToken | - | Gets information of the Twitch addon on a title, omits secrets. |

## State

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_state_create_link_for_state` | EntityToken | LinkService, StateId | Creates a link to previously stored state. |
| `playfab_state_create_state` | EntityToken | Expiry, RedemptionLimit, State | Create state. |
| `playfab_state_delete_link_for_state` | EntityToken | StateId | Deletes a link. |
| `playfab_state_delete_state` | EntityToken | Id | Delete state. |
| `playfab_state_get_link_metadata` | EntityToken | LinkToken | Get public and private metadata for a link. |
| `playfab_state_get_state` | EntityToken | Id | Get state. |
| `playfab_state_list_state_ids` | EntityToken | - | List state ids. |

## Sweepstakes

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_sweepstakes_create_sweepstake` | EntityToken | DrawingDate, EndDate, MaxNumberOfWinners, Name, StartDate | Creates a sweepstake for the associated title. Returns information about the sweepstake that was created. |
| `playfab_sweepstakes_get_sweepstake` | EntityToken | - | Retrieves a sweeepstake for the associated title. If name is empty, will return all sweepstakes in the title. |

## Admin

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_admin_abort_task_instance` | SecretKey | TaskInstanceId | Abort an ongoing task instance. |
| `playfab_admin_add_localized_news` | SecretKey | Body, Language, NewsId, Title | Update news item to include localized version |
| `playfab_admin_add_news` | SecretKey | Body, Title | Adds a new news item to the title's news feed |
| `playfab_admin_add_player_tag` | SecretKey | PlayFabId, TagName | Adds a given tag to a player profile. The tag's namespace is automatically generated based on the source of the tag. |
| `playfab_admin_add_server_build` | SecretKey | BuildId, MaxGamesPerHost, MinFreeGameSlots | Adds the game server executable specified (previously uploaded - see GetServerBuildUploadUrl) to the set of those a client is permitted to request in a call to StartGame **Deprecated.** |
| `playfab_admin_add_user_virtual_currency` | SecretKey | Amount, PlayFabId, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Increments the specified virtual currency by the stated amount |
| `playfab_admin_add_virtual_currency_types` | SecretKey | VirtualCurrencies | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds one or more virtual currencies to the set defined for the title. Virtual Currenci... |
| `playfab_admin_ban_users` | SecretKey | Bans | Bans users by PlayFab ID for the provided game. |
| `playfab_admin_check_limited_edition_item_availability` | SecretKey | ItemId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Checks the global count for the limited edition item. |
| `playfab_admin_create_actions_on_players_in_segment_task` | SecretKey | IsActive, Name, Parameter | Create an ActionsOnPlayersInSegment task, which iterates through all players in a segment to execute action. |
| `playfab_admin_create_cloud_script_azure_functions_task` | SecretKey | IsActive, Name, Parameter | Create a CloudScript task, which can run a CloudScript on a schedule. |
| `playfab_admin_create_cloud_script_task` | SecretKey | IsActive, Name, Parameter | Create a CloudScript task, which can run a CloudScript on a schedule. |
| `playfab_admin_create_insights_scheduled_scaling_task` | SecretKey | IsActive, Name, Parameter | This API is retired and no longer creates Insights Scheduled Scaling tasks. |
| `playfab_admin_create_ip_ban` | SecretKey | IPAddress | Bans an IP address or CIDR range for a title. |
| `playfab_admin_create_openid_connection` | SecretKey | ClientId, ClientSecret, ConnectionId | Registers a relationship between a title and an Open ID Connect provider. |
| `playfab_admin_create_player_shared_secret` | SecretKey | - | Creates a new Player Shared Secret Key. It may take up to 5 minutes for this key to become generally available after this API returns. |
| `playfab_admin_create_player_statistic_definition` | SecretKey | StatisticName | Adds a new player statistic configuration to the title, optionally allowing the developer to specify a reset interval and an aggregation method. |
| `playfab_admin_create_segment` | SecretKey | SegmentModel | Creates a new player segment by defining the conditions on player properties. Also, create actions to target the player segments for a title. |
| `playfab_admin_delete_content` | SecretKey | Key | Delete a content file from the title. When deleting a file that does not exist, it returns success. |
| `playfab_admin_delete_event_sink` | SecretKey | Name | Deletes a sink to stop sending PlayStream and Telemetry event data |
| `playfab_admin_delete_master_player_account` | SecretKey | PlayFabId | Removes a master player account entirely from all titles and deletes all associated data |
| `playfab_admin_delete_master_player_event_data` | SecretKey | PlayFabId | Deletes PlayStream and telemetry event data associated with the master player account from PlayFab storage |
| `playfab_admin_delete_membership_subscription` | SecretKey | MembershipId, PlayFabId, SubscriptionId | Deletes a player's subscription |
| `playfab_admin_delete_openid_connection` | SecretKey | ConnectionId | Removes a relationship between a title and an OpenID Connect provider. |
| `playfab_admin_delete_player` | SecretKey | PlayFabId | Removes a user's player account from a title and deletes all associated data |
| `playfab_admin_delete_player_custom_properties` | SecretKey | PlayFabId, PropertyNames | Deletes title-specific custom properties for a player |
| `playfab_admin_delete_player_shared_secret` | SecretKey | - | Deletes an existing Player Shared Secret Key. It may take up to 5 minutes for this delete to be reflected after this API returns. |
| `playfab_admin_delete_segment` | SecretKey | SegmentId | Deletes an existing player segment and its associated action(s) for a title. |
| `playfab_admin_delete_store` | SecretKey | StoreId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Deletes an existing virtual item store |
| `playfab_admin_delete_task` | SecretKey | - | Delete a task. |
| `playfab_admin_delete_title` | SecretKey | - | Permanently deletes a title and all associated configuration |
| `playfab_admin_delete_title_data_override` | SecretKey | OverrideLabel | Deletes a specified set of title data overrides. |
| `playfab_admin_delete_users` | SecretKey | PlayFabIds | Deletes the users for the provided game. Deletes custom data, all account linkages, and statistics. This method does not remove the player's event history, login history, inventory items, nor virtual currencies. **Deprecated.** |
| `playfab_admin_export_master_player_data` | SecretKey | PlayFabId | Exports all associated data of a master player account |
| `playfab_admin_export_players_in_segment` | SecretKey | SegmentId | Starts an export for the player profiles in a segment. This API creates a snapshot of all the player profiles which match the segment definition at the time of the API call. Profiles which change while an export is in... |
| `playfab_admin_get_actions_on_players_in_segment_task_instance` | SecretKey | TaskInstanceId | Get information about a ActionsOnPlayersInSegment task instance. |
| `playfab_admin_get_all_action_groups` | SecretKey | - | Retrieve a list of all PlayStream actions groups. **Deprecated.** |
| `playfab_admin_get_all_segments` | SecretKey | - | Retrieves an array of player segment definitions. Results from this can be used in subsequent API calls such as ExportPlayersInSegment which requires a Segment ID. While segment names can change the ID for that segmen... |
| `playfab_admin_get_catalog_items` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified version of the title's catalog of virtual goods, including all... |
| `playfab_admin_get_cloud_script_azure_functions_task_instance` | SecretKey | TaskInstanceId | Get detail information about a CloudScript Azure Functions task instance. |
| `playfab_admin_get_cloud_script_revision` | SecretKey | - | Gets the contents and information of a specific Cloud Script revision. |
| `playfab_admin_get_cloud_script_task_instance` | SecretKey | TaskInstanceId | Get detail information about a CloudScript task instance. |
| `playfab_admin_get_cloud_script_versions` | SecretKey | - | Lists all the current cloud script versions. For each version, information about the current published and latest revisions is also listed. |
| `playfab_admin_get_content_list` | SecretKey | - | List all contents of the title and get statistics such as size |
| `playfab_admin_get_content_upload_url` | SecretKey | Key | Retrieves the pre-signed URL for uploading a content file. A subsequent HTTP PUT to the returned URL uploads the content. Also, please be aware that the Content service is specifically PlayFab's CDN offering, for whic... |
| `playfab_admin_get_data_report` | SecretKey | Day, Month, ReportName, Year | Retrieves a download URL for the requested report |
| `playfab_admin_get_event_sinks` | SecretKey | - | Retrieves the set of sinks to which to route PlayStream and Telemetry event data. |
| `playfab_admin_get_ip_bans_for_ip` | SecretKey | IPAddress | Gets all IP bans that apply to a specific IP address. |
| `playfab_admin_get_ip_bans_for_title` | SecretKey | - | Gets all IP bans for a title. |
| `playfab_admin_get_matchmaker_game_info` | SecretKey | LobbyId | Retrieves the details for a specific completed session, including links to standard out and standard error logs **Deprecated.** |
| `playfab_admin_get_matchmaker_game_modes` | SecretKey | BuildVersion | Retrieves the details of defined game modes for the specified game server executable **Deprecated.** |
| `playfab_admin_get_played_title_list` | SecretKey | PlayFabId | Get the list of titles that the player has played |
| `playfab_admin_get_player_custom_property` | SecretKey | PlayFabId, PropertyName | Retrieves a title-specific custom property value for a player. |
| `playfab_admin_get_player_id_from_auth_token` | SecretKey | Token, TokenType | Gets a player's ID from an auth token. |
| `playfab_admin_get_player_profile` | SecretKey | PlayFabId | Retrieves the player's profile |
| `playfab_admin_get_player_segments` | SecretKey | PlayFabId | List all segments that a player currently belongs to at this moment in time. |
| `playfab_admin_get_player_shared_secrets` | SecretKey | - | Returns all Player Shared Secret Keys including disabled and expired. |
| `playfab_admin_get_player_statistic_definitions` | SecretKey | - | Retrieves the configuration information for all player statistics defined in the title, regardless of whether they have a reset interval. |
| `playfab_admin_get_player_statistic_versions` | SecretKey | - | Retrieves the information on the available versions of the specified statistic. |
| `playfab_admin_get_player_tags` | SecretKey | PlayFabId | Get all tags with a given Namespace (optional) from a player profile. |
| `playfab_admin_get_policy` | SecretKey | - | Gets the requested policy. |
| `playfab_admin_get_publisher_data` | SecretKey | Keys | Retrieves the key-value store of custom publisher settings |
| `playfab_admin_get_random_result_tables` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the random drop table configuration for the title |
| `playfab_admin_get_segment_export` | SecretKey | ExportId | Retrieves the result of an export started by ExportPlayersInSegment API. If the ExportPlayersInSegment is successful and complete, this API returns the IndexUrl from which the index file can be downloaded. The index f... |
| `playfab_admin_get_segment_player_count` | SecretKey | SegmentId | Returns the total number of players in a given segment. |
| `playfab_admin_get_segments` | SecretKey | SegmentIds | Get detail information of a segment and its associated definition(s) and action(s) for a title. |
| `playfab_admin_get_server_build_info` | SecretKey | BuildId | Retrieves the build details for the specified game server executable **Deprecated.** |
| `playfab_admin_get_store_items` | SecretKey | StoreId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the set of items defined for the specified store, including all prices defined |
| `playfab_admin_get_store_metrics` | SecretKey | MetricName | Retrieves Xbox Store metric data for the authenticated title, based on the specified metric name, time window, and optional dimension filters. |
| `playfab_admin_get_task_instances` | SecretKey | - | Query for task instances by task, status, or time range. |
| `playfab_admin_get_tasks` | SecretKey | - | Get definition information on a specified task or all tasks within a title. |
| `playfab_admin_get_title_data` | SecretKey | - | Retrieves the key-value store of custom title settings which can be read by the client |
| `playfab_admin_get_title_internal_data` | SecretKey | - | Retrieves the key-value store of custom title settings which cannot be read by the client |
| `playfab_admin_get_user_account_info` | SecretKey | - | Retrieves the relevant details for a specified user, based upon a match against a supplied unique identifier |
| `playfab_admin_get_user_bans` | SecretKey | PlayFabId | Gets all bans for a user. |
| `playfab_admin_get_user_data` | SecretKey | PlayFabId | Retrieves the title-specific custom data for the user which is readable and writable by the client |
| `playfab_admin_get_user_internal_data` | SecretKey | PlayFabId | Retrieves the title-specific custom data for the user which cannot be accessed by the client |
| `playfab_admin_get_user_inventory` | SecretKey | PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retrieves the specified user's current inventory of virtual goods |
| `playfab_admin_get_user_publisher_data` | SecretKey | PlayFabId | Retrieves the publisher-specific custom data for the user which is readable and writable by the client |
| `playfab_admin_get_user_publisher_internal_data` | SecretKey | PlayFabId | Retrieves the publisher-specific custom data for the user which cannot be accessed by the client |
| `playfab_admin_get_user_publisher_read_only_data` | SecretKey | PlayFabId | Retrieves the publisher-specific custom data for the user which can only be read by the client |
| `playfab_admin_get_user_read_only_data` | SecretKey | PlayFabId | Retrieves the title-specific custom data for the user which can only be read by the client |
| `playfab_admin_grant_items_to_users` | SecretKey | ItemGrants | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Adds the specified items to the specified user inventories |
| `playfab_admin_increment_limited_edition_item_availability` | SecretKey | Amount, ItemId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Increases the global count for the given scarce resource. |
| `playfab_admin_increment_player_statistic_version` | SecretKey | - | Resets the indicated statistic, removing all player entries for it and backing up the old values. |
| `playfab_admin_list_openid_connection` | SecretKey | - | Retrieves a list of all Open ID Connect providers registered to a title. |
| `playfab_admin_list_player_custom_properties` | SecretKey | PlayFabId | Retrieves title-specific custom property values for a player. |
| `playfab_admin_list_server_builds` | SecretKey | - | Retrieves the build details for all game server executables which are currently defined for the title **Deprecated.** |
| `playfab_admin_list_virtual_currency_types` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Retuns the list of all defined virtual currencies for the title |
| `playfab_admin_modify_matchmaker_game_modes` | SecretKey | BuildVersion, GameModes | Updates the game server mode details for the specified game server executable **Deprecated.** |
| `playfab_admin_modify_server_build` | SecretKey | BuildId, MaxGamesPerHost, MinFreeGameSlots | Updates the build details for the specified game server executable **Deprecated.** |
| `playfab_admin_refund_purchase` | SecretKey | OrderId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Attempts to process an order refund through the original real money payment provider. |
| `playfab_admin_remove_player_tag` | SecretKey | PlayFabId, TagName | Remove a given tag from a player profile. The tag's namespace is automatically generated based on the source of the tag. |
| `playfab_admin_remove_server_build` | SecretKey | BuildId | Removes the game server executable specified from the set of those a client is permitted to request in a call to StartGame **Deprecated.** |
| `playfab_admin_remove_virtual_currency_types` | SecretKey | VirtualCurrencies | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Removes one or more virtual currencies from the set defined for the title. |
| `playfab_admin_reset_character_statistics` | SecretKey | CharacterId, PlayFabId | Completely removes all statistics for the specified character, for the current game |
| `playfab_admin_reset_password` | SecretKey | Password, Token | Reset a player's password for a given title. |
| `playfab_admin_reset_user_statistics` | SecretKey | PlayFabId | Completely removes all statistics for the specified user, for the current game |
| `playfab_admin_reset_users` | SecretKey | Users | Resets all title-specific information about a particular account, including user data, virtual currency balances, inventory, purchase history, and statistics **Deprecated.** |
| `playfab_admin_resolve_purchase_dispute` | SecretKey | OrderId, Outcome, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Attempts to resolve a dispute with the original order's payment provider. |
| `playfab_admin_revoke_all_bans_for_user` | SecretKey | PlayFabId | Revoke all active bans for a user. |
| `playfab_admin_revoke_bans` | SecretKey | BanIds | Revoke all active bans specified with BanId. |
| `playfab_admin_revoke_inventory_item` | SecretKey | ItemInstanceId, PlayFabId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Revokes access to an item in a user's inventory |
| `playfab_admin_revoke_inventory_items` | SecretKey | Items | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Revokes access for up to 25 items across multiple users and characters. |
| `playfab_admin_revoke_ip_ban` | SecretKey | IPAddress | Revokes an active IP ban. |
| `playfab_admin_run_task` | SecretKey | - | Run a task immediately regardless of its schedule. |
| `playfab_admin_send_account_recovery_email` | SecretKey | Email | Forces an email to be sent to the registered email address for the user's account, with a link allowing the user to change the password.If an account recovery email template ID is provided, an email using the custom e... |
| `playfab_admin_set_catalog_items` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Creates the catalog configuration of all virtual goods for the specified catalog version |
| `playfab_admin_set_event_sink` | SecretKey | Sink | Updates the sink to which to route PlayStream and Telemetry event data. |
| `playfab_admin_set_membership_override` | SecretKey | ExpirationTime, MembershipId, PlayFabId | Sets the override expiration for a membership subscription |
| `playfab_admin_set_player_secret` | SecretKey | PlayFabId | Sets or resets the player's secret. Player secrets are used to sign API requests. |
| `playfab_admin_set_published_revision` | SecretKey | Revision, Version | Sets the currently published revision of a title Cloud Script |
| `playfab_admin_set_publisher_data` | SecretKey | Key | Updates the key-value store of custom publisher settings |
| `playfab_admin_set_store_items` | SecretKey | StoreId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Sets all the items in one virtual store |
| `playfab_admin_set_title_data` | SecretKey | Key | Creates and updates the key-value store of custom title settings which can be read by the client. For example, a developer could choose to store values which modify the user experience, such as enemy spawn rates, weap... |
| `playfab_admin_set_title_data_and_overrides` | SecretKey | KeyValues | Set and delete key-value pairs in a title data override instance. |
| `playfab_admin_set_title_internal_data` | SecretKey | Key | Updates the key-value store of custom title settings which cannot be read by the client. These values can be used to tweak settings used by game servers and Cloud Scripts without the need to update and re-deploy. |
| `playfab_admin_setup_push_notification` | SecretKey | Credential, OverwriteOldARN, Platform | Sets the Amazon Resource Name (ARN) for iOS and Android push notifications. Documentation on the exact restrictions can be found at: http://docs.aws.amazon.com/sns/latest/api/API_CreatePlatformApplication.html. Curren... |
| `playfab_admin_subtract_user_virtual_currency` | SecretKey | Amount, PlayFabId, VirtualCurrency | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Decrements the specified virtual currency by the stated amount |
| `playfab_admin_update_bans` | SecretKey | Bans | Updates information of a list of existing bans specified with Ban Ids. |
| `playfab_admin_update_catalog_items` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Updates the catalog configuration for virtual goods in the specified catalog version |
| `playfab_admin_update_cloud_script` | SecretKey | Files, Publish | Creates a new Cloud Script revision and uploads source code to it. Note that at this time, only one file should be submitted in the revision. |
| `playfab_admin_update_ip_ban` | SecretKey | IPAddress | Updates an existing IP ban. |
| `playfab_admin_update_openid_connection` | SecretKey | ConnectionId | Modifies data and credentials for an existing relationship between a title and an Open ID Connect provider |
| `playfab_admin_update_player_custom_properties` | SecretKey | PlayFabId, Properties | Updates the title-specific custom property values for a player |
| `playfab_admin_update_player_shared_secret` | SecretKey | Disabled | Updates a existing Player Shared Secret Key. It may take up to 5 minutes for this update to become generally available after this API returns. |
| `playfab_admin_update_player_statistic_definition` | SecretKey | StatisticName | Updates a player statistic configuration for the title, optionally allowing the developer to specify a reset interval. |
| `playfab_admin_update_policy` | SecretKey | OverwritePolicy, PolicyVersion, Statements | Changes a policy for a title |
| `playfab_admin_update_random_result_tables` | SecretKey | - | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Updates the random drop table configuration for the title |
| `playfab_admin_update_segment` | SecretKey | SegmentModel | Updates an existing player segment and its associated definition(s) and action(s) for a title. |
| `playfab_admin_update_store_items` | SecretKey | StoreId | _NOTE: This is a Legacy Economy API, and is in bugfix-only mode. All new Economy features are being developed only for version 2._ Updates an existing virtual item store with new or modified items |
| `playfab_admin_update_task` | SecretKey | IsActive, Name, Type | Update an existing task. |
| `playfab_admin_update_user_data` | SecretKey | PlayFabId | Updates the title-specific custom data for the user which is readable and writable by the client |
| `playfab_admin_update_user_internal_data` | SecretKey | PlayFabId | Updates the title-specific custom data for the user which cannot be accessed by the client |
| `playfab_admin_update_user_publisher_data` | SecretKey | PlayFabId | Updates the publisher-specific custom data for the user which is readable and writable by the client |
| `playfab_admin_update_user_publisher_internal_data` | SecretKey | PlayFabId | Updates the publisher-specific custom data for the user which cannot be accessed by the client |
| `playfab_admin_update_user_publisher_read_only_data` | SecretKey | PlayFabId | Updates the publisher-specific custom data for the user which can only be read by the client |
| `playfab_admin_update_user_read_only_data` | SecretKey | PlayFabId | Updates the title-specific custom data for the user which can only be read by the client |
| `playfab_admin_update_user_title_display_name` | SecretKey | DisplayName, PlayFabId | Updates the title specific display name for a user |
| `playfab_admin_validate_api_policy` | SecretKey | OverwritePolicy, PolicyVersion, Statements | Validates the result of a policy update without persisting it. |

## Matchmaker

| Function | Auth | Required | Summary |
|---|---|---|---|
| `playfab_matchmaker_auth_user` | SecretKey | AuthorizationTicket | Validates a user with the PlayFab service **Deprecated.** |
| `playfab_matchmaker_deregister_game` | SecretKey | LobbyId | Inform the matchmaker that a Game Server Instance is removed. **Deprecated.** |
| `playfab_matchmaker_player_joined` | SecretKey | LobbyId, PlayFabId | Informs the PlayFab game server hosting service that the indicated user has joined the Game Server Instance specified **Deprecated.** |
| `playfab_matchmaker_player_left` | SecretKey | LobbyId, PlayFabId | Informs the PlayFab game server hosting service that the indicated user has left the Game Server Instance specified **Deprecated.** |
| `playfab_matchmaker_register_game` | SecretKey | Build, GameMode, Region, ServerPort | Inform the matchmaker that a new Game Server Instance is added. **Deprecated.** |
| `playfab_matchmaker_start_game` | SecretKey | Build, ExternalMatchmakerEventEndpoint, GameMode, Region | Instructs the PlayFab game server hosting service to instantiate a new Game Server Instance **Deprecated.** |
| `playfab_matchmaker_user_info` | SecretKey | MinCatalogVersion, PlayFabId | Retrieves the relevant details for a specified user, which the external match-making service can then use to compute effective matches **Deprecated.** |
