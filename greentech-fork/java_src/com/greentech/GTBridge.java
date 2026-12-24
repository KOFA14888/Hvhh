package com.greentech;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import androidx.preference.PreferenceManager;

import com.google.android.material.navigation.NavigationView;
import com.winlator.MainActivity;
import com.winlator.container.Container;
import com.winlator.container.ContainerManager;
import com.winlator.core.Callback;
import com.winlator.inputcontrols.ControlsProfile;
import com.winlator.inputcontrols.InputControlsManager;
import com.winlator.xenvironment.RootFS;

import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;

/**
 * Winlator GreenTech helper — «меньше настроек, больше поддержки и FPS».
 *
 * Compiled with javac -> dx -> baksmali and merged into classes.dex of com.greentech.winlator.
 * Called from patched smali via:
 *   - MainActivity.onCreate end:                  GTBridge.onMainCreate(Activity)
 *   - MainActivity.onNavigationItemSelected start: GTBridge.handleDrawerItem(Activity, MenuItem)Z
 *   - XServerDisplayActivity input setup:         GTBridge.autoTouchProfile(Context)ControlsProfile
 *   - XServerDisplayActivity before theme apply:  GTBridge.installWallpaper(Context)
 *   - ContainerDetailFragment.onViewCreated end:  GTBridge.simplifyContainerScreen(View)
 *   - InputControlsFragment.onCreateOptionsMenu:  GTBridge.simplifyInputControlsMenu(Menu)
 *
 * This class never touches resources.arsc and never downloads Wine or components from the network.
 */
public final class GTBridge {
    public static final String SITE_URL = "https://greentech-rp.com/";
    public static final int DRAWER_ITEM_ID = 0x4E495401; // custom guide drawer item

    // Verified in MainActivity.smali and public.xml of base.apk:
    private static final int NAVIGATION_VIEW_RES_ID = 0x7f090082;
    private static final int FL_FRAGMENT_CONTAINER_ID = 0x7f090059; // FLFragmentContainer
    private static final int MENU_CONTAINERS = 0x7f0901b0;
    private static final int MENU_INPUT_CONTROLS = 0x7f0901bc;
    private static final int[] HIDDEN_DRAWER_IDS = {
        0x7f0901ac, // About
        0x7f0901c9, // Settings (many download/advanced options)
        0x7f0901ca  // Shortcuts (containers screen is enough)
    };

    // InputControlsFragment menu id 0x7f0901b3 -> downloadProfileList (GitHub)
    private static final int MENU_DOWNLOAD_INPUT_PROFILES = 0x7f0901b3;

    private static final String PREF_GROUP_GT = "greentech";
    private static final String PREF_AUTOCREATE_DONE = "gt_single_container_autocreated_v2";
    public static final String PREF_TOUCH_AUTO = "gt_touch_auto";
    private static final String PREF_GAME_EXE = "gt_game_exe_unix_path";

    /** Game folder on shared storage — OUTSIDE container directories and OUTSIDE app private data. */
    public static final String GAMES_UNIX_DIR = "/storage/emulated/0/GreenTechGames"; // mapped to drive G:

    private static final String CONTAINER_NAME = "GreenTech";
    private static final String WALLPAPER_ASSET = "greentech/win10_hero.png";
    private static final String DESKTOP_THEME = "LIGHT,IMAGE,#0078D7"; // LIGHT + IMAGE + Win10 blue accent

    private static final String DEFAULT_ENV =
        "ZINK_DESCRIPTORS=lazy ZINK_DEBUG=compact MESA_SHADER_CACHE_DISABLE=false " +
        "MESA_SHADER_CACHE_MAX_SIZE=512MB mesa_glthread=true WINEESYNC=1 TU_DEBUG=sysmem,noconform";
    // Exact default 9 keys in Container.<init> — order and keys match overrideWinComponentDlls iterators.
    private static final String DEFAULT_WINCOMP =
        "direct3d=1,directsound=1,directmusic=1,directshow=0,directplay=0,xaudio=1," +
        "vcrun2005=0,vcrun2010=1,wmdecoder=1";

    private static boolean sCreatingContainer = false;

    private GTBridge() {}

    // -------------------------------------------------------------------------
    // Hooks from MainActivity
    // -------------------------------------------------------------------------

