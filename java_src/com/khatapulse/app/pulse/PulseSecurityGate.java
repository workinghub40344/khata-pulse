package com.khatapulse.app.pulse;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.pm.PackageManager;
import android.hardware.biometrics.BiometricManager;
import android.hardware.biometrics.BiometricPrompt;
import android.os.Build;
import android.os.CancellationSignal;
import android.text.InputType;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;

import com.khatapulse.app.AppLockActivity;
import com.khatapulse.app.LockSecurityHelper;
import com.khatapulse.app.PrefsManager;

/**
 * Enforces mandatory startup PIN + Fingerprint (if available),
 * Fingerprint/PIN verification for Edits, and 'deleteit' + Fingerprint/PIN for Deletes.
 */
public final class PulseSecurityGate {
    private static boolean mandatoryPromptShowing = false;

    private PulseSecurityGate() {}

    public static boolean isFingerprintAvailable(Activity activity) {
        if (activity == null) return false;
        if (!activity.getPackageManager().hasSystemFeature(PackageManager.FEATURE_FINGERPRINT)) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            BiometricManager bm = activity.getSystemService(BiometricManager.class);
            if (bm != null) {
                return bm.canAuthenticate() == BiometricManager.BIOMETRIC_SUCCESS;
            }
        }
        return Build.VERSION.SDK_INT >= 28;
    }

    public static void ensureMandatoryAppLock(final Activity activity) {
        if (activity == null || mandatoryPromptShowing) return;
        final PrefsManager prefs = new PrefsManager(activity);
        String existingPin = prefs.getAppLockPin();
        boolean hasPin = existingPin != null && !existingPin.trim().isEmpty();

        if (hasPin) {
            if (!prefs.isAppLockEnabled()) {
                prefs.setAppLockEnabled(true);
            }
            if (isFingerprintAvailable(activity) && !prefs.isBiometricEnabled()) {
                prefs.setBiometricEnabled(true);
            }
            return;
        }

        mandatoryPromptShowing = true;
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);

        final EditText etPin1 = PulseUiUtils.styledInput(
                activity, "Enter 4+ digit PIN",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD);
        final EditText etPin2 = PulseUiUtils.styledInput(
                activity, "Confirm PIN",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD);
        box.addView(etPin1);
        box.addView(etPin2);

        final boolean fpAvail = isFingerprintAvailable(activity);
        String sub = fpAvail
                ? "App security mandatory hai. PIN set karein — Fingerprint automatically enable ho jayega."
                : "App security mandatory hai. KhataPulse ke liye 4+ digit PIN set karein.";

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                activity,
                "Set App Lock PIN",
                sub,
                box,
                "Enable Security",
                PulseTheme.current(activity).primary,
                false,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String p1 = etPin1.getText().toString().trim();
                        String p2 = etPin2.getText().toString().trim();
                        if (p1.length() < 4) {
                            Toast.makeText(activity, "Kam se kam 4 digit ka PIN dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (!p1.equals(p2)) {
                            Toast.makeText(activity, "Dono PIN match nahi ho rahe", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        prefs.setAppLockPin(LockSecurityHelper.hashPinIfNeeded(p1));
                        prefs.setAppLockEnabled(true);
                        prefs.setBiometricEnabled(fpAvail);
                        AppLockActivity.isSessionUnlocked = true;
                        mandatoryPromptShowing = false;
                        if (holder[0] != null) holder[0].dismiss();
                        Toast.makeText(activity,
                                fpAvail ? "PIN + Fingerprint Security Enabled" : "PIN Security Enabled",
                                Toast.LENGTH_SHORT).show();
                    }
                });
    }

    /**
     * Requires typing 'deleteit' AND verifying Fingerprint/PIN before deleting.
     */
    public static void confirmDelete(final Activity activity, final String itemLabel, final Runnable onConfirmed) {
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);

        final EditText etConfirm = PulseUiUtils.styledInput(
                activity, "Type: deleteit",
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD);
        box.addView(etConfirm);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                activity,
                "Delete " + itemLabel + "?",
                "Confirm karne ke liye neeche 'deleteit' likhein. Iske baad Fingerprint/PIN verify hoga.",
                box,
                "Verify & Delete",
                "#dc2626",
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String typed = etConfirm.getText().toString().trim();
                        if (!"deleteit".equalsIgnoreCase(typed)) {
                            Toast.makeText(activity, "Sahi word 'deleteit' likhein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (holder[0] != null) holder[0].dismiss();
                        verifyIdentity(activity, "Confirm Delete", "Delete complete karne ke liye verify karein", "#dc2626", onConfirmed);
                    }
                });
    }

    /**
     * Verifies Fingerprint (if available) or PIN before sensitive actions like Edit or Delete.
     */
    public static void verifyIdentity(
            final Activity activity,
            final String title,
            final String subtitle,
            final String accentHex,
            final Runnable onVerified) {

        final PrefsManager prefs = new PrefsManager(activity);
        String pin = prefs.getAppLockPin();
        boolean hasPin = prefs.isAppLockEnabled() && pin != null && !pin.trim().isEmpty();

        if (!hasPin && !isFingerprintAvailable(activity)) {
            onVerified.run();
            return;
        }

        if (Build.VERSION.SDK_INT >= 28 && isFingerprintAvailable(activity) && (prefs.isBiometricEnabled() || !hasPin)) {
            try {
                BiometricPrompt prompt = new BiometricPrompt.Builder(activity)
                        .setTitle(title)
                        .setSubtitle(subtitle)
                        .setNegativeButton(hasPin ? "Use PIN" : "Cancel", activity.getMainExecutor(), new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface dialog, int which) {
                                if (hasPin) {
                                    showPinVerifyDialog(activity, prefs, title, subtitle, accentHex, onVerified);
                                }
                            }
                        })
                        .build();
                prompt.authenticate(new CancellationSignal(), activity.getMainExecutor(),
                        new BiometricPrompt.AuthenticationCallback() {
                            @Override
                            public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult result) {
                                activity.runOnUiThread(onVerified);
                            }

                            @Override
                            public void onAuthenticationError(int errorCode, CharSequence errString) {
                                if (hasPin
                                        && errorCode != BiometricPrompt.BIOMETRIC_ERROR_USER_CANCELED
                                        && errorCode != BiometricPrompt.BIOMETRIC_ERROR_CANCELED) {
                                    activity.runOnUiThread(new Runnable() {
                                        @Override
                                        public void run() {
                                            showPinVerifyDialog(activity, prefs, title, subtitle, accentHex, onVerified);
                                        }
                                    });
                                }
                            }
                        });
                return;
            } catch (Throwable ignored) {}
        }

        if (hasPin) {
            showPinVerifyDialog(activity, prefs, title, subtitle, accentHex, onVerified);
        } else {
            onVerified.run();
        }
    }

    private static void showPinVerifyDialog(
            final Activity activity,
            final PrefsManager prefs,
            String title,
            String subtitle,
            String accentHex,
            final Runnable onVerified) {

        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);

        final EditText etPin = PulseUiUtils.styledInput(
                activity, "Enter App PIN",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD);
        box.addView(etPin);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                activity,
                title,
                subtitle,
                box,
                "Verify",
                accentHex,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String entered = etPin.getText().toString().trim();
                        if (LockSecurityHelper.verifyAndMigratePin(prefs, entered)) {
                            if (holder[0] != null) holder[0].dismiss();
                            onVerified.run();
                        } else {
                            Toast.makeText(activity, "Galat PIN!", Toast.LENGTH_SHORT).show();
                        }
                    }
                });
    }
}
