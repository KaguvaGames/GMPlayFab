
#import "ApplePushNotification_AppDelegate.h"


const int EVENT_OTHER_SOCIAL = 70;
extern int CreateDsMap( int _num, ... );
extern void CreateAsynEventWithDSMap(int dsmapindex, int event_index);
extern UIViewController *g_controller;
extern UIView *g_glView;
extern int g_DeviceWidth;
extern int g_DeviceHeight;

extern "C" void dsMapClear(int _dsMap );
extern "C" int dsMapCreate();
extern "C" void dsMapAddInt(int _dsMap, char* _key, int _value);
extern "C" void dsMapAddDouble(int _dsMap, char* _key, double _value);
extern "C" void dsMapAddString(int _dsMap, char* _key, char* _value);

extern "C" int dsListCreate();
extern "C" void dsListAddInt(int _dsList, int _value);
extern "C" void dsListAddString(int _dsList, char* _value);
extern "C" const char* dsListGetValueString(int _dsList, int _listIdx);
extern "C" double dsListGetValueDouble(int _dsList, int _listIdx);
extern "C" int dsListGetSize(int _dsList);

extern "C" void createSocialAsyncEventWithDSMap(int dsmapindex);


@implementation ApplePushNotification_AppDelegate

- (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken;
{
    Class cl = NSClassFromString(@"iPad_RunnerAppDelegate");
    if(g_Extensions != nil)
    for(int i=0;i<g_Extensions.count;i++)
        if(![g_Extensions[i] isKindOfClass:cl])
            if([g_Extensions[i] respondsToSelector:@selector(application:didRegisterForRemoteNotificationsWithDeviceToken:)])
                [g_Extensions[i] application:application didRegisterForRemoteNotificationsWithDeviceToken:deviceToken];
}

- (void)application:(UIApplication *)application didFailToRegisterForRemoteNotificationsWithError:(NSError *)error
{
    Class cl = NSClassFromString(@"iPad_RunnerAppDelegate");
    if(g_Extensions != nil)
    for(int i=0;i<g_Extensions.count;i++)
        if(![g_Extensions[i] isKindOfClass:cl])
            if([g_Extensions[i] respondsToSelector:@selector(application:didFailToRegisterForRemoteNotificationsWithError:)])
                [g_Extensions[i] application:application didFailToRegisterForRemoteNotificationsWithError:error];
}


@end