    /** Hooked at the end of MainActivity.onCreate(Bundle). Never throws. */
    public static void onMainCreate(final Activity activity) {
        try {
            if (activity == null) return;
            appPrefs(activity).edit().putBoolean("show_shortcuts_first", false).apply();
            activity.setTitle("Winlator GreenTech");

            setupDrawer(activity);
            ensureTouchProfile(activity.getApplicationContext(), false);
            ensureGamesDir();
            final TextView statusView = attachHubPanel(activity);
            if (statusView != null) {
                Handler h = new Handler(Looper.getMainLooper());
                h.postDelayed(new PrepareTask(activity, statusView, h), 600);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Hooked at the start of MainActivity.onNavigationItemSelected(MenuItem). */
    public static boolean handleDrawerItem(final Activity activity, MenuItem item) {
        try {
            if (activity == null || item == null) return false;
            int id = item.getItemId();
            if (id == DRAWER_ITEM_ID) {
                activity.runOnUiThread(new Runnable() {
                    @Override public void run() {
                        try {
                            showHubDialog(activity);
                        } catch (Throwable t) {
                            toast(activity, "Не удалось открыть окно помощи GreenTech.");
                        }
                    }
                });
                return true;
            }
            for (int hid : HIDDEN_DRAWER_IDS) {
                if (id == hid) {
                    return true; // consume: block hidden sections
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static void setupDrawer(Activity activity) {
        try {
            View v = activity.findViewById(NAVIGATION_VIEW_RES_ID);
            if (!(v instanceof NavigationView)) return;
            Menu menu = ((NavigationView) v).getMenu();
            if (menu == null) return;

            MenuItem c = menu.findItem(MENU_CONTAINERS);
            if (c != null) {
                c.setVisible(true);
                c.setTitle("Контейнеры (GreenTech)");
            }
            MenuItem ic = menu.findItem(MENU_INPUT_CONTROLS);
            if (ic != null) {
                ic.setVisible(true);
                ic.setTitle("Управление (кнопки GTA)");
            }
            for (int hid : HIDDEN_DRAWER_IDS) {
                MenuItem hi = menu.findItem(hid);
                if (hi != null) hi.setVisible(false);
            }
            MenuItem own = menu.findItem(DRAWER_ITEM_ID);
            if (own == null) own = menu.add(0, DRAWER_ITEM_ID, 9999, "GreenTech: гайд и помощь");
            if (own != null) own.setVisible(true);
        } catch (Throwable ignored) {}
    }

    // -------------------------------------------------------------------------
    // Compact «открыл → играешь» hub panel on MainActivity
    // -------------------------------------------------------------------------

    private static TextView attachHubPanel(Activity activity) {
        try {
            View fc = activity.findViewById(FL_FRAGMENT_CONTAINER_ID);
            if (fc == null) return null;
            ViewParent vp = fc.getParent();
            if (!(vp instanceof LinearLayout)) return null;
            LinearLayout parentLL = (LinearLayout) vp;

            for (int i = 0; i < parentLL.getChildCount(); i++) {
                View ch = parentLL.getChildAt(i);
                if (ch instanceof ViewGroup && "gt_hub_panel".equals(ch.getTag())) {
                    ViewGroup vg = (ViewGroup) ch;
                    if (vg.getChildCount() > 0 && vg.getChildAt(0) instanceof TextView) {
                        return (TextView) vg.getChildAt(0);
                    }
                }
            }

            LinearLayout panel = new LinearLayout(activity);
            panel.setOrientation(LinearLayout.VERTICAL);
            panel.setTag("gt_hub_panel");
            panel.setBackgroundColor(Color.rgb(238, 244, 251));
            int padH = dp(activity, 10);
            panel.setPadding(padH, dp(activity, 6), padH, dp(activity, 6));

            TextView status = new TextView(activity);
            status.setTextSize(12f);
            status.setTextColor(Color.rgb(20, 55, 95));
            status.setSingleLine(true);
            status.setEllipsize(TextUtils.TruncateAt.END);
            status.setText("GreenTech • диск G: = GreenTechGames (вне контейнера)");
            status.setPadding(0, 0, 0, dp(activity, 4));
            panel.addView(status, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

            LinearLayout row = new LinearLayout(activity);
            row.setOrientation(LinearLayout.HORIZONTAL);

            Button bPlay = makeCompactButton(activity, "▶ Играть", true);
            bPlay.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try {
                        onPlayClicked((Activity) v.getContext());
                    } catch (Throwable t) {
                        try { onPlayClicked(findActivity(v)); } catch (Throwable ignored) {}
                    }
                }
            });

            Button bPick = makeCompactButton(activity, "Выбрать .exe", false);
            bPick.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    Activity a = findActivity(v);
                    if (a != null) pickGameExe(a);
                }
            });

            Button bSite = makeCompactButton(activity, "Сайт игры", false);
            bSite.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    Activity a = findActivity(v);
                    if (a != null) openOfficialSite(a);
                }
            });

            row.addView(bPlay, weightedBtnLp(activity));
            row.addView(bPick, weightedBtnLp(activity));
            row.addView(bSite, weightedBtnLp(activity));
            panel.addView(row, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

            LinearLayout.LayoutParams fcLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1.0f);
            fc.setLayoutParams(fcLp);
            int idx = parentLL.indexOfChild(fc);
            if (idx < 0) idx = parentLL.getChildCount();
            parentLL.addView(panel, idx, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
            return status;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Button makeCompactButton(Context ctx, String title, boolean accent) {
        Button b = new Button(ctx);
        b.setText(title);
        b.setAllCaps(false);
        b.setTextSize(12f);
        b.setPadding(dp(ctx, 4), dp(ctx, 2), dp(ctx, 4), dp(ctx, 2));
        if (accent) {
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(dp(ctx, 5));
            gd.setColor(Color.rgb(0, 120, 215)); // Windows 10 blue
            b.setBackgroundDrawable(gd);
            b.setTextColor(Color.WHITE);
        }
        return b;
    }

    private static LinearLayout.LayoutParams weightedBtnLp(Context c) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
            0, dp(c, 42), 1.0f);
        lp.setMargins(dp(c, 3), 0, dp(c, 3), 0);
        return lp;
    }

