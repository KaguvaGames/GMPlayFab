using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.Functions.Worker;
using Microsoft.Extensions.Logging;

using Newtonsoft.Json;

using PlayFab;
using PlayFab.ProfilesModels;

using gmplayfab.credentials;

using Google.Protobuf.WellKnownTypes;

using Microsoft.Extensions.DependencyInjection;
using Microsoft.Identity.Client.Platforms.Features.DesktopOs.Kerberos;

namespace gm.playfabazure
{
    public class ServerSource
    {
        private readonly ILogger<ServerSource> _logger;

        public ServerSource(ILogger<ServerSource> logger)
        {
            _logger = logger;
        }

        [Function("Welcome")]
        public IActionResult Run_Welcome([HttpTrigger(AuthorizationLevel.Anonymous, "get", "post", Route = null)] HttpRequest req)
        {
            _logger.LogInformation("Welcome to GameMaker/PlayFab/Azure Functions in Logs");
            
            return new OkObjectResult("Welcome to GameMaker/PlayFab/Azure Functions!");
        }

        [Function("SimpleEcho")]
        public async Task<IActionResult> Run_SimpleEcho([HttpTrigger(AuthorizationLevel.Anonymous, "get", "post", Route = null)] HttpRequest req)
        {
            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);
            
            _logger.LogInformation("ECHO FUNC LOG :)");

            return new OkObjectResult("Echo: " + context.FunctionArgument);
        }

        [Function("FunctionContextEcho")]
        public async Task<IActionResult> Run_FunctionContextEcho(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);
            //https://learn.microsoft.com/en-us/gaming/playfab/features/automation/cloudscript-af/cloudscript-af-context#use-the-context-model-when-executing-via-the-executefunction-api
            // context:
            // {
            //     "CallerEntityProfile": {
            //         "Entity": {
            //         "Id": "5FB633EC3F419CBB",
            //         "Type": "title_player_account",
            //         "TypeString": "title_player_account"
            //         },
            //         "VersionNumber": 0,
            //         "Lineage": {
            //         "MasterPlayerAccountId": "E914E40BDDA7CC13",
            //         "TitlePlayerAccountId": "5FB633EC3F419CBB"
            //         },
            //         "Created": "2024-05-01T02:25:59.2136845Z"
            //     },
            //     "TitleAuthenticationContext": {
            // }
            // dynamic args = context.FunctionArgument;


            // var message = $"Hello { context.CallerEntityProfile.Entity.Id }";
            // var message = $"Hello { context }";
            var message = $"{context}";
            // var message = context;//This doesn't work property

