package com.khatapulse.app.pulse;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.view.View;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * Checks GitHub Releases for newer versions of KhataPulse and shows
 * a themed update popup with a direct APK download button.
 */
public final class PulseUpdateChecker {
    private static final String LATEST_RELEASE_API =
            "https://api.github.com/repos/workinghub40344/khata-pulse/releases/latest";
    private static final String PREFS_NAME = "khata_pulse_update";
    private static final String KEY_LAST_CHECK = "last_check_ms";
    private static final long CHECK_INTERVAL_MS = 6L * 60L * 60L * 1000L; // 6 hours

    private PulseUpdateChecker() {}

    public static void checkForUpdate(final Activity activity, final boolean force) {
        if (activity == null) return;
        final SharedPreferences sp = activity.getApplicationContext()
                .getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        long last = sp.getLong(KEY_LAST_CHECK, 0L);
        long now = System.currentTimeMillis();
        if (!force && (now - last) < CHECK_INTERVAL_MS) {
            return;
        }
        sp.edit().putLong(KEY_LAST_CHECK, now).apply();

        final String currentVersion = getCurrentVersionName(activity);
        new Thread(new Runnable() {
            @Override
            public void run() {
                HttpURLConnection conn = null;
                try {
                    URL url = new URL(LATEST_RELEASE_API);
                    conn = (HttpURLConnection) url.openConnection();
                    conn.setRequestMethod("GET");
                    conn.setConnectTimeout(8000);
                    conn.setReadTimeout(8000);
                    conn.setRequestProperty("Accept", "application/vnd.github+json");
                    conn.setRequestProperty("User-Agent", "KhataPulse-Android");

                    if (conn.getResponseCode() != 200) return;

                    BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                    StringBuilder sb = new StringBuilder();
                    String line;
                    while ((line = br.readLine()) != null) {
                        sb.append(line);
                    }
                    br.close();

                    JSONObject json = new JSONObject(sb.toString());
                    final String tagName = json.optString("tag_name", "").trim();
                    final String notes = json.optString("body", "").trim();
                    String downloadUrl = json.optString("html_url", "https://github.com/workinghub40344/khata-pulse/releases/latest");

                    JSONArray assets = json.optJSONArray("assets");
                    if (assets != null) {
                        for (int i = 0; i < assets.length(); i++) {
                            JSONObject a = assets.optJSONObject(i);
                            if (a == null) continue;
                            String name = a.optString("name", "").toLowerCase();
                            if (name.endsWith(".apk")) {
                                String bUrl = a.optString("browser_download_url", "");
                                if (!bUrl.isEmpty()) {
                                    downloadUrl = bUrl;
                                    break;
                                }
                            }
                        }
                    }

                    if (!tagName.isEmpty() && isNewerVersion(tagName, currentVersion)) {
                        final String finalUrl = downloadUrl;
                        activity.runOnUiThread(new Runnable() {
                            @Override
                            public void run() {
                                if (!activity.isFinishing()) {
                                    showUpdateDialog(activity, tagName, currentVersion, notes, finalUrl);
                                }
                            }
                        });
                    }
                } catch (Throwable ignored) {
                    // Fail silently when offline or rate-limited
                } finally {
                    if (conn != null) conn.disconnect();
                }
            }
        }).start();
    }

    private static void showUpdateDialog(
            final Activity activity,
            String tagName,
            String currentVersion,
            String notes,
            final String downloadUrl) {

        String bodyText = "Current: v" + currentVersion + "  →  Latest: " + tagName;
        if (notes != null && !notes.isEmpty()) {
            String clean = notes.length() > 220 ? notes.substring(0, 220) + "..." : notes;
            bodyText += "\n\n" + clean;
        }

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                activity,
                "Update Available (" + tagName + ")",
                bodyText,
                null,
                "Download Update",
                PulseTheme.current(activity).primary,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (holder[0] != null) holder[0].dismiss();
                        try {
                            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(downloadUrl));
                            activity.startActivity(intent);
                        } catch (Throwable ignored) {}
                    }
                });
    }

    private static String getCurrentVersionName(Context context) {
        try {
            PackageInfo pi = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return pi.versionName == null ? "0.0.0" : pi.versionName;
        } catch (Throwable t) {
            return "0.0.0";
        }
    }

    private static boolean isNewerVersion(String remoteTag, String localVer) {
        String r = remoteTag.replaceFirst("^[vV]", "").split("-")[0].trim();
        String l = localVer.replaceFirst("^[vV]", "").split("-")[0].trim();
        String[] rp = r.split("\\.");
        String[] lp = l.split("\\.");
        int len = Math.max(rp.length, lp.length);
        for (int i = 0; i < len; i++) {
            int rv = 0;
            int lv = 0;
            try { if (i < rp.length) rv = Integer.parseInt(rp[i]); } catch (NumberFormatException ignored) {}
            try { if (i < lp.length) lv = Integer.parseInt(lp[i]); } catch (NumberFormatException ignored) {}
            if (rv > lv) return true;
            if (rv < lv) return false;
        }
        return false;
    }
}
