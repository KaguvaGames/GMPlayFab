
#import "ApplePushNotification.h"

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

extern "C" const char* extOptGetString(char* _ext, char* _opt);
extern "C" double extOptGetReal(char* _ext, char* _opt);

@implementation ApplePushNotification

-(void) apple_push_notification_register_for_remote_notifications
{
	[[UIApplication sharedApplication] registerForRemoteNotifications];
}

- (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken;
{
  int dsMapIndex = dsMapCreate();
	
  dsMapAddString(dsMapIndex, "type","apple_push_notification_register_for_remote_notifications");
	dsMapAddDouble(dsMapIndex, "success", 1.0);
	
	//https://stackoverflow.com/a/9372848/23564895
  // const unsigned *tokenBytes = (const unsigned *)[deviceToken bytes];
  // NSString *hexToken = [NSString stringWithFormat:@"%08x%08x%08x%08x%08x%08x%08x%08x",
             // ntohl(tokenBytes[0]), ntohl(tokenBytes[1]), ntohl(tokenBytes[2]),
             // ntohl(tokenBytes[3]), ntohl(tokenBytes[4]), ntohl(tokenBytes[5]),
             // ntohl(tokenBytes[6]), ntohl(tokenBytes[7])];
	
  // dsMapAddString(dsMapIndex, "device_token",(char*)[hexToken UTF8String]);
  
  
	//https://stackoverflow.com/a/63925027/23564895
    // NSUInteger len = deviceToken.length;
    // if (len == 0) {
        // return nil;
    // }
    // const unsigned char *buffer = (const unsigned char *)deviceToken.bytes;
    // NSMutableString *hexString  = [NSMutableString stringWithCapacity:(len * 2)];
    // for (int i = 0; i < len; ++i) {
        // [hexString appendFormat:@"%02x", buffer[i]];
    // }
  // dsMapAddString(dsMapIndex, "device_token",(char*)[hexString UTF8String]);
  
  
	//https://stackoverflow.com/a/16411517/23564895
	const char *data = (const char *) [deviceToken bytes];
    NSMutableString *token = [NSMutableString string];
    for (NSUInteger i = 0; i < [deviceToken length]; i++) {
        [token appendFormat:@"%02.2hhX", data[i]];
    }
	
	dsMapAddString(dsMapIndex, "device_token",(char*)[token UTF8String]);
	
  createSocialAsyncEventWithDSMap(dsMapIndex);
}

- (void)application:(UIApplication *)application didFailToRegisterForRemoteNotificationsWithError:(NSError *)error
{
    int dsMapIndex = dsMapCreate();
	
    dsMapAddString(dsMapIndex, "type","apple_push_notification_register_for_remote_notifications");
	dsMapAddDouble(dsMapIndex, "success", 0.0);
    // dsMapAddDouble(dsMapIndex, "error",error);
	
    createSocialAsyncEventWithDSMap(dsMapIndex);
}

@end