    private static Activity findActivity(View v) {
        try {
            Context c = v.getContext();
            while (c != null) {
                if (c instanceof Activity) return (Activity) c;
                if (!(c instanceof android.content.ContextWrapper)) break;
                c = ((android.content.ContextWrapper) c).getBaseContext();
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static final class PrepareTask implements Runnable {
        private final java.lang.ref.WeakReference<Activity> actRef;
        private final java.lang.ref.WeakReference<TextView> textRef;
        private final Handler handler;
        private int ticks = 0;
        private boolean triedCreateInRun = false;

        PrepareTask(Activity a, TextView tv, Handler h) {
            this.actRef = new java.lang.ref.WeakReference<>(a);
            this.textRef = new java.lang.ref.WeakReference<>(tv);
            this.handler = h;
        }

        @Override public void run() {
            Activity a = actRef.get();
            TextView tv = textRef.get();
            if (a == null || a.isFinishing() || tv == null) return;
            try {
                ticks++;
                ensureGamesDir();
                boolean rootOk = isRootFsValid(a);
                if (!rootOk) {
                    tv.setText("Подготовка Wine (RootFS): идёт распаковка встроенных файлов… подождите");
                    scheduleNext(ticks < 80);
                    return;
                }
                installWallpaper(a);
                Container gt = findTargetContainer(a);
                String chosen = appPrefs(a).getString(PREF_GAME_EXE, "");
                String chosenInfo = (chosen != null && chosen.length() > 0 && new File(chosen).isFile())
                    ? new File(chosen).getName() : "не выбрана";
                if (gt != null) {
                    ensureContainerDrives(gt);
                    ensureDesktopShortcuts(a, gt);
                    tv.setText("GreenTech готов • G: = GreenTechGames • Игра: " + chosenInfo);
                    tryAutoCreateContainer(a, tv);
                } else {
                    tv.setText("Создаём контейнер GreenTech автоматически (1 раз)…");
                    tryAutoCreateContainer(a, tv);
                }
            } catch (Throwable ignored) {
            }
            scheduleNext(ticks < 40);
        }

        private void scheduleNext(boolean more) {
            if (more) handler.postDelayed(this, 4000L);
        }
    }

    private static void onPlayClicked(Activity activity) {
        ensureGamesDir();
        installWallpaper(activity);

        if (!isRootFsValid(activity)) {
            toast(activity, "Wine (RootFS) ещё распаковывается. Дождитесь окончания установки и нажмите «Играть» ещё раз.");
            return;
        }
        Container c = findTargetContainer(activity);
        if (c == null) {
            toast(activity, "Контейнер GreenTech создаётся автоматически, подождите несколько секунд…");
            tryAutoCreateContainer(activity, null);
            return;
        }

        ensureContainerDrives(c);
        ensureDesktopShortcuts(activity, c);

        String exePath = appPrefs(activity).getString(PREF_GAME_EXE, "");
        boolean exeOk = exePath != null && exePath.startsWith(GAMES_UNIX_DIR + "/")
            && exePath.toLowerCase().endsWith(".exe") && new File(exePath).isFile();

        Intent intent;
        try {
            Class<?> target = Class.forName("com.winlator.XServerDisplayActivity");
            intent = new Intent(activity, target);
        } catch (Throwable t) {
            toast(activity, "Не найден экран запуска Winlator: " + t.getMessage());
            return;
        }
        int cid = containerId(c);
        if (cid <= 0) {
            toast(activity, "Не удалось получить ID контейнера.");
            return;
        }
        intent.putExtra("container_id", cid);

        if (exeOk) {
            // Direct game launch (exec_path unix path -> G:\...\samp.exe via WineUtils.unixToDOSPath).
            // XServerDisplayActivity sets desktopName="nogui" and autoTouchProfile adds GTA buttons.
            intent.putExtra("exec_path", exePath);
            activity.startActivity(intent);
        } else {
            // No game exe selected yet: open FULL Windows 10 shell desktop
            // (container_id only -> desktopName="shell" -> explorer /desktop=shell + wfm.exe).
            toast(activity, "Открываем рабочий стол Win10. Игры лежат на диске G: (папка GreenTechGames). Чтобы ставить игру — кнопка «Сайт игры» и «Выбрать .exe».");
            activity.startActivity(intent);
        }
    }

    private static void pickGameExe(final Activity activity) {
        ensureGamesDir();
        // Use MainActivity.setOpenFileCallback + requestCode 2 (MainActivity.onActivityResult handles code 2 -> openFileCallback(Uri)).
        try {
            MainActivity ma = (MainActivity) activity;
            ma.setOpenFileCallback(new Callback<Uri>() {
                @Override public void call(final Uri uri) {
                    if (uri == null) return;
                    handlePickedExe(activity, uri);
                }
            });
            Intent saf = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            saf.addCategory(Intent.CATEGORY_OPENABLE);
            saf.setType("*/*");
            try {
                saf.putExtra("android.provider.extra.INITIAL_URI",
                    Uri.parse("content://com.android.externalstorage.documents/document/primary%3AGreenTechGames"));
            } catch (Throwable ignored) {}
            activity.startActivityForResult(saf, 2);
        } catch (Throwable t) {
            toast(activity, "Не удалось открыть выбор файла: " + t.getMessage());
        }
    }

    private static void handlePickedExe(final Activity activity, final Uri uri) {
        toast(activity, "Проверяем выбранный .exe и копируем на диск G: при необходимости…");
        new Thread(new Runnable() {
            @Override public void run() {
                try {
                    Context ctx = activity.getApplicationContext();
                    String name = queryDisplayName(ctx, uri);
                    String localPath = resolveUnixPathFromUri(uri);
                    String safeName = sanitizeExeName(name, localPath, uri);

                    // Case A: user picked a file that is ALREADY inside G:\ (/storage/emulated/0/GreenTechGames).
                    if (localPath != null) {
                        File lf = new File(localPath);
                        if (lf.isFile()) {
                            String canon = lf.getCanonicalPath();
                            if (canon.startsWith(GAMES_UNIX_DIR + "/")) {
                                appPrefs(ctx).edit().putString(PREF_GAME_EXE, canon).apply();
                                final String msg = "Выбрана игра на диске G::\n" + new File(canon).getName() + "\nНажмите «▶ Играть» для запуска.";
                                postToast(activity, msg);
                                return;
                            }
                        }
                    }

                    // Case B: copy into G:\ (/storage/emulated/0/GreenTechGames) so game/installer lives OUTSIDE container.
                    File gdir = new File(GAMES_UNIX_DIR);
                    if (!gdir.isDirectory()) gdir.mkdirs();
                    File dst = new File(gdir, safeName);
                    File tmp = new File(gdir, safeName + ".gt_tmp");

                    InputStream in = null;
                    OutputStream out = null;
                    try {
                        if (localPath != null && new File(localPath).isFile()) {
                            in = new FileInputStream(localPath);
                        } else {
                            in = ctx.getContentResolver().openInputStream(uri);
                        }
                        if (in == null) throw new java.io.IOException("Пустой поток файла");
                        out = new FileOutputStream(tmp);
                        byte[] buf = new byte[65536];
                        int n;
                        while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
                        out.flush();
                    } finally {
                        try { if (in != null) in.close(); } catch (Throwable ignored) {}
                        try { if (out != null) out.close(); } catch (Throwable ignored) {}
                    }
                    if (dst.exists() && !dst.delete()) {
                        // If cannot delete existing, rename tmp to unique name
                    }
                    if (!tmp.renameTo(dst)) {
                        // Fallback: copy tmp to dst directly
                        FileInputStream fi = new FileInputStream(tmp);
                        FileOutputStream fo = new FileOutputStream(dst);
                        try {
                            byte[] buf = new byte[65536];
                            int n;
                            while ((n = fi.read(buf)) != -1) fo.write(buf, 0, n);
                        } finally {
                            try { fi.close(); } catch (Throwable ignored) {}
                            try { fo.close(); } catch (Throwable ignored) {}
                            tmp.delete();
                        }
                    }
                    String path = dst.getCanonicalPath();
                    appPrefs(ctx).edit().putString(PREF_GAME_EXE, path).apply();
                    postToast(activity, "Файл на диске G:: GreenTechGames/" + dst.getName() +
                        "\nУстановщики ставьте В папку на диске G: (не на C:!). Запуск — «▶ Играть».");
                } catch (Throwable t) {
                    postToast(activity, "Не удалось получить файл: " + t.getMessage() +
                        "\nМожно запустить .exe прямо в Wine с диска D: («Загрузки»).");
                }
            }
        }).start();
    }

    private static String queryDisplayName(Context ctx, Uri uri) {
        Cursor c = null;
        try {
            c = ctx.getContentResolver().query(uri, new String[] { "_display_name" }, null, null, null);
            if (c != null && c.moveToFirst()) {
                return c.getString(0);
            }
        } catch (Throwable ignored) {
        } finally {
            try { if (c != null) c.close(); } catch (Throwable ignored) {}
        }
        return null;
    }

    private static String resolveUnixPathFromUri(Uri uri) {
        try {
            String seg = uri.getLastPathSegment();
            if (seg == null) return null;
            int colon = seg.indexOf(':');
            if (colon >= 0) {
                String vol = seg.substring(0, colon);
                String rel = seg.substring(colon + 1);
                if ("primary".equalsIgnoreCase(vol)) {
                    return "/storage/emulated/0/" + rel;
                }
            }
            return null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String sanitizeExeName(String displayName, String localPath, Uri uri) {
        String n = displayName;
        if (n == null || n.length() == 0) {
            if (localPath != null) n = new File(localPath).getName();
        }
        if (n == null || n.length() == 0) {
            String seg = uri.getLastPathSegment();
            if (seg != null) {
                int sl = seg.lastIndexOf('/');
                if (sl >= 0) seg = seg.substring(sl + 1);
                n = seg;
            }
        }
        if (n == null || n.length() == 0) n = "GreenTechGame.exe";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n.length(); i++) {
            char ch = n.charAt(i);
            if (Character.isLetterOrDigit(ch) || ch == '.' || ch == '_' || ch == '-' || ch == ' ') sb.append(ch);
            else sb.append('_');
        }
        String s = sb.toString().trim();
        while (s.startsWith(".")) s = s.substring(1);
        if (s.length() == 0) s = "GreenTechGame.exe";
        if (!s.toLowerCase().endsWith(".exe")) s = s + ".exe";
        return s;
    }

    // -------------------------------------------------------------------------
    // Single auto-created container «GreenTech»
    // -------------------------------------------------------------------------

    private static void tryAutoCreateContainer(final Activity activity, final TextView statusView) {
        if (sCreatingContainer) return;
        final SharedPreferences prefs = appPrefs(activity);

        Container existing = findNamedContainer(activity, CONTAINER_NAME);
        if (existing != null) {
            ensureContainerDrives(existing);
            if (!prefs.getBoolean(PREF_AUTOCREATE_DONE, false)) {
                prefs.edit().putBoolean(PREF_AUTOCREATE_DONE, true).apply();
            }
            return;
        }
        if (prefs.getBoolean(PREF_AUTOCREATE_DONE, false)) return;
        if (!isRootFsValid(activity)) return;

        sCreatingContainer = true;
        prefs.edit().putBoolean(PREF_AUTOCREATE_DONE, true).apply();

        try {
            ContainerManager cm = new ContainerManager(activity);
            JSONObject j = new JSONObject();
            j.put("name", CONTAINER_NAME);
            j.put("screenSize", "854x480"); // low resolution helps weak Mali-G52 keep FPS
            j.put("graphicsDriver", "vortek"); // universal Vortek works on Mali (Turnip is ONLY for Adreno)
            j.put("dxwrapper", "dxvk");
            j.put("dxwrapperConfig", "version=1.10.3"); // exact offline asset dxvk-1.10.3.tzst
            j.put("graphicsDriverConfig", "");
            j.put("audioDriver", "alsa");
            j.put("box64Preset", "PERFORMANCE");
            j.put("showFPS", Boolean.FALSE);
            j.put("startupSelection", Integer.valueOf(0)); // 0 = Normal (all services, good for games/launchers)
            j.put("wincomponents", DEFAULT_WINCOMP);
            j.put("envVars", DEFAULT_ENV);
            j.put("drives", buildDrivesString()); // D: Download, E: app storage, G: /storage/emulated/0/GreenTechGames
            j.put("desktopTheme", DESKTOP_THEME); // Win10 Light + wallpaper image + blue accent

            // Do NOT pass wineVersion -> default main Wine + local assets/container_pattern.tzst, no extra Wine downloads.
            // Do NOT prefill extraData "desktopTheme" -> XServerDisplayActivity applies theme + wallpaper once on first start.
            cm.createContainerAsync(j, new Callback<Container>() {
                @Override public void call(Container result) {
                    sCreatingContainer = false;
                    try {
                        ensureGamesDir();
                        installWallpaper(activity);
                        if (result != null) {
                            ensureContainerDrives(result);
                            ensureDesktopShortcuts(activity, result);
                            prefs.edit().putBoolean(PREF_AUTOCREATE_DONE, true).apply();
                            refreshContainersFragment(activity);
                        } else {
                            prefs.edit().putBoolean(PREF_AUTOCREATE_DONE, false).apply();
                            toast(activity, "Не удалось создать контейнер автоматически (проверьте свободное место во внутренней памяти).");
                        }
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable t) {
            sCreatingContainer = false;
            prefs.edit().putBoolean(PREF_AUTOCREATE_DONE, false).apply();
        }
    }

    /**
     * Builds Container.drives string.
     * Verified format for drivesIterator: pairs concatenated directly WITHOUT ':' between path end and next letter:
     * "D:<pathDownload>E:<pathStorage>G:<pathGames>" -> letters at (indexOf(':') - 1).
     */
    private static String buildDrivesString() {
        String downloads;
        try {
            downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getPath();
        } catch (Throwable t) {
            downloads = "/storage/emulated/0/Download";
        }
        return "D:" + downloads + "E:" + "/data/data/com.greentech.winlator/storage" + "G:" + GAMES_UNIX_DIR;
    }

    private static void ensureContainerDrives(Container c) {
        try {
            String d = c.getDrives();
            if (d == null || !d.contains("G:") || !d.contains(GAMES_UNIX_DIR)) {
                c.setDrives(buildDrivesString());
                c.saveData();
            }
        } catch (Throwable ignored) {}
    }

    private static Container findTargetContainer(Context ctx) {
        Container c = findNamedContainer(ctx, CONTAINER_NAME);
        if (c != null) return c;
        try {
            ArrayList<Container> list = new ContainerManager(ctx).getContainers();
            if (list != null && !list.isEmpty()) return list.get(0);
        } catch (Throwable ignored) {}
        return null;
    }

    private static Container findNamedContainer(Context ctx, String name) {
        try {
            ArrayList<Container> list = new ContainerManager(ctx).getContainers();
            if (list != null) {
                for (int i = 0; i < list.size(); i++) {
                    Container c = list.get(i);
                    if (c != null && name.equals(c.getName())) return c;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static int containerId(Container c) {
        try {
            Field f = c.getClass().getDeclaredField("id");
            f.setAccessible(true);
            return f.getInt(c);
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static void refreshContainersFragment(final Activity activity) {
        try {
            activity.runOnUiThread(new Runnable() {
                @Override public void run() {
                    try {
                        Object fm = activity.getClass().getMethod("getSupportFragmentManager").invoke(activity);
                        Object frag = fm.getClass().getMethod("findFragmentById", int.class)
                            .invoke(fm, FL_FRAGMENT_CONTAINER_ID);
                        if (frag != null && "ContainersFragment".equals(frag.getClass().getSimpleName())) {
                            Class<?> cf = Class.forName("com.winlator.ContainersFragment");
                            Object fresh = cf.getDeclaredConstructor().newInstance();
                            Method m = activity.getClass().getMethod("showFragment", Class.forName("androidx.fragment.app.Fragment"));
                            m.invoke(activity, fresh);
                        }
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void ensureGamesDir() {
        try {
            File f = new File(GAMES_UNIX_DIR);
            if (!f.isDirectory()) f.mkdirs();
        } catch (Throwable ignored) {}
    }

    // Desktop shortcuts on the real Win10 shell desktop (C:/users/xuser/Desktop -> <rootDir>/.wine/drive_c/users/xuser/Desktop).
    // Written via Winlator's own MSLink.createFile, exactly like WineStartMenuCreator does.
    private static String sLastDesktopLinkKey = null;

    private static void ensureDesktopShortcuts(Context ctx, Container c) {
        try {
            if (ctx == null || c == null || c.getRootDir() == null) return;
            File desktopDir = new File(c.getRootDir(), ".wine/drive_c/users/xuser/Desktop");
            String chosen = appPrefs(ctx).getString(PREF_GAME_EXE, "");
            boolean exeOk = chosen != null && chosen.startsWith(GAMES_UNIX_DIR + "/")
                && chosen.toLowerCase().endsWith(".exe") && new File(chosen).isFile();

            File baseLink = new File(desktopDir, "GreenTech Games.lnk");
            File gameLink = new File(desktopDir, "GreenTech RP.lnk");
            String key = desktopDir.getAbsolutePath() + "|" + (exeOk ? chosen : "");
            if (key.equals(sLastDesktopLinkKey) && baseLink.isFile() && (exeOk == gameLink.isFile())) return;

            if (!desktopDir.isDirectory()) desktopDir.mkdirs();
            // 1) Shortcut to Winlator File Manager (wfm.exe is bundled in rootfs_patches.tzst at C:\windows\wfm.exe);
            //    inside it drive G: (GreenTechGames) is always visible.
            writeWinShortcut(baseLink, "C:/windows/wfm.exe");

            // 2) Shortcut directly to the chosen game / installer on drive G: (on the Windows desktop).
            if (exeOk) {
                String rel = chosen.substring(GAMES_UNIX_DIR.length() + 1).replace('\\', '/');
                writeWinShortcut(gameLink, "G:/" + rel);
            } else if (gameLink.isFile()) {
                gameLink.delete();
            }
            sLastDesktopLinkKey = key;
        } catch (Throwable ignored) {
        }
    }

    private static void writeWinShortcut(File outFile, String targetPathSlash) throws Exception {
        Class<?> linkInfoCls = Class.forName("com.winlator.win32.MSLink$LinkInfo");
        Object info = linkInfoCls.getDeclaredConstructor().newInstance();
        Field fTarget = linkInfoCls.getField("targetPath");
        Field fArgs = linkInfoCls.getField("arguments");
        Field fIcon = linkInfoCls.getField("iconLocation");
        Field fIconIdx = linkInfoCls.getField("iconIndex");
        fTarget.set(info, targetPathSlash);
        fArgs.set(info, "");
        fIcon.set(info, targetPathSlash);
        fIconIdx.setInt(info, 0);
        Class<?> msLinkCls = Class.forName("com.winlator.win32.MSLink");
        Method mCreate = msLinkCls.getMethod("createFile", linkInfoCls, File.class);
        mCreate.invoke(null, info, outFile);
    }

    // -------------------------------------------------------------------------
    // Wallpaper & Win10 theme (static image, applied once by WineThemeManager — zero FPS cost)
    // -------------------------------------------------------------------------

    private static boolean isRootFsValid(Context ctx) {
        try {
            RootFS r = RootFS.find(ctx);
            return r != null && r.isValid() && r.getRootDir() != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Hooked before WineThemeManager.apply in XServerDisplayActivity and called from MainActivity tick. */
    public static void installWallpaper(Context context) {
        try {
            if (context == null) return;
            RootFS r = RootFS.find(context);
            if (r == null) return;
            File rootDir = r.getRootDir();
            if (rootDir == null) return;

            File configDir = new File(rootDir, "home/xuser/.config");
            File cacheDir = new File(rootDir, "home/xuser/.cache");
            if (!configDir.isDirectory()) configDir.mkdirs();
            if (!cacheDir.isDirectory()) cacheDir.mkdirs();

            File dst = new File(configDir, "user-wallpaper.png");
            if (dst.isFile() && dst.length() > 10000) return;
            copyAssetToFile(context.getApplicationContext(), WALLPAPER_ASSET, dst);
        } catch (Throwable ignored) {
        }
    }

    // -------------------------------------------------------------------------
    // ContainerDetailFragment simplification (code-only, BTConfirm NEVER hidden)
    // -------------------------------------------------------------------------

    public static void simplifyContainerScreen(final View root) {
        try {
            if (root == null) return;
            applyContainerScreenSimplification(root);
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override public void run() {
                    try { applyContainerScreenSimplification(root); } catch (Throwable ignored) {}
                }
            }, 300);
        } catch (Throwable ignored) {}
    }

    private static void applyContainerScreenSimplification(View root) {
        // BTConfirm (0x7f09000d) is a FloatingActionButton directly in the root FrameLayout — never touched.
        View etName = root.findViewById(0x7f090050);
        if (etName == null) return;
        ViewParent vp = etName.getParent();
        if (!(vp instanceof ViewGroup)) return;
        ViewGroup form = (ViewGroup) vp;

        // Keep ETName visible so the container name stays editable & CDF saving never sees a hidden name.
        etName.setVisibility(View.VISIBLE);

        // Hide other form rows/pages (GONE keeps Spinners/EditTexts/tags/CPU lists in hierarchy so saving works!)
        for (int i = 0; i < form.getChildCount(); i++) {
            View ch = form.getChildAt(i);
            if (ch != etName && !"gt_summary_card".equals(ch.getTag())) {
                ch.setVisibility(View.GONE);
            }
        }

        LinearLayout card = null;
        for (int i = 0; i < form.getChildCount(); i++) {
            View ch = form.getChildAt(i);
            if ("gt_summary_card".equals(ch.getTag()) && ch instanceof LinearLayout) {
                card = (LinearLayout) ch;
                break;
            }
        }
        if (card == null) {
            final View formRoot = root;
            card = new LinearLayout(root.getContext());
            card.setTag("gt_summary_card");
            card.setOrientation(LinearLayout.VERTICAL);
            card.setBackgroundColor(Color.rgb(238, 244, 251));
            int p = dp(root.getContext(), 14);
            card.setPadding(p, p, p, p);

            TextView t1 = new TextView(root.getContext());
            t1.setText("Готовые настройки GreenTech\nДля слабого телефона уже выбраны: разрешение 854×480, DXVK 1.10.3 (из памяти телефона, без скачиваний), высокий приоритет CPU и пресет Box64 «PERFORMANCE».\nИгру устанавливайте на диск G: (папка GreenTechGames) — она хранится вне контейнера и не удалится при его пересоздании. Диск C: удаляется вместе с контейнером!");
            t1.setTextSize(13.5f);
            t1.setTextColor(Color.rgb(25, 45, 70));
            LinearLayout.LayoutParams t1lp = new LinearLayout.LayoutParams(-1, -2);
            t1lp.setMargins(0, 0, 0, dp(root.getContext(), 10));
            card.addView(t1, t1lp);

            TextView t2 = new TextView(root.getContext());
            t2.setText("Выберите драйвер под ваш процессор и нажмите ✔ внизу справа, чтобы сохранить:");
            t2.setTextSize(12.5f);
            t2.setTextColor(Color.rgb(60, 80, 100));
            card.addView(t2, new LinearLayout.LayoutParams(-1, -2));

            LinearLayout btnRow = new LinearLayout(root.getContext());
            btnRow.setOrientation(LinearLayout.HORIZONTAL);
            Button bMali = makeCompactButton(root.getContext(), "Mali / слабый (Vortek)", false);
            Button bAdreno = makeCompactButton(root.getContext(), "Adreno (Turnip)", false);

            bMali.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    selectGraphicsDriver(formRoot, 1); // graphics_driver_entries[1] = Vortek (Universal)
                    selectDXWrapper(formRoot, 1);      // dxwrapper_entries[1] = DXVK
                    toast(v.getContext(), "Выбран Vortek (для Mali и универсальных GPU). Нажмите ✔ внизу, чтобы сохранить!");
                }
            });
            bAdreno.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    selectGraphicsDriver(formRoot, 0); // graphics_driver_entries[0] = Turnip (Adreno)
                    selectDXWrapper(formRoot, 1);
                    toast(v.getContext(), "Turnip работает ТОЛЬКО на Qualcomm Adreno! На Mali не выбирайте. Нажмите ✔ для сохранения.");
                }
            });

            LinearLayout.LayoutParams lpB = new LinearLayout.LayoutParams(0, dp(root.getContext(), 44), 1f);
            lpB.setMargins(0, dp(root.getContext(), 8), dp(root.getContext(), 6), 0);
            LinearLayout.LayoutParams lpB2 = new LinearLayout.LayoutParams(0, dp(root.getContext(), 44), 1f);
            lpB2.setMargins(dp(root.getContext(), 6), dp(root.getContext(), 8), 0, 0);
            btnRow.addView(bMali, lpB);
            btnRow.addView(bAdreno, lpB2);
            card.addView(btnRow, new LinearLayout.LayoutParams(-1, -2));

            int cardIdx = form.indexOfChild(etName) + 1;
            if (cardIdx < 0) cardIdx = 0;
            form.addView(card, cardIdx, new LinearLayout.LayoutParams(-1, -2));
        }
        card.setVisibility(View.VISIBLE);
    }

    private static void selectGraphicsDriver(View root, int position) {
        try {
            View v = root.findViewById(0x7f0900a5); // SGraphicsDriver Spinner
            if (v instanceof Spinner) ((Spinner) v).setSelection(position, true);
        } catch (Throwable ignored) {}
    }

    private static void selectDXWrapper(View root, int position) {
        try {
            View v = root.findViewById(0x7f09009f); // SDXWrapper Spinner (0=WineD3D, 1=DXVK)
            if (v instanceof Spinner) ((Spinner) v).setSelection(position, true);
        } catch (Throwable ignored) {}
    }

    public static void simplifyInputControlsMenu(Menu menu) {
        try {
            if (menu == null) return;
            MenuItem m = menu.findItem(MENU_DOWNLOAD_INPUT_PROFILES);
            if (m != null) m.setVisible(false);
        } catch (Throwable ignored) {}
    }

    // -------------------------------------------------------------------------
    // Touch profile auto-hook (hooked in XServerDisplayActivity) + built-in controls-4.icp
    // -------------------------------------------------------------------------

    public static ControlsProfile autoTouchProfile(Context context) {
        try {
            if (context == null) return null;
            if (context instanceof Activity) {
                Intent in = ((Activity) context).getIntent();
                // Show GTA touch buttons automatically only for direct game launch (exec_path);
                // keep full Windows 10 desktop clean so mouse/Start Menu/taskbar work unobstructed.
                if (in != null) {
                    if (in.getBooleanExtra("edit_input_controls", false)) return null;
                    if (!in.hasExtra("exec_path")) return null;
                }
            }
            Context app = context.getApplicationContext();
            if (!appPrefs(app).getBoolean(PREF_TOUCH_AUTO, true)) return null;
            if (!ensureTouchProfile(app, false)) return null;
            File f = new File(touchProfileDir(app), "controls-4.icp");
            return InputControlsManager.loadProfile(app, f);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static SharedPreferences appPrefs(Context ctx) {
        return PreferenceManager.getDefaultSharedPreferences(ctx.getApplicationContext());
    }

    private static File touchProfileDir(Context ctx) {
        File dir = new File(ctx.getFilesDir(), "profiles");
        if (!dir.isDirectory()) dir.mkdirs();
        return dir;
    }

    private static boolean ensureTouchProfile(Context ctx, boolean overwrite) {
        try {
            File dst = new File(touchProfileDir(ctx), "controls-4.icp");
            if (!overwrite && dst.isFile() && dst.length() > 200) return true;
            copyAssetToFile(ctx.getApplicationContext(), "inputcontrols/profiles/controls-4.icp", dst);
            return dst.isFile() && dst.length() > 200;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void copyAssetToFile(Context ctx, String assetName, File dst) throws Exception {
        InputStream in = ctx.getAssets().open(assetName);
        try {
            File parent = dst.getParentFile();
            if (parent != null && !parent.isDirectory()) parent.mkdirs();
            FileOutputStream out = new FileOutputStream(dst);
            try {
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
                out.flush();
            } finally {
                out.close();
            }
        } finally {
            in.close();
        }
    }

    // -------------------------------------------------------------------------
    // Guide / help dialog (honest, Russian, clear paths)
    // -------------------------------------------------------------------------

    private static void openOfficialSite(Activity activity) {
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(SITE_URL));
            activity.startActivity(intent);
        } catch (ActivityNotFoundException e) {
            toast(activity, "Браузер не найден. Откройте вручную: " + SITE_URL);
        } catch (Throwable t) {
            toast(activity, "Не удалось открыть браузер. Адрес: " + SITE_URL);
        }
    }

    private static void showHubDialog(final Activity activity) {
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        int p = dp(activity, 16);
        box.setPadding(p, dp(activity, 6), p, dp(activity, 6));

        String text =
            "КАК ОТКРЫТЬ ИГРАТЬ (коротко):\n\n" +
            "1) Игра в APK НЕ входит. Скачивайте клиент ТОЛЬКО с официального сайта:\n" + SITE_URL + "\n" +
            "   (кнопка «Сайт игры» сверху или в конце этого окна).\n\n" +
            "2) Нажмите «Выбрать .exe» и укажите скачанный установщик (файл .exe). Если он в «Загрузках» — в окне выбора файла нажмите меню (≡) слева и выберите «Загрузки / Download».\n" +
            "   Мы автоматически кладём выбранный файл в папку /storage/emulated/0/GreenTechGames — это диск G: в Wine.\n\n" +
            "3) ВАЖНО: ПАПКА G: (/storage/emulated/0/GreenTechGames) НАХОДИТСЯ ВНЕ КОНТЕЙНЕРА! Удаление или пересоздание контейнера (и даже удаление приложения) НЕ стирают папку GreenTechGames.\n" +
            "   НАОБОРОТ: диск C: лежит ВНУТРИ контейнера и СТИРАЕТСЯ при удалении контейнера! Поэтому при установке игры выбирайте путь НА ДИСКЕ G: (например G:\\Game).\n\n" +
            "4) Если выбрали установщик через «Выбрать .exe» — кнопка «▶ Играть» сразу запустит его. После установки игры на диск G: ещё раз нажмите «Выбрать .exe» и укажите уже установленный файл игры (например samp.exe / запускатор) внутри папки GreenTechGames — тогда «▶ Играть» открывает игру напрямую.\n\n" +
            "5) Если нажать на карточку «GreenTech» в списке контейнеров (или «▶ Играть», когда игра ещё не выбрана) — откроется ПОЛНЫЙ РАБОЧИЙ СТОЛ WINDOWS 10 (синие обои Win10, Пуск, панель задач, «Мой компьютер»). Там же есть «Пуск» → «Мой компьютер» для файлов на дисках.\n\n" +
            "ПРО ВИДЕОДРАЙВЕР И FPS (честно):\n" +
            "• На телефонах с графикой Mali (Mali-G52 и др.) используется Vortek (Universal) — оставьте его.\n" +
            "• Turnip ставьте ТОЛЬКО на Snapdragon с графикой Adreno (кнопка «Adreno (Turnip)» в настройках контейнера). На Mali Turnip НЕ работает!\n" +
            "• DXVK 1.10.3, Box64 0.3.4 и компоненты Windows вшиты в APK (папка assets) и ставятся офлайн, без скачиваний.\n" +
            "• FPS зависит от требований самого клиента игры и слабости Mali-G52 — конкретное число кадров НЕ гарантируется. Вся сборка снижает разрешение (854×480) и лишние эффекты, но чудес от слабого железа ждать не стоит.\n" +
            "• Эта сборка НЕ содержит читов и НЕ обходит античит; допуск эмулируемого клиента на сервер зависит от правил проекта.";

        TextView tv = new TextView(activity);
        tv.setText(text);
        tv.setTextSize(13f);
        tv.setTextColor(Color.rgb(30, 40, 50));
        tv.setPadding(0, 0, 0, dp(activity, 10));
        box.addView(tv);

        Button bToggleTouch = makeDialogButton(activity);
        boolean auto = appPrefs(activity).getBoolean(PREF_TOUCH_AUTO, true);
        bToggleTouch.setText("Автопоказ кнопок GTA при запуске игры: " + (auto ? "ВКЛ" : "ВЫКЛ"));
        bToggleTouch.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                SharedPreferences sp = appPrefs(activity);
                boolean next = !sp.getBoolean(PREF_TOUCH_AUTO, true);
                sp.edit().putBoolean(PREF_TOUCH_AUTO, next).apply();
                ((Button) v).setText("Автопоказ кнопок GTA при запуске игры: " + (next ? "ВКЛ" : "ВЫКЛ"));
            }
        });
        box.addView(bToggleTouch);

        Button bSite = makeDialogButton(activity);
        bSite.setText("Открыть официальный сайт greentech-rp.com");
        bSite.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { openOfficialSite(activity); }
        });
        box.addView(bSite);

        ScrollView sv = new ScrollView(activity);
        sv.addView(box);
        new AlertDialog.Builder(activity)
            .setTitle("Winlator GreenTech — гайд и помощь")
            .setView(sv)
            .setNegativeButton("Закрыть", null)
            .show();
    }

    private static Button makeDialogButton(Activity a) {
        Button b = new Button(a);
        b.setAllCaps(false);
        b.setTextSize(13.5f);
        return b;
    }

    // -------------------------------------------------------------------------
    // Small utils
    // -------------------------------------------------------------------------

    private static void postToast(final Activity a, final String text) {
        try {
            a.runOnUiThread(new Runnable() {
                @Override public void run() {
                    toast(a, text);
                }
            });
        } catch (Throwable ignored) {
            toast(a, text);
        }
    }

    private static void toast(Context ctx, String text) {
        try {
            Toast.makeText(ctx.getApplicationContext(), text, Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {}
    }

    private static int dp(Context ctx, int val) {
        return (int) (val * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }
}
