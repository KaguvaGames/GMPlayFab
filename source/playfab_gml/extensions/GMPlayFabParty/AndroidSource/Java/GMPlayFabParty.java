package ${YYAndroidPackageName};
import java.lang.String;
import java.nio.ByteBuffer;

public final class GMPlayFabParty extends GMPlayFabPartyInternal {
    // Microsoft's libparty.so keeps the Java VM it is given in its own JNI_OnLoad, and that only runs when Java loads
    // it. Pulled in as a dependency of libGMPlayFabParty.so it never gets one, and PartyInitialize crashes (null VM
    // in AndroidJniHelper::CreateUUIDString). So load it here, before the first Party call.
    static {
        System.loadLibrary("party");
    }
}