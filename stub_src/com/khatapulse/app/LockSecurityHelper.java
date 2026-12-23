package com.khatapulse.app;
public final class LockSecurityHelper {
    public static String hashPinIfNeeded(String pin) { return pin; }
    public static boolean verifyAndMigratePin(PrefsManager prefs, String pin) { return false; }
}
