using Microsoft.Azure.Functions.Worker;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;

namespace gmplayfab.credentials
{
    public class GMPlayfabCredentials
    {

        public static readonly string TitleId =
            System.Environment.GetEnvironmentVariable("PLAYFAB_TITLE_ID") ?? "";   // an Azure app setting
        public static readonly string DeveloperSecretKey =
            System.Environment.GetEnvironmentVariable("PLAYFAB_SERVER_SECRET_KEY") ?? "";   // an Azure app setting; never in the repo

    }
}