            return new OkObjectResult(message);
        }

        [Function("LastNetwork")]
        public async Task<IActionResult> Run_LastNetwork(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);

            /*var result = await*/ PlayFabServerAPI.SetTitleDataAsync(new PlayFab.ServerModels.SetTitleDataRequest
                {
                    Key = "last_network_descriptor",
                    Value = context.FunctionArgument
                });

            // var result = await PlayFabServerAPI.GetTimeAsync(new PlayFab.ServerModels.GetTimeRequest());

            return new OkObjectResult("OK");
        }
    

        [Function("PostScore")]
        public async Task<IActionResult> Run_PostScore(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);

            var result = await PlayFabServerAPI.UpdatePlayerStatisticsAsync(new PlayFab.ServerModels.UpdatePlayerStatisticsRequest{
                Statistics = new List<PlayFab.ServerModels.StatisticUpdate>(){new PlayFab.ServerModels.StatisticUpdate{
                    StatisticName = "Statistic_Max",
                    Value = 21,//TODO: Arguments context.FunctionArgument
                    Version = 0,
                }},
                PlayFabId = context.CallerEntityProfile.Lineage.MasterPlayerAccountId,// <-----------IMPORTANT!! This is the PlayFabId
            });

            // var result = await PlayFabServerAPI.GetTimeAsync(new PlayFab.ServerModels.GetTimeRequest());

            return new OkObjectResult("OK");
        }

        [Function("CodeCreate")]
        public async Task<IActionResult> Run_CodeCreate(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);

            var key = context.FunctionArgument.code;

            var data = new Dictionary<string, object>();
            // data["code"] = context.FunctionArgument.code;
            data["data"] = context.FunctionArgument.data;
            data["timestamp"] = DateTime.Now.ToUniversalTime().ToTimestamp().Seconds;

            var result = await PlayFabServerAPI.SetTitleInternalDataAsync(new PlayFab.ServerModels.SetTitleDataRequest{
                Key =  key,
                Value = JsonConvert.SerializeObject(data)
            });

            // return new OkObjectResult($"{context}");
            return new OkObjectResult($"{key}");
        }

        [Function("CodeRead")]
        public async Task<IActionResult> Run_CodeRead(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);
            
            string key = (string) context.FunctionArgument.code;
            var result = await PlayFabServerAPI.GetTitleInternalDataAsync(new PlayFab.ServerModels.GetTitleDataRequest{
                    Keys =  new List<string>(){key},
                    OverrideLabel = ""
                });

                dynamic _data = JsonConvert.DeserializeObject<dynamic>(result.Result.Data[key]);
                return new OkObjectResult($"{_data.data}");
        }

        [Function("CodeRemove")]
        public async Task<IActionResult> Run_CodeRemove(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);

            var key = context.FunctionArgument.code;

            var result = await PlayFabServerAPI.SetTitleInternalDataAsync(new PlayFab.ServerModels.SetTitleDataRequest{
                Key =  key,
                Value = null
            });

            // return new OkObjectResult($"{context}");
            return new OkObjectResult($"{key}");
        }

        [Function("CodesClean")]
        public async Task<IActionResult> Run_CodesClean(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            try
            {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            // string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            // dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);

            var result = await PlayFabServerAPI.GetTitleInternalDataAsync(new PlayFab.ServerModels.GetTitleDataRequest{
                Keys =  null,
                // OverrideLabel = ""
            });

            int deleted_keys = 0;
            long now = DateTime.Now.ToUniversalTime().ToTimestamp().Seconds;
            foreach(KeyValuePair<string, string> entry in result.Result.Data)
            {
                dynamic _data = JsonConvert.DeserializeObject<dynamic>(entry.Value);
                if(now - ((long)_data.timestamp) > 1800/*60x30*/)
                {
                    deleted_keys ++;
                    var _result = await PlayFabServerAPI.SetTitleInternalDataAsync(new PlayFab.ServerModels.SetTitleDataRequest{
                        Key =  entry.Key,
                        Value = null
                    });
                }
            }

            return new OkObjectResult($"Ok: {deleted_keys}");
            }
            catch(Exception e)
            {
                return new OkObjectResult($"Ok: {e.Message}");
            }
        }


        [Function("PushNotification")]
        public async Task<IActionResult> Run_PushNotification(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);
            
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            Dictionary<string, object> extraData = new Dictionary<string, object>();

            //This was a testing....
            // await PlayFabAdminAPI.SetupPushNotificationAsync(new PlayFab.AdminModels.SetupPushNotificationRequest{
            //     Platform = PlayFab.AdminModels.PushSetupPlatform.APNS_SANDBOX,
            //     OverwriteOldARN = true,
            //     Credential = "",
            //     Key = "",
            //     // Name = ""//deprecated...
            // });


            //TODO: This is good idea for extras, but how iterate it?
            // foreach(KeyValuePair<string, object> obj in context.FunctionArgument)
            // {                
            //     extraData.Add(obj.Key, context.FunctionArgument.);
            // }
            //For the while, let's do this....
            extraData.Add("invitingEntity", context.FunctionArgument.invitingEntity);
            if(context.FunctionArgument.serializedNetworkDescriptor != null)
            extraData.Add("serializedNetworkDescriptor", context.FunctionArgument.serializedNetworkDescriptor);
            if(context.FunctionArgument.connectionString != null)
                extraData.Add("connectionString", context.FunctionArgument.connectionString);

            
            var result = await PlayFabServerAPI.SendPushNotificationAsync(new PlayFab.ServerModels.SendPushNotificationRequest{
                        // Message = "Message TEST",
                        Recipient = context.FunctionArgument.PlayFabId,
                        Subject = "Game Invitation",
                        TargetPlatforms = new List<PlayFab.ServerModels.PushNotificationPlatform>()
                        {
                            PlayFab.ServerModels.PushNotificationPlatform.GoogleCloudMessaging,
                            PlayFab.ServerModels.PushNotificationPlatform.ApplePushNotificationService
                        },
                        Package = new PlayFab.ServerModels.PushNotificationPackage{
                            Title = "Game Invitation",
                            CustomData = JsonConvert.SerializeObject( extraData ),
                            Message = "Join me and play!",
                            // Sound = "sound",
                            // Badge = 1,
                        }
                    });

            if(result.Error != null)
                return new OkObjectResult(result.Error.ErrorMessage);

            return new OkObjectResult("OkF!");
        }

        [Function("Rule_EntityCreated")]
        public async Task<IActionResult> Run_Rule_PlayerCreated(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            
        try
        {
            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);


            _logger.LogInformation(requestBody);

            //https://learn.microsoft.com/en-us/gaming/playfab/features/automation/cloudscript-af/cloudscript-af-context#use-the-context-model-when-executing-in-the-context-of-a-player

            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;

            _logger.LogInformation("CALL UpdateAvatarUrlAsync");
            var result = await PlayFabServerAPI.UpdateAvatarUrlAsync(new PlayFab.ServerModels.UpdateAvatarUrlRequest(){
                     PlayFabId = context.CallerEntityProfile.Lineage.MasterPlayerAccountId,
                     ImageUrl = "https://kaguva.com/GM.png",
                });
            
            var chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
            var stringChars = new char[4];
            var random = new Random();
            for (int i = 0; i < stringChars.Length; i++)
                stringChars[i] = chars[random.Next(chars.Length)];
            var finalString = new String(stringChars);
                
            var _result = await PlayFabAdminAPI.UpdateUserTitleDisplayNameAsync(new PlayFab.AdminModels.UpdateUserTitleDisplayNameRequest()
                {
                    PlayFabId = context.CallerEntityProfile.Lineage.MasterPlayerAccountId,
                    DisplayName = "Guest_" + finalString,
                });
            
            if(result.Error == null)
            {
                _logger.LogInformation("ALL OK..");
                return new OkObjectResult("Ok!");
            }
            else
            {
                _logger.LogInformation("NOT OK...");
                return new OkObjectResult("NOT Ok!");
            }
            
            }
            catch(Exception e)
            {
                return new OkObjectResult($"ERRROR: {e.Message}");
            }
        }

       [Function("GetProfile")]//This is not working 
        public async Task<IActionResult> Run_GetProfile(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            PlayFabSettings.staticSettings.TitleId = GMPlayfabCredentials.TitleId;
            PlayFabSettings.staticSettings.DeveloperSecretKey = GMPlayfabCredentials.DeveloperSecretKey;
try
{
            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic context = JsonConvert.DeserializeObject<dynamic>(requestBody);
            
            var entityKey = new PlayFab.AuthenticationModels.EntityKey{
                Id = context.TitleAuthenticationContext.Id,
                Type = context.TitleAuthenticationContext.EntityToken
            };

            var _result = await PlayFabAuthenticationAPI.GetEntityTokenAsync(new PlayFab.AuthenticationModels.GetEntityTokenRequest{
                Entity = entityKey,
            });

            var _entityKey = new PlayFab.ProfilesModels.EntityKey{
                Id = context.FunctionArgument.EntityID.Id,
                Type = context.FunctionArgument.EntityID.Type
            };

            PlayFabResult<GetEntityProfileResponse> result = await PlayFabProfilesAPI.GetProfileAsync(new PlayFab.ProfilesModels.GetEntityProfileRequest{
                    Entity = _entityKey,
                });

            return new OkObjectResult($"{result.Result.Profile.Created}");
}
catch(Exception e)
{
    return new OkObjectResult($"{e.Message}");
}
        }
    }
}


