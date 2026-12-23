package com.khatapulse.app;
import android.content.Context;
public class PrefsManager {
    public PrefsManager(Context c) {}
    public boolean isAppLockEnabled() { return false; }
    public void setAppLockEnabled(boolean b) {}
    public boolean isBiometricEnabled() { return false; }
    public void setBiometricEnabled(boolean b) {}
    public String getAppLockPin() { return ""; }
    public void setAppLockPin(String p) {}
}
