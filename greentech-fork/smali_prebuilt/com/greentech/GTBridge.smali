.class public final Lcom/greentech/GTBridge;
.super Ljava/lang/Object;
.source "GTBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/greentech/GTBridge$PresetRunner;
    }
.end annotation


# static fields
.field private static final DEFAULT_ENV:Ljava/lang/String; = "ZINK_DESCRIPTORS=lazy ZINK_DEBUG=compact MESA_SHADER_CACHE_DISABLE=false MESA_SHADER_CACHE_MAX_SIZE=512MB mesa_glthread=true WINEESYNC=1 TU_DEBUG=sysmem,noconform"

.field private static final DEFAULT_WINCOMP:Ljava/lang/String; = "direct3d=1,directsound=1,directmusic=1,directshow=0,directplay=0,xaudio=1,vcrun2005=0,vcrun2010=1,wmdecoder=1"

.field public static final DRAWER_ITEM_ID:I = 0x4e495401

.field private static final GT_DRIVE_PATH:Ljava/lang/String; = "/data/data/com.greentech.winlator/storage"

.field public static final NAVIGATION_VIEW_RES_ID:I = 0x7f090082

.field public static final PREF_GT_GROUP:Ljava/lang/String; = "greentech"

.field public static final PREF_PRESETS_DONE:Ljava/lang/String; = "gt_presets_done"

.field public static final PREF_TOUCH_AUTO:Ljava/lang/String; = "gt_touch_auto"

.field public static final PREF_WELCOME_SHOWN:Ljava/lang/String; = "gt_welcome_v1_shown"

.field public static final SITE_URL:Ljava/lang/String; = "https://greentech-rp.com/"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->showWelcomeDialog(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;)V
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->showHubDialog(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1000(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .registers 4

    .line 48
    invoke-static {p0, p1, p2, p3}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 48
    invoke-static {p0, p1, p2, p3, p4}, Lcom/greentech/GTBridge;->buildPresetJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 48
    invoke-static {p0, p1}, Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;)V
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->openOfficialSite(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;)V
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->confirmCreatePresets(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;)V
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->showQuickGuide(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Z)Z
    .registers 2

    .line 48
    invoke-static {p0, p1}, Lcom/greentech/GTBridge;->ensureTouchProfile(Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Landroid/app/Activity;)V
    .registers 1

    .line 48
    invoke-static {p0}, Lcom/greentech/GTBridge;->showHonestFpsInfo(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$900(Landroid/content/Context;I)I
    .registers 2

    .line 48
    invoke-static {p0, p1}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method private static addDrawerItem(Landroid/app/Activity;)V
    .registers 5

    .line 95
    const v0, 0x7f090082

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 96
    instance-of v0, p0, Lcom/google/android/material/navigation/NavigationView;

    if-eqz v0, :cond_24

    .line 97
    check-cast p0, Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p0

    .line 98
    if-eqz p0, :cond_24

    const v0, 0x4e495401    # 8.444314E8f

    invoke-interface {p0, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    if-nez v1, :cond_24

    .line 99
    const/16 v1, 0x270f

    const-string v2, "GreenTech: \u041f\u0440\u0435\u0441\u0435\u0442\u044b \u0438 \u0433\u0430\u0439\u0434"

    const/4 v3, 0x0

    invoke-interface {p0, v3, v0, v1, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 102
    :cond_24
    return-void
.end method

.method private static appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 1

    .line 124
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroidx/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static buildPresetJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 8

    .line 383
    const-string v0, ""

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 385
    :try_start_7
    const-string v2, "name"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 386
    const-string p0, "screenSize"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 387
    const-string p0, "graphicsDriver"

    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 388
    const-string p0, "dxwrapper"

    invoke-virtual {v1, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 389
    const-string p0, "dxwrapperConfig"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 390
    const-string p0, "graphicsDriverConfig"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 391
    const-string p0, "audioDriver"

    const-string p1, "alsa"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 392
    const-string p0, "box64Preset"

    invoke-virtual {v1, p0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 393
    const-string p0, "showFPS"

    const/4 p1, 0x1

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 394
    const-string p0, "startupSelection"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 395
    const-string p0, "wincomponents"

    const-string p1, "direct3d=1,directsound=1,directmusic=1,directshow=0,directplay=0,xaudio=1,vcrun2005=0,vcrun2010=1,wmdecoder=1"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 396
    const-string p0, "envVars"

    const-string p1, "ZINK_DESCRIPTORS=lazy ZINK_DEBUG=compact MESA_SHADER_CACHE_DISABLE=false MESA_SHADER_CACHE_MAX_SIZE=512MB mesa_glthread=true WINEESYNC=1 TU_DEBUG=sysmem,noconform"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4a
    .catchall {:try_start_7 .. :try_end_4a} :catchall_4b

    goto :goto_4c

    .line 398
    :catchall_4b
    move-exception p0

    :goto_4c
    nop

    .line 399
    return-object v1
.end method

.method private static confirmCreatePresets(Landroid/app/Activity;)V
    .registers 5

    .line 349
    nop

    .line 351
    const/4 v0, 0x0

    :try_start_2
    invoke-static {p0}, Lcom/winlator/xenvironment/RootFS;->find(Landroid/content/Context;)Lcom/winlator/xenvironment/RootFS;

    move-result-object v1

    .line 352
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lcom/winlator/xenvironment/RootFS;->isValid()Z

    move-result v1
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_12

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    move v1, v0

    .line 353
    :goto_11
    goto :goto_14

    :catchall_12
    move-exception v1

    move v1, v0

    .line 355
    :goto_14
    if-nez v1, :cond_2e

    .line 356
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 357
    const-string v2, "Wine-\u043e\u043a\u0440\u0443\u0436\u0435\u043d\u0438\u0435 (rootfs) \u0435\u0449\u0451 \u041d\u0415 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e.\n\n\u041f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435, \u043f\u043e\u043a\u0430 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u0442\u0441\u044f \u043f\u0435\u0440\u0432\u0430\u044f \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 Winlator (\u043f\u043e\u043b\u043e\u0441\u0430 \u00ab\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0445 \u0444\u0430\u0439\u043b\u043e\u0432...\u00bb), \u043f\u0440\u0438 \u043d\u0435\u043e\u0431\u0445\u043e\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435, \u0434\u0430\u0439\u0442\u0435 \u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d\u043d\u044b\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u043d\u0430 \u0434\u043e\u0441\u0442\u0443\u043f \u043a \u043f\u0430\u043c\u044f\u0442\u0438 \u0438 \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0441\u044e\u0434\u0430."

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v2, v3, v0}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 360
    const-string v0, "\u041f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 Wine"

    const-string v2, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-static {p0, v0, v1, v2}, Lcom/greentech/GTBridge;->showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 361
    return-void

    .line 364
    :cond_2e
    nop

    .line 371
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 372
    const/high16 v2, 0x41580000    # 13.5f

    const-string v3, "\u0411\u0443\u0434\u0443\u0442 \u0441\u043e\u0437\u0434\u0430\u043d\u044b 3 \u0433\u043e\u0442\u043e\u0432\u044b\u0445 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0430\u043f\u043a\u0438 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u043e\u0432 Winlator (\u0440\u0430\u0437\u0434\u0435\u043b \u00ab\u041a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u044b\u00bb):\n\n1) \u00abGT \u041c\u0430\u043a\u0441 FPS (854x480)\u00bb \u2014 854x480, Vortek (\u0443\u043d\u0438\u0432\u0435\u0440\u0441\u0430\u043b\u044c\u043d\u044b\u0439), DXVK, \u043f\u0440\u0435\u0441\u0435\u0442 Box64 PERFORMANCE, \u043f\u043e\u043a\u0430\u0437 FPS.\n2) \u00abGT \u0411\u0430\u043b\u0430\u043d\u0441 (960x544)\u00bb \u2014 960x544, Vortek, DXVK, Box64 PERFORMANCE, \u043f\u043e\u043a\u0430\u0437 FPS.\n3) \u00abGT Adreno Turnip (960x544)\u00bb \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u043e\u0432 \u0441 \u0433\u0440\u0430\u0444\u0438\u043a\u043e\u0439 Qualcomm Adreno (Snapdragon)! \u041d\u0430 Mali \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c Vortek.\n\n\u041f\u0440\u0435\u0441\u0435\u0442\u044b \u0441 \u0442\u0430\u043a\u0438\u043c\u0438 \u0438\u043c\u0435\u043d\u0430\u043c\u0438, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0423\u0416\u0415 \u0435\u0441\u0442\u044c, \u0431\u0443\u0434\u0443\u0442 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u044b \u2014 \u0434\u0443\u0431\u043b\u0435\u0439 \u043d\u0435 \u0431\u0443\u0434\u0435\u0442.\n\n\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u043d\u0435 \u043c\u0435\u043d\u0435\u0435 ~2 \u0413\u0411 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430 \u0432\u043e \u0412\u041d\u0423\u0422\u0420\u0415\u041d\u041d\u0415\u0419 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0438 \u0435\u0449\u0451 \u043c\u0435\u0441\u0442\u043e \u043f\u043e\u0434 \u0441\u0430\u043c\u0443 \u0438\u0433\u0440\u0443 \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 (\u0438\u0433\u0440\u0430 \u043e\u0431\u044b\u0447\u043d\u043e \u0437\u0430\u043d\u0438\u043c\u0430\u0435\u0442 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0413\u0411).\n\n\u0421\u043e\u0437\u0434\u0430\u0451\u043c?"

    invoke-static {p0, v3, v2, v0}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    new-instance v0, Lcom/greentech/GTBridge$13;

    invoke-direct {v0, p0}, Lcom/greentech/GTBridge$13;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0440\u0435\u0441\u0435\u0442\u044b \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-static {p0, v2, v0}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    const-string v0, "\u0421\u043e\u0437\u0434\u0430\u043d\u0438\u0435 \u043f\u0440\u0435\u0441\u0435\u0442\u043e\u0432"

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-static {p0, v0, v1, v2}, Lcom/greentech/GTBridge;->showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 380
    return-void
.end method

.method private static copyAssetToFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 138
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 140
    :try_start_8
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_2e

    .line 142
    const/16 p2, 0x2000

    :try_start_f
    new-array p2, p2, [B

    .line 144
    :goto_11
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_11

    .line 145
    :cond_1d
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_29

    .line 147
    :try_start_20
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_2e

    .line 148
    nop

    .line 150
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 151
    nop

    .line 152
    return-void

    .line 147
    :catchall_29
    move-exception p2

    :try_start_2a
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    throw p2
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_2e

    .line 150
    :catchall_2e
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    throw p1
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 199
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static ensureTouchProfile(Landroid/content/Context;Z)Z
    .registers 9

    .line 156
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/greentech/GTBridge;->touchProfileDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const-string v3, "controls-4.icp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    const/4 v2, 0x1

    const-wide/16 v3, 0xc8

    if-nez p1, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-lez p1, :cond_20

    return v2

    .line 158
    :cond_20
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "inputcontrols/profiles/controls-4.icp"

    invoke-static {p0, p1, v1}, Lcom/greentech/GTBridge;->copyAssetToFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 159
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_38

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p0
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_39

    cmp-long p0, p0, v3

    if-lez p0, :cond_38

    move v0, v2

    :cond_38
    return v0

    .line 160
    :catchall_39
    move-exception p0

    .line 161
    return v0
.end method

.method public static handleDrawerItem(Landroid/app/Activity;Landroid/view/MenuItem;)Z
    .registers 3

    .line 107
    if-eqz p1, :cond_16

    :try_start_2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x4e495401    # 8.444314E8f

    if-ne p1, v0, :cond_16

    .line 108
    new-instance p1, Lcom/greentech/GTBridge$2;

    invoke-direct {p1, p0}, Lcom/greentech/GTBridge$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_13
    .catchall {:try_start_2 .. :try_end_13} :catchall_15

    .line 117
    const/4 p0, 0x1

    return p0

    .line 119
    :catchall_15
    move-exception p0

    :cond_16
    nop

    .line 120
    const/4 p0, 0x0

    return p0
.end method

.method private static makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .registers 5

    .line 186
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 188
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 189
    const/high16 p1, 0x41680000    # 14.5f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 190
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 193
    const/4 p2, 0x5

    invoke-static {p0, p2}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 194
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    return-object v0
.end method

.method private static makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .registers 5

    .line 177
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 178
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 180
    if-eqz p3, :cond_12

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 181
    :cond_12
    const/4 p1, 0x4

    invoke-static {p0, p1}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result p1

    const/4 p2, 0x6

    invoke-static {p0, p2}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 182
    return-object v0
.end method

.method public static onMainCreate(Landroid/app/Activity;)V
    .registers 6

    .line 67
    const-string v0, "gt_welcome_v1_shown"

    if-nez p0, :cond_5

    return-void

    .line 68
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/greentech/GTBridge;->ensureTouchProfile(Landroid/content/Context;Z)Z

    .line 69
    invoke-static {p0}, Lcom/greentech/GTBridge;->addDrawerItem(Landroid/app/Activity;)V

    .line 70
    const-string v1, "greentech"

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 71
    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_4f

    .line 72
    if-nez v3, :cond_4e

    .line 73
    nop

    .line 75
    const/4 v3, 0x1

    :try_start_1e
    invoke-static {p0}, Lcom/winlator/xenvironment/RootFS;->find(Landroid/content/Context;)Lcom/winlator/xenvironment/RootFS;

    move-result-object v4

    .line 76
    if-eqz v4, :cond_2d

    invoke-virtual {v4}, Lcom/winlator/xenvironment/RootFS;->isValid()Z

    move-result v4
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_2c

    if-eqz v4, :cond_2d

    move v2, v3

    goto :goto_2d

    .line 77
    :catchall_2c
    move-exception v4

    :cond_2d
    :goto_2d
    nop

    .line 78
    if-eqz v2, :cond_4e

    .line 79
    :try_start_30
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 80
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/greentech/GTBridge$1;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$1;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4e
    .catchall {:try_start_30 .. :try_end_4e} :catchall_4f

    .line 91
    :cond_4e
    goto :goto_50

    .line 89
    :catchall_4f
    move-exception p0

    .line 92
    :goto_50
    return-void
.end method

.method private static openOfficialSite(Landroid/app/Activity;)V
    .registers 4

    .line 167
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://greentech-rp.com/"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 168
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_10
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_10} :catch_18
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    goto :goto_1e

    .line 171
    :catchall_11
    move-exception v0

    .line 172
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0431\u0440\u0430\u0443\u0437\u0435\u0440. \u0410\u0434\u0440\u0435\u0441: https://greentech-rp.com/"

    invoke-static {p0, v0}, Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1f

    .line 169
    :catch_18
    move-exception v0

    .line 170
    const-string v0, "\u0411\u0440\u0430\u0443\u0437\u0435\u0440 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0432\u0440\u0443\u0447\u043d\u0443\u044e: https://greentech-rp.com/"

    invoke-static {p0, v0}, Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 173
    :goto_1e
    nop

    .line 174
    :goto_1f
    return-void
.end method

.method private static showHonestFpsInfo(Landroid/app/Activity;)V
    .registers 5

    .line 327
    nop

    .line 342
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 343
    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x0

    const-string v3, "\u0427\u0435\u0441\u0442\u043d\u044b\u0435 \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u044f \u2014 \u0431\u0435\u0437 \u0440\u043e\u0437\u043e\u0432\u044b\u0445 \u043e\u0447\u043a\u043e\u0432:\n\n1. \u0427\u0442\u043e \u0432\u043e\u043e\u0431\u0449\u0435 \u0437\u0430 GreenTech\n\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0439 GreenTech 3.0 \u2014 \u044d\u0442\u043e \u0438\u0433\u0440\u0430/\u043a\u043b\u0438\u0435\u043d\u0442 \u0434\u043b\u044f \u041f\u041a \u043f\u043e\u0434 Windows 10/11 64-bit \u0441 DirectX 11. \u041c\u0438\u043d\u0438\u043c\u0430\u043b\u044c\u043d\u044b\u0435 \u0442\u0440\u0435\u0431\u043e\u0432\u0430\u043d\u0438\u044f \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0430 \u2014 \u043f\u043e\u0440\u044f\u0434\u043a\u0430 8 \u0413\u0411 \u041e\u0417\u0423 \u0438 \u0432\u0438\u0434\u0435\u043e\u043a\u0430\u0440\u0442\u0430 \u0443\u0440\u043e\u0432\u043d\u044f GTX 1050 Ti / RX 570 (\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e \u0431\u043e\u043b\u044c\u0448\u0435), \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0440 x86_64. \u0412 APK \u0437\u0434\u0435\u0441\u044c \u041d\u0415\u0422 \u0441\u0430\u043c\u043e\u0439 \u0438\u0433\u0440\u044b GreenTech \u2014 \u0437\u0434\u0435\u0441\u044c \u0441\u0440\u0435\u0434\u0430 Winlator \u0434\u043b\u044f \u0437\u0430\u043f\u0443\u0441\u043a\u0430 x86-Windows \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c \u0432\u043d\u0443\u0442\u0440\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430.\n\n2. \u041f\u043e\u0447\u0435\u043c\u0443 \u043d\u0430 \u0441\u043b\u0430\u0431\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 FPS \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u043c\u0430\u043b\u0435\u043d\u044c\u043a\u0438\u043c\n\u0422\u0435\u043b\u0435\u0444\u043e\u043d \u043d\u0430 ARM64 \u043d\u0435 \u0438\u043c\u0435\u0435\u0442 x86-\u044f\u0434\u0440\u0430 \u0438 1050 Ti. \u0412\u043d\u0443\u0442\u0440\u0438 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0446\u0435\u043f\u043e\u0447\u043a\u0430: \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430 x86/AMD64 -> \u0442\u0440\u0430\u043d\u0441\u043b\u044f\u0442\u043e\u0440 \u0438\u043d\u0441\u0442\u0440\u0443\u043a\u0446\u0438\u0439 Box64/Box32 -> Windows API \u0432 Wine -> DirectX 9/10/11 \u0447\u0435\u0440\u0435\u0437 DXVK \u0438\u043b\u0438 WineD3D -> OpenGL/Vulkan (Vortek/Zink \u0438\u043b\u0438 Turnip) -> \u0434\u0440\u0430\u0439\u0432\u0435\u0440 GPU Android. \u041d\u0430 \u043a\u0430\u0436\u0434\u043e\u043c \u0448\u0430\u0433\u0435 \u0442\u0440\u0430\u0442\u0438\u0442\u0441\u044f \u0447\u0430\u0441\u0442\u044c \u043f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u0438, \u0430 \u043e\u0431\u044a\u0451\u043c \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 (3\u20136 \u0413\u0411) \u0441\u0438\u043b\u044c\u043d\u043e \u043c\u0435\u043d\u044c\u0448\u0435 8 \u0413\u0411, \u0434\u0430\u0436\u0435 \u0435\u0441\u043b\u0438 \u0441\u0430\u043c\u0430 \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u043f\u043e\u0434\u043e\u0439\u0442\u0438 \u043f\u043e \u0440\u0430\u0437\u043c\u0435\u0440\u0443.\n\n3. \u041f\u043e \u0442\u0438\u043f\u0430\u043c \u0447\u0438\u043f\u043e\u0432:\n\u2022 Mali-G52 \u0438 \u0441\u043b\u0430\u0431\u0430\u044f \u0433\u0440\u0430\u0444\u0438\u043a\u0430 \u0443 Helio G70 / G80 / G85 (\u0430 \u0442\u0430\u043a\u0436\u0435 \u0441\u0442\u0430\u0440\u044b\u0435 MediaTek): \u044d\u0442\u043e 64-\u0431\u0438\u0442\u043d\u044b\u0439 CPU (arm64-v8a), \u0437\u043d\u0430\u0447\u0438\u0442 \u0441\u0430\u043c APK \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0441\u044f \u0438 Wine \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f, \u041d\u041e \u0434\u043b\u044f \u0442\u044f\u0436\u0451\u043b\u043e\u0433\u043e \u043a\u043b\u0438\u0435\u043d\u0442\u0430 \u0443\u0440\u043e\u0432\u043d\u044f \u0441\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u044b\u0445 RP-\u0438\u0433\u0440 \u043f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043c\u0430\u043b\u0430. \u0412\u043e\u0437\u043c\u043e\u0436\u043d\u044b \u043e\u0434\u043d\u043e\u0437\u043d\u0430\u0447\u043d\u044b\u0435 \u0444\u0440\u0438\u0437\u044b, \u043d\u0438\u0437\u043a\u0438\u0435 FPS (\u0447\u0430\u0441\u0442\u043e \u043e\u0434\u043d\u043e\u0437\u043d\u0430\u0447\u043d\u043e\u0435 \u0447\u0438\u0441\u043b\u043e \u043a\u0430\u0434\u0440\u043e\u0432 \u0438\u043b\u0438 \u0441\u043b\u0430\u0439\u0434-\u0448\u043e\u0443 \u043d\u0430 \u0441\u043b\u043e\u0436\u043d\u044b\u0445 \u0441\u0446\u0435\u043d\u0430\u0445), \u0434\u043e\u043b\u0433\u0430\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0430 \u043f\u0430\u043c\u044f\u0442\u0438. \u041d\u0438 \u043e\u0434\u043d\u0430 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430 \u043d\u0435 \u043f\u0440\u0435\u0432\u0440\u0430\u0442\u0438\u0442 Mali-G52 \u0432 GTX 1050 Ti.\n\u2022 \u0421\u0442\u0430\u0440\u044b\u0435 Snapdragon, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u041d\u0415 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442 ARM64 (32-bit, ARMv7 \u2014 \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 \u043b\u0438\u043d\u0435\u0439\u043a\u0430 32-\u0431\u0438\u0442\u043d\u044b\u0445 Snapdragon 600/400 \u043f\u0435\u0440\u0432\u044b\u0445 \u043b\u0435\u0442, \u0430 \u0442\u0430\u043a\u0436\u0435 \u0442\u0430\u043a\u0438\u0435 2013-\u0433\u043e \u0433\u043e\u0434\u0430 \u0447\u0438\u043f\u044b, \u043a\u0430\u043a Snapdragon 600 APQ8064): \u041d\u0415 \u043f\u043e\u0434\u043e\u0439\u0434\u0443\u0442 \u0432\u043e\u043e\u0431\u0449\u0435. \u042d\u0442\u0430 \u0441\u0431\u043e\u0440\u043a\u0430 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u043e\u0434 \u0430\u0440\u0445\u0438\u0442\u0435\u043a\u0442\u0443\u0440\u0443 arm64-v8a \u0438 minSdk Android 8.0 (API 26), 32-\u0431\u0438\u0442\u043d\u044b\u0439 ARM \u0438 Android 4.x \u0437\u0434\u0435\u0441\u044c \u0444\u0438\u0437\u0438\u0447\u0435\u0441\u043a\u0438 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u0442\u044f\u0442\u0441\u044f. \u041d\u0435 \u043f\u0443\u0442\u0430\u0439\u0442\u0435 \u0438\u0441\u0442\u043e\u0440\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u0438\u043c\u044f \u00abSnapdragon 600\u00bb \u0441 \u0441\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u044b\u043c Snapdragon 660/665/680!\n\u2022 Snapdragon 660 / 665 / 680 (64-\u0431\u0438\u0442, arm64-v8a, Adreno 512 / 610): \u0430\u0440\u0445\u0438\u0442\u0435\u043a\u0442\u0443\u0440\u043d\u043e \u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0442 \u0438 \u043d\u0430\u043c\u043d\u043e\u0433\u043e \u0438\u043d\u0442\u0435\u0440\u0435\u0441\u043d\u0435\u0435 \u0434\u043b\u044f \u0442\u0430\u043a\u043e\u0439 \u044d\u043c\u0443\u043b\u044f\u0446\u0438\u0438. \u041f\u0440\u0438 \u044d\u0442\u043e\u043c \u0443 SD680 \u0434\u043e\u0432\u043e\u043b\u044c\u043d\u043e \u0441\u043b\u0430\u0431\u044b\u0439 Adreno 610 \u0438 \u0447\u0430\u0441\u0442\u043e 4 \u0413\u0411 \u041e\u0417\u0423 \u2014 \u00ab\u0438\u0433\u0440\u0430\u0431\u0435\u043b\u044c\u043d\u044b\u0439\u00bb \u0432\u044b\u0441\u043e\u043a\u0438\u0439 FPS \u0433\u0430\u0440\u0430\u043d\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043d\u0435\u043b\u044c\u0437\u044f, \u043c\u043d\u043e\u0433\u043e\u0435 \u0437\u0430\u0432\u0438\u0441\u0438\u0442 \u043e\u0442 \u043a\u043e\u043d\u043a\u0440\u0435\u0442\u043d\u043e\u0433\u043e \u043a\u043b\u0438\u0435\u043d\u0442\u0430 \u0438\u0433\u0440\u044b, \u0435\u0433\u043e \u0442\u0440\u0435\u0431\u043e\u0432\u0430\u043d\u0438\u0439 \u0438 \u0437\u0430\u043f\u043e\u043b\u043d\u0435\u043d\u043d\u043e\u0441\u0442\u0438 \u0441\u0435\u0440\u0432\u0435\u0440\u0430.\n\n4. \u0414\u043e\u043f\u0443\u0441\u043a \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440 omp \u043d\u0435 \u0433\u0430\u0440\u0430\u043d\u0442\u0438\u0440\u043e\u0432\u0430\u043d\n\u041f\u0440\u043e\u0435\u043a\u0442 GreenTech \u0440\u0430\u0441\u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u044f\u0435\u0442 Windows-\u043a\u043b\u0438\u0435\u043d\u0442 \u0438 \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u0443\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u0442 \u0441\u0435\u0440\u0432\u0435\u0440/\u043b\u0430\u0443\u043d\u0447\u0435\u0440 (\u0441\u0435\u0440\u0432\u0435\u0440\u044b omp / CRMP). \u0417\u0430\u043f\u0443\u0441\u043a \u0447\u0435\u0440\u0435\u0437 \u044d\u043c\u0443\u043b\u044f\u0442\u043e\u0440 (Wine) \u041d\u0415 \u0433\u0430\u0440\u0430\u043d\u0442\u0438\u0440\u0443\u0435\u0442, \u0447\u0442\u043e \u043a\u043b\u0438\u0435\u043d\u0442 \u0441\u043c\u043e\u0436\u0435\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u044c\u0441\u044f, \u043f\u0440\u043e\u0439\u0442\u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443 \u0446\u0435\u043b\u043e\u0441\u0442\u043d\u043e\u0441\u0442\u0438 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u043b\u0438 \u0431\u0443\u0434\u0435\u0442 \u0440\u0430\u0437\u0440\u0435\u0448\u0451\u043d \u0430\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u0435\u0439 \u0441\u0435\u0440\u0432\u0435\u0440\u0430. \u042d\u0442\u0430 \u0441\u0431\u043e\u0440\u043a\u0430 \u041d\u0415 \u0434\u0435\u043b\u0430\u0435\u0442 \u043e\u0431\u0445\u043e\u0434\u043e\u0432 \u0430\u043d\u0442\u0438\u0447\u0438\u0442\u0430 \u0438 \u0437\u0430\u0449\u0438\u0442 \u2014 \u0442\u0430\u043a\u0438\u0435 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f \u043f\u0440\u0438\u0432\u0435\u043b\u0438 \u0431\u044b \u043a \u0431\u0430\u043d\u0443 \u0438 \u043d\u0430\u0440\u0443\u0448\u0435\u043d\u0438\u044e \u043f\u0440\u0430\u0432\u0438\u043b \u043f\u0440\u043e\u0435\u043a\u0442\u0430. \u0412\u0441\u0451, \u0447\u0442\u043e \u0434\u0435\u043b\u0430\u0435\u0442 \u0444\u043e\u0440\u043a \u2014 \u0440\u0443\u0441\u0441\u043a\u0438\u0439 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441 Winlator 10, \u043f\u0440\u0435\u0441\u0435\u0442\u044b \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u043e\u0432 \u0438 \u0442\u0430\u0447-\u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043f\u043e\u0434 GTA / CRMP.\n\n5. \u0411\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u043e\u0441\u0442\u044c\n\u041a\u0430\u0447\u0430\u0439\u0442\u0435 \u043a\u043b\u0438\u0435\u043d\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0441 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0441\u0430\u0439\u0442\u0430: https://greentech-rp.com/\n\u041b\u0435\u0432\u044b\u0435 \u00ab\u043c\u043e\u0431\u0438\u043b\u044c\u043d\u044b\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u044b GreenTech\u00bb \u0438 \u00ab\u0441\u0431\u043e\u0440\u043a\u0438 \u043f\u043e\u0434 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u00bb \u0438\u0437 \u0440\u0435\u043a\u043b\u0430\u043c\u044b/\u043c\u0435\u0441\u0441\u0435\u043d\u0434\u0436\u0435\u0440\u043e\u0432 \u0447\u0430\u0441\u0442\u043e \u0441\u043e\u0434\u0435\u0440\u0436\u0430\u0442 \u0441\u0442\u0438\u043b\u043b\u0435\u0440\u044b \u0434\u043b\u044f \u0443\u0433\u043e\u043d\u0430 \u0441\u0435\u0441\u0441\u0438\u0439 \u0438 \u043f\u0430\u0440\u043e\u043b\u0435\u0439. \u041c\u044b \u043d\u0435 \u0441\u0432\u044f\u0437\u0430\u043d\u044b \u0441 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0430\u043c\u0438 \u0438\u0433\u0440\u044b; \u044d\u0442\u043e \u0444\u0430\u043d\u0430\u0442\u0441\u043a\u0430\u044f \u043e\u0431\u043e\u043b\u043e\u0447\u043a\u0430 \u043f\u043e\u0432\u0435\u0440\u0445 \u043e\u0442\u043a\u0440\u044b\u0442\u043e\u0433\u043e \u044d\u043c\u0443\u043b\u044f\u0442\u043e\u0440\u0430."

    invoke-static {p0, v3, v1, v2}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 344
    nop

    .line 345
    const-string v1, "\u0427\u0435\u0441\u0442\u043d\u043e \u043f\u0440\u043e FPS \u0438 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c"

    const-string v2, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-static {p0, v1, v0, v2}, Lcom/greentech/GTBridge;->showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 346
    return-void
.end method

.method private static showHubDialog(Landroid/app/Activity;)V
    .registers 7

    .line 242
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 243
    nop

    .line 245
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_8
    invoke-static {p0}, Lcom/winlator/xenvironment/RootFS;->find(Landroid/content/Context;)Lcom/winlator/xenvironment/RootFS;

    move-result-object v3

    .line 246
    if-eqz v3, :cond_16

    invoke-virtual {v3}, Lcom/winlator/xenvironment/RootFS;->isValid()Z

    move-result v3
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_18

    if-eqz v3, :cond_16

    move v3, v1

    goto :goto_17

    :cond_16
    move v3, v2

    .line 247
    :goto_17
    goto :goto_1a

    :catchall_18
    move-exception v3

    move v3, v2

    .line 249
    :goto_1a
    invoke-static {p0}, Lcom/greentech/GTBridge;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "gt_touch_auto"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 250
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0421\u0442\u0430\u0442\u0443\u0441 Wine-\u043e\u043a\u0440\u0443\u0436\u0435\u043d\u0438\u044f (rootfs): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_34

    const-string v3, "\u0413\u041e\u0422\u041e\u0412\u041e"

    goto :goto_36

    :cond_34
    const-string v3, "\u0415\u0429\u0401 \u0423\u0421\u0422\u0410\u041d\u0410\u0412\u041b\u0418\u0412\u0410\u0415\u0422\u0421\u042f / \u043d\u0435 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u0430\u043d\u043e"

    :goto_36
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u0410\u0432\u0442\u043e\u043f\u043e\u043a\u0430\u0437 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u00abGTA / CRMP\u00bb: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v1, :cond_45

    const-string v4, "\u0412\u041a\u041b\u042e\u0427\u0415\u041d"

    goto :goto_47

    :cond_45
    const-string v4, "\u0412\u042b\u041a\u041b\u042e\u0427\u0415\u041d"

    :goto_47
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0443\u0436\u0435 \u0432\u0441\u0442\u0440\u043e\u0435\u043d \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0438 \u043a\u043e\u043f\u0438\u0440\u0443\u0435\u0442\u0441\u044f \u0432 \u043f\u0430\u043f\u043a\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u0439 \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 253
    const/high16 v4, 0x41580000    # 13.5f

    invoke-static {p0, v3, v4, v2}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    new-instance v2, Lcom/greentech/GTBridge$6;

    invoke-direct {v2, p0}, Lcom/greentech/GTBridge$6;-><init>(Landroid/app/Activity;)V

    const-string v3, "1. \u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443: \u043e\u0442\u043a\u0440\u044b\u0442\u044c https://greentech-rp.com/"

    invoke-static {p0, v3, v2}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    new-instance v2, Lcom/greentech/GTBridge$7;

    invoke-direct {v2, p0}, Lcom/greentech/GTBridge$7;-><init>(Landroid/app/Activity;)V

    const-string v3, "2. \u0421\u043e\u0437\u0434\u0430\u0442\u044c 3 \u043f\u0440\u0435\u0441\u0435\u0442\u0430 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u043e\u0432 \u043f\u043e\u0434 FPS"

    invoke-static {p0, v3, v2}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    new-instance v2, Lcom/greentech/GTBridge$8;

    invoke-direct {v2, p0}, Lcom/greentech/GTBridge$8;-><init>(Landroid/app/Activity;)V

    const-string v3, "3. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c / \u0441\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u00abGTA / CRMP\u00bb"

    invoke-static {p0, v3, v2}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    nop

    .line 270
    if-eqz v1, :cond_8e

    const-string v2, "\u0410\u0432\u0442\u043e\u043f\u043e\u043a\u0430\u0437 \u00abGTA / CRMP\u00bb \u0441\u0435\u0439\u0447\u0430\u0441: \u0412\u041a\u041b (\u043d\u0430\u0436\u0430\u0442\u044c \u0434\u043b\u044f \u0412\u042b\u041a\u041b)"

    goto :goto_90

    :cond_8e
    const-string v2, "\u0410\u0432\u0442\u043e\u043f\u043e\u043a\u0430\u0437 \u00abGTA / CRMP\u00bb \u0441\u0435\u0439\u0447\u0430\u0441: \u0412\u042b\u041a\u041b (\u043d\u0430\u0436\u0430\u0442\u044c \u0434\u043b\u044f \u0412\u041a\u041b)"

    :goto_90
    new-instance v3, Lcom/greentech/GTBridge$9;

    invoke-direct {v3, p0, v1}, Lcom/greentech/GTBridge$9;-><init>(Landroid/app/Activity;Z)V

    invoke-static {p0, v2, v3}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    new-instance v1, Lcom/greentech/GTBridge$10;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$10;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0428\u043f\u0430\u0440\u0433\u0430\u043b\u043a\u0430: \u0441\u043a\u0430\u0447\u0430\u0442\u044c, \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c, \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c, \u043a\u043b\u0430\u0432\u0438\u0430\u0442\u0443\u0440\u0430"

    invoke-static {p0, v2, v1}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    new-instance v1, Lcom/greentech/GTBridge$11;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$11;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0427\u0435\u0441\u0442\u043d\u043e \u043f\u0440\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b, \u0447\u0438\u043f\u044b \u0438 FPS (\u0432\u0430\u0436\u043d\u043e \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c)"

    invoke-static {p0, v2, v1}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    const-string v1, "GreenTech: \u041f\u0440\u0435\u0441\u0435\u0442\u044b \u0438 \u0433\u0430\u0439\u0434"

    const-string v2, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {p0, v1, v0, v2}, Lcom/greentech/GTBridge;->showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 283
    return-void
.end method

.method private static showQuickGuide(Landroid/app/Activity;)V
    .registers 5

    .line 286
    nop

    .line 317
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 318
    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x0

    const-string v3, "\u0428\u0410\u0413 1. \u0414\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 Wine\n\u041f\u0440\u0438 \u043f\u0435\u0440\u0432\u043e\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 Winlator \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u0435\u0442 Wine \u0438\u0437 \u0432\u0441\u0442\u0440\u043e\u0435\u043d\u043d\u043e\u0433\u043e \u0430\u0440\u0445\u0438\u0432\u0430 (\u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0434\u043b\u044f \u044d\u0442\u043e\u0433\u043e \u043d\u0435 \u043d\u0443\u0436\u0435\u043d). \u0414\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f \u043f\u043e\u043b\u043e\u0441\u044b \u00ab\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0445 \u0444\u0430\u0439\u043b\u043e\u0432\u00bb.\n\n\u0428\u0410\u0413 2. \u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a \u0422\u041e\u041b\u042c\u041a\u041e \u0441 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0441\u0430\u0439\u0442\u0430\n\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0431\u0440\u0430\u0443\u0437\u0435\u0440 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438 \u0437\u0430\u0439\u0434\u0438\u0442\u0435 \u0441\u0442\u0440\u043e\u0433\u043e \u043d\u0430:\nhttps://greentech-rp.com/\n\u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a (\u0444\u0430\u0439\u043b .exe / \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430) \u0447\u0435\u0440\u0435\u0437 \u0431\u0440\u0430\u0443\u0437\u0435\u0440. \u041d\u0435 \u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u00ab\u043c\u043e\u0434\u044b \u043a\u043b\u0438\u0435\u043d\u0442\u0430\u00bb \u0438 \u0440\u0435\u043f\u0430\u043a\u0438 \u0441 Telegram-\u0431\u043e\u0442\u043e\u0432, \u044e\u0442\u0443\u0431-\u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u0432 \u0438 \u0441\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u043e\u0431\u043c\u0435\u043d\u043d\u0438\u043a\u043e\u0432 \u2014 \u044d\u0442\u043e \u043a\u043b\u0430\u0441\u0441\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u043f\u043e\u0434\u0445\u0432\u0430\u0442\u0438\u0442\u044c \u0441\u0442\u0438\u043b\u043b\u0435\u0440.\n\n\u0428\u0410\u0413 3. \u0413\u0434\u0435 \u0438\u0441\u043a\u0430\u0442\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0439 \u0444\u0430\u0439\u043b \u0432\u043d\u0443\u0442\u0440\u0438 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430\n\u0414\u0438\u0441\u043a D: \u0432 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430\u0445 GreenTech \u0443\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u043d\u0430 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u0443\u044e \u043f\u0430\u043f\u043a\u0443 \u00ab\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438\u00bb \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 (/storage/emulated/0/Download), \u043a\u0443\u0434\u0430 \u0431\u0440\u0430\u0443\u0437\u0435\u0440 \u0441\u043a\u043b\u0430\u0434\u044b\u0432\u0430\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0435 \u0444\u0430\u0439\u043b\u044b!\n\u0414\u0438\u0441\u043a C: \u2014 \u044d\u0442\u043e \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u0434\u0438\u0441\u043a Wine \u0432\u043d\u0443\u0442\u0440\u0438 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430. \u041b\u0443\u0447\u0448\u0435 \u0443\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0442\u044c \u0438\u0433\u0440\u0443 \u043d\u0430 \u0434\u0438\u0441\u043a C: (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 C:\\Games\\...) \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0430\u043f\u043a\u0438 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430.\n\u0414\u0438\u0441\u043a E: \u2014 \u043f\u0430\u043f\u043a\u0430 /data/data/com.greentech.winlator/storage (\u0432\u043d\u0443\u0442\u0440\u0435\u043d\u043d\u044f\u044f \u043f\u0430\u043c\u044f\u0442\u044c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f). \u0415\u0441\u043b\u0438 \u0431\u0440\u0430\u0443\u0437\u0435\u0440 \u043d\u0435 \u0441\u043a\u0430\u0447\u0430\u043b \u0444\u0430\u0439\u043b \u0432 \u00ab\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438\u00bb (\u0438\u043b\u0438 \u043f\u0430\u043f\u043a\u0430 D: \u043f\u0443\u0441\u0442\u0430), \u043c\u043e\u0436\u043d\u043e \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u0447\u0435\u0440\u0435\u0437 \u043c\u0435\u043d\u044e \u0434\u0438\u0441\u043a\u043e\u0432 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 (\u043a\u043d\u043e\u043f\u043a\u0430 \u0432\u044b\u0431\u043e\u0440\u0430 \u043f\u0430\u043f\u043a\u0438 \u0441 \u0434\u043e\u0441\u0442\u0443\u043f\u043e\u043c \u0447\u0435\u0440\u0435\u0437 Android SAF) \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a \u0447\u0435\u0440\u0435\u0437 \u0444\u0430\u0439\u043b\u043e\u0432\u044b\u0439 \u043c\u0435\u043d\u0435\u0434\u0436\u0435\u0440 Winlator (\u0440\u0430\u0437\u0434\u0435\u043b \u00ab\u0424\u0430\u0439\u043b\u044b\u00bb/\u043f\u0430\u043f\u043a\u0430 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430).\n\n\u0428\u0410\u0413 4. \u041a\u0430\u043a \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a .exe\n\u0412\u0430\u0440\u0438\u0430\u043d\u0442 \u0410 (\u0447\u0435\u0440\u0435\u0437 \u0433\u043e\u0442\u043e\u0432\u044b\u0439 \u043f\u0440\u0435\u0441\u0435\u0442):\n\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u00ab\u041a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u044b\u00bb -> \u0434\u043e\u043b\u0433\u0438\u0439 \u0442\u0430\u043f \u043f\u043e \u043d\u0443\u0436\u043d\u043e\u043c\u0443 \u043f\u0440\u0435\u0441\u0435\u0442\u0443 (\u0438\u043b\u0438 \u043a\u043d\u043e\u043f\u043a\u0430 \u0437\u0430\u043f\u0443\u0441\u043a\u0430) -> \u00ab\u0420\u0430\u0431\u043e\u0447\u0438\u0439 \u0441\u0442\u043e\u043b\u00bb / \u00ab\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c .exe\u00bb (\u043a\u043d\u043e\u043f\u043a\u0430 Run/\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432 \u043c\u0435\u043d\u044e \u0440\u0430\u0431\u043e\u0447\u0435\u0433\u043e \u0441\u0442\u043e\u043b\u0430 XServerDisplayActivity -> \u00ab\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c\u00bb / \u00abRun\u00bb -> \u0414\u0438\u0441\u043a D: -> \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0439 .exe).\n\u0412\u0430\u0440\u0438\u0430\u043d\u0442 \u0411 (\u0447\u0435\u0440\u0435\u0437 \u00ab\u041d\u043e\u0432\u044b\u0439 \u044f\u0440\u043b\u044b\u043a\u00bb / \u043c\u0435\u043d\u0435\u0434\u0436\u0435\u0440 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430):\n\u0412 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0417\u0430\u043f\u0443\u0441\u043a\u00bb / \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440 \u0438 \u0447\u0435\u0440\u0435\u0437 \u043c\u0435\u043d\u044e \u00ab...\u00bb (\u0438\u043b\u0438 \u0448\u0442\u043e\u0440\u043a\u0443 \u0441\u043b\u0435\u0432\u0430) \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c\u00bb (Run) \u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0443\u0442\u044c \u043d\u0430 \u0434\u0438\u0441\u043a\u0435 D:, \u043b\u0438\u0431\u043e \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0440\u043e\u0432\u043e\u0434\u043d\u0438\u043a/\u0440\u0430\u0431\u043e\u0447\u0438\u0439 \u0441\u0442\u043e\u043b \u0438 \u0434\u0432\u0430\u0436\u0434\u044b \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c .exe \u043d\u0430 \u0434\u0438\u0441\u043a\u0435 D:.\n\n\u0421\u043e\u0432\u0435\u0442: \u043d\u0430 \u0432\u0440\u0435\u043c\u044f \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 setup.exe \u0443\u0434\u043e\u0431\u043d\u0435\u0435 \u0438\u043c\u0435\u0442\u044c \u043e\u0431\u044b\u0447\u043d\u0443\u044e \u043c\u044b\u0448\u044c. \u0421\u0432\u0430\u0439\u043f \u043f\u043e \u043f\u0443\u0441\u0442\u043e\u043c\u0443 \u043c\u0435\u0441\u0442\u0443 \u044d\u043a\u0440\u0430\u043d\u0430 \u0434\u0432\u0438\u0433\u0430\u0435\u0442 \u043a\u0443\u0440\u0441\u043e\u0440 \u043c\u044b\u0448\u0438 (TouchpadView), \u043a\u043e\u0440\u043e\u0442\u043a\u0438\u0439 \u0442\u0430\u043f \u043e\u0434\u043d\u0438\u043c \u043f\u0430\u043b\u044c\u0446\u0435\u043c = \u043b\u0435\u0432\u0430\u044f \u043a\u043d\u043e\u043f\u043a\u0430 \u043c\u044b\u0448\u0438 (\u0432 \u0437\u0430\u0432\u0438\u0441\u0438\u043c\u043e\u0441\u0442\u0438 \u043e\u0442 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u00ab\u0412\u0432\u043e\u0434 \u043c\u044b\u0448\u0438\u00bb). \u0415\u0441\u043b\u0438 \u043a\u043d\u043e\u043f\u043a\u0438 GTA \u043c\u0435\u0448\u0430\u044e\u0442 \u043f\u0440\u0438 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0435 \u2014 \u0432 \u0431\u043e\u043a\u043e\u0432\u043e\u0439 \u0448\u0442\u043e\u0440\u043a\u0435 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043d\u043e\u0433\u043e \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 (\u2261 \u0441\u043b\u0435\u0432\u0430 \u0441\u0432\u0435\u0440\u0445\u0443) \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0432\u0432\u043e\u0434\u043e\u043c\u00bb (Input Controls) \u0438 \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u0441\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 (\u0438\u043b\u0438 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0438\u0445 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u044c). \u0414\u043b\u044f \u0432\u0432\u043e\u0434\u0430 \u0442\u0435\u043a\u0441\u0442\u0430 (\u043b\u043e\u0433\u0438\u043d/\u043f\u0430\u0440\u043e\u043b\u044c) \u0432 \u0448\u0442\u043e\u0440\u043a\u0435 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 \u0435\u0441\u0442\u044c \u0432\u044b\u0437\u043e\u0432 \u044d\u043a\u0440\u0430\u043d\u043d\u043e\u0439 \u043a\u043b\u0430\u0432\u0438\u0430\u0442\u0443\u0440\u044b.\n\n\u0428\u0410\u0413 5. \u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u00abGTA / CRMP\u00bb\n\u041f\u0440\u0438 \u043e\u0431\u044b\u0447\u043d\u043e\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u00abGTA / CRMP\u00bb \u0432\u043a\u043b\u044e\u0447\u0430\u0435\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 (\u043f\u043e\u043a\u0430 \u0432\u043a\u043b\u044e\u0447\u0451\u043d \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u044c \u0430\u0432\u0442\u043e\u043f\u043e\u043a\u0430\u0437\u0430 \u0432 \u043c\u0435\u043d\u044e GreenTech). \u0412\u0440\u0443\u0447\u043d\u0443\u044e \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0432 \u0448\u0442\u043e\u0440\u043a\u0435 \u0438\u0433\u0440\u044b: \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0432\u0432\u043e\u0434\u043e\u043c\u00bb -> \u00ab\u041f\u0440\u043e\u0444\u0438\u043b\u044c\u00bb -> \u00abGTA / CRMP\u00bb. \u041f\u0440\u043e\u0444\u0438\u043b\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0432 /data/data/com.greentech.winlator/files/profiles/controls-4.icp.\n\n\u041d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f \u043a\u043d\u043e\u043f\u043e\u043a GTA / CRMP:\n\u2022 \u041a\u0440\u0435\u0441\u0442\u043e\u0432\u0438\u043d\u0430 \u0441\u043b\u0435\u0432\u0430 (D_PAD): \u0445\u043e\u0434\u044c\u0431\u0430 (W/A/S/D), \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u044b \u043c\u0430\u0448\u0438\u043d\u044b.\n\u2022 \u041a\u043d\u043e\u043f\u043a\u0438 \u00ab\u0413\u0410\u0417\u00bb (W) \u0438 \u00ab\u0422\u041e\u0420\u041c\u00bb (S) \u0440\u044f\u0434\u043e\u043c: \u0434\u043b\u044f \u0443\u0434\u043e\u0431\u043d\u043e\u0439 \u0435\u0437\u0434\u044b \u0434\u0432\u0443\u043c\u044f \u043f\u0430\u043b\u044c\u0446\u0430\u043c\u0438.\n\u2022 \u00ab\u041e\u0413\u041e\u041d\u042c\u00bb: \u043b\u0435\u0432\u0430\u044f \u043a\u043d\u043e\u043f\u043a\u0430 \u043c\u044b\u0448\u0438 (\u0441\u0442\u0440\u0435\u043b\u044c\u0431\u0430). \u00ab\u041f\u0420\u0418\u0426\u0415\u041b\u00bb: \u043f\u0440\u0430\u0432\u0430\u044f \u043a\u043d\u043e\u043f\u043a\u0430 \u043c\u044b\u0448\u0438 (\u043f\u0440\u0438\u0446\u0435\u043b\u0438\u0432\u0430\u043d\u0438\u0435). \u0414\u043b\u044f \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u0430 \u043a\u0430\u043c\u0435\u0440\u044b \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439\u0442\u0435 \u0441\u0432\u0430\u0439\u043f\u044b \u043f\u043e \u0446\u0435\u043d\u0442\u0440\u0443/\u043f\u0443\u0441\u0442\u043e\u043c\u0443 \u043c\u0435\u0441\u0442\u0443 \u044d\u043a\u0440\u0430\u043d\u0430 (\u0437\u043e\u043d\u0430 \u043a\u0430\u043c\u0435\u0440\u044b TRACKPAD \u0438 TouchpadView). \u0415\u0441\u043b\u0438 \u043a\u0430\u043c\u0435\u0440\u0430 \u0434\u0432\u0438\u0436\u0435\u0442\u0441\u044f \u0440\u044b\u0432\u043a\u0430\u043c\u0438 \u0438\u043b\u0438 \u043a\u0443\u0440\u0441\u043e\u0440\u043e\u043c \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u00ab\u041e\u0442\u043d\u043e\u0441\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u043c\u044b\u0448\u0438\u00bb (Relative Mouse Movement) \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 / Wine.\n\u2022 \u00ab\u0411\u0415\u0413\u00bb (Shift): \u0431\u0435\u0433 \u043d\u0430 \u043d\u043e\u0433\u0430\u0445. \u00ab\u041f\u0420\u042b\u0416\u041e\u041a\u00bb (Space): \u043f\u0440\u044b\u0436\u043e\u043a \u043f\u0435\u0448\u043a\u043e\u043c \u0438 \u0440\u0443\u0447\u043d\u043e\u0439 \u0442\u043e\u0440\u043c\u043e\u0437 (handbrake) \u0432 \u043c\u0430\u0448\u0438\u043d\u0435!\n\u2022 \u00ab\u041c\u0410\u0428\u0418\u041d\u0410\u00bb (F): \u0441\u0435\u0441\u0442\u044c / \u0432\u044b\u0439\u0442\u0438 \u0438\u0437 \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\u0430. \u0422\u0430\u043a\u0436\u0435 \u0441\u0430\u0434\u0438\u0442\u044c\u0441\u044f \u0432 \u043c\u0430\u0448\u0438\u043d\u0443 \u043c\u043e\u0436\u043d\u043e \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u00ab\u0412\u0412\u041e\u0414\u00bb (Enter).\n\u2022 \u00abQ\u00bb \u0438 \u00abE\u00bb: \u0441\u043c\u043e\u0442\u0440\u0435\u0442\u044c/\u0441\u0442\u0440\u0435\u043b\u044f\u0442\u044c \u0438\u0437 \u043e\u043a\u043d\u0430 \u043c\u0430\u0448\u0438\u043d\u044b \u0432\u043b\u0435\u0432\u043e \u0438 \u0432\u043f\u0440\u0430\u0432\u043e. \u00ab\u041a\u0410\u041c\u00bb (V): \u0441\u043c\u0435\u043d\u0430 \u0440\u0430\u043a\u0443\u0440\u0441\u0430 \u043a\u0430\u043c\u0435\u0440\u044b.\n\u2022 \u00ab\u041e\u0420\u0423\u0416+\u00bb / \u00ab\u041e\u0420\u0423\u0416-\u00bb: \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043e\u0440\u0443\u0436\u0438\u044f \u043a\u043e\u043b\u0435\u0441\u043e\u043c \u043c\u044b\u0448\u0438 \u0432\u0432\u0435\u0440\u0445/\u0432\u043d\u0438\u0437.\n\u2022 \u00abTAB\u00bb: \u0441\u043f\u0438\u0441\u043e\u043a \u0438\u0433\u0440\u043e\u043a\u043e\u0432 (TAB \u0432 SA:MP) / \u043c\u0435\u043d\u044e TAB. \u00abESC\u00bb: \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b (\u043d\u0430 \u043f\u0430\u0443\u0437\u0435 \u0442\u0430\u043a\u0436\u0435 \u043a\u0430\u0440\u0442\u0430/\u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438).\n\u2022 \u00ab\u0427\u0410\u0422\u00bb (\u043a\u043b\u0430\u0432\u0438\u0448\u0430 T): \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0441\u0442\u0440\u043e\u043a\u0443 \u0447\u0430\u0442\u0430 SA:MP. \u00ab/\u00bb (\u0441\u043b\u044d\u0448): \u0441\u0440\u0430\u0437\u0443 \u043d\u0430\u0447\u0430\u0442\u044c \u0432\u0432\u043e\u0434 \u043a\u043e\u043c\u0430\u043d\u0434\u044b (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 /help, /stats), \u0437\u0430\u0442\u0435\u043c \u043d\u0430\u0436\u0430\u0442\u044c \u00ab\u0412\u0412\u041e\u0414\u00bb (Enter). \u0412\u0432\u043e\u0434 \u0440\u0443\u0441\u0441\u043a\u043e\u0433\u043e \u0442\u0435\u043a\u0441\u0442\u0430 \u2014 \u0447\u0435\u0440\u0435\u0437 \u044d\u043a\u0440\u0430\u043d\u043d\u0443\u044e \u043a\u043b\u0430\u0432\u0438\u0430\u0442\u0443\u0440\u0443 Android \u0438\u0437 \u0448\u0442\u043e\u0440\u043a\u0438.\n\n\u0421\u041e\u0412\u0415\u0422 \u0414\u041b\u042f ADRENO vs Mali:\n\u2022 \u041d\u0430 Mali (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 Mali-G52 / Helio G70), Exynos, MediaTek \u0431\u0435\u0437 Turnip \u043e\u0441\u0442\u0430\u0432\u043b\u044f\u0439\u0442\u0435 \u0433\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0434\u0440\u0430\u0439\u0432\u0435\u0440 Vortek (Universal). \u041d\u0415 \u0441\u0442\u0430\u0432\u044c\u0442\u0435 Turnip \u043d\u0430 Mali \u2014 \u043e\u043d \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f GPU Qualcomm Adreno, \u043d\u0430 Mali \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0435 \u0431\u0443\u0434\u0435\u0442 Vulkan \u0447\u0435\u0440\u0435\u0437 Turnip.\n\u2022 \u041d\u0430 Snapdragon \u0441 Adreno (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 Snapdragon 660/665/680 -> Adreno 610/612 \u0438 \u0432\u044b\u0448\u0435) \u043c\u043e\u0436\u043d\u043e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u00ab\u0413\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0434\u0440\u0430\u0439\u0432\u0435\u0440\u00bb \u043d\u0430 Turnip (Adreno) \u0438 \u043f\u043e\u044d\u043a\u0441\u043f\u0435\u0440\u0438\u043c\u0435\u043d\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441 DXVK (\u0434\u043b\u044f turnip Winlator \u0441\u0442\u0430\u0432\u0438\u0442 \u0432\u0441\u0442\u0440\u043e\u0435\u043d\u043d\u044b\u0439 DXVK 2.4.1; \u0435\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0438\u0434\u0451\u0442 \u043d\u0430 DXVK 2.x \u2014 \u0432 \u00ab\u041e\u0431\u0451\u0440\u0442\u043a\u0430 DX (DX Wrapper)\u00bb / \u043a\u043e\u043d\u0444\u0438\u0433\u0435 DXVK \u043c\u043e\u0436\u043d\u043e \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0432\u0441\u0442\u0440\u043e\u0435\u043d\u043d\u044b\u0439 DXVK 1.10.3 \u0438\u043b\u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u043e\u0432\u0430\u0442\u044c WineD3D)."

    invoke-static {p0, v3, v1, v2}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 319
    new-instance v1, Lcom/greentech/GTBridge$12;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$12;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0439 \u0441\u0430\u0439\u0442"

    invoke-static {p0, v2, v1}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    nop

    .line 323
    const-string v1, "\u0428\u043f\u0430\u0440\u0433\u0430\u043b\u043a\u0430 \u043f\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0443"

    const-string v2, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {p0, v1, v0, v2}, Lcom/greentech/GTBridge;->showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 324
    return-void
.end method

.method private static showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 203
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 205
    const/16 v1, 0xe

    invoke-static {p0, v1}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 206
    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 207
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1f

    .line 209
    :cond_2f
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 211
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 212
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 213
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    if-nez p3, :cond_48

    const-string p3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    .line 214
    :cond_48
    const/4 p1, 0x0

    invoke-virtual {p0, p3, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 215
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 216
    return-void
.end method

.method private static showWelcomeDialog(Landroid/app/Activity;)V
    .registers 5

    .line 219
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 220
    const/high16 v1, 0x41580000    # 13.5f

    const/4 v2, 0x0

    const-string v3, "\u0414\u043e\u0431\u0440\u043e \u043f\u043e\u0436\u0430\u043b\u043e\u0432\u0430\u0442\u044c \u0432 Winlator GreenTech!\n\n\u042d\u0442\u043e \u041d\u0415 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u0430\u044f \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f GreenTech \u2014 \u044d\u0442\u043e \u043d\u0435\u0437\u0430\u0432\u0438\u0441\u0438\u043c\u0430\u044f \u0441\u0431\u043e\u0440\u043a\u0430 \u043d\u0430 \u0431\u0430\u0437\u0435 Winlator 10.0 (Hotfix) \u0441 \u0440\u0443\u0441\u0441\u043a\u0438\u043c \u043c\u0435\u043d\u044e, \u043f\u0440\u0435\u0441\u0435\u0442\u0430\u043c\u0438 \u043f\u043e\u0434 \u0441\u043b\u0430\u0431\u043e\u0435 \u0436\u0435\u043b\u0435\u0437\u043e \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u043c \u00abGTA / CRMP\u00bb.\n\n\u0412\u0410\u0416\u041d\u041e:\n1) \u041a\u0430\u0447\u0430\u0439\u0442\u0435 \u043a\u043b\u0438\u0435\u043d\u0442 \u0438\u0433\u0440\u044b \u0422\u041e\u041b\u042c\u041a\u041e \u0441 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0441\u0430\u0439\u0442\u0430:\nhttps://greentech-rp.com/\n\u041d\u0438\u043a\u0430\u043a\u0438\u0445 \u00ab\u0441\u0431\u043e\u0440\u043e\u043a \u043e\u0442 \u0431\u043b\u043e\u0433\u0435\u0440\u043e\u0432\u00bb, \u043b\u0435\u0432\u044b\u0445 \u0441\u0430\u0439\u0442\u043e\u0432 \u0438 \u0444\u0430\u0439\u043b\u043e\u043e\u0431\u043c\u0435\u043d\u043d\u0438\u043a\u043e\u0432 \u2014 \u0432\u044b\u0441\u043e\u043a\u0438\u0439 \u0440\u0438\u0441\u043a \u0441\u0442\u0438\u043b\u043b\u0435\u0440\u043e\u0432 \u0438 \u0443\u0433\u043e\u043d\u0430 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430!\n\n2) \u0427\u0435\u0441\u0442\u043d\u043e \u043f\u0440\u043e \u043f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c: \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0439 \u043a\u043b\u0438\u0435\u043d\u0442 GreenTech 3.0 \u0440\u0430\u0441\u0441\u0447\u0438\u0442\u0430\u043d \u043d\u0430 \u041f\u041a (Windows 10/11 x64, DirectX 11, \u043c\u0438\u043d\u0438\u043c\u0443\u043c GTX 1050 Ti \u0438 8 \u0413\u0411 \u041e\u0417\u0423). \u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0438\u0433\u0440\u044b Windows 32/64-\u0431\u0438\u0442 \u0438\u0434\u0443\u0442 \u0447\u0435\u0440\u0435\u0437 \u0442\u0440\u0430\u043d\u0441\u043b\u044f\u0442\u043e\u0440\u044b Wine + Box64 \u0438 \u0434\u0440\u0430\u0439\u0432\u0435\u0440\u044b \u043d\u0430 ARM64. \u041d\u0430 Mali-G52 (Helio G70) \u0438 \u0441\u0442\u0430\u0440\u044b\u0445 Snapdragon FPS \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u043e\u0447\u0435\u043d\u044c \u043d\u0438\u0437\u043a\u0438\u043c \u0438 \u0438\u0433\u0440\u0430\u0442\u044c \u0431\u0443\u0434\u0435\u0442 \u0442\u044f\u0436\u0435\u043b\u043e \u0438\u043b\u0438 \u043d\u0435\u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e. \u0411\u0435\u0437 \u0442\u0435\u0441\u0442\u0430 \u043d\u0430 \u0432\u0430\u0448\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 FPS \u043d\u0438\u043a\u0442\u043e \u043d\u0435 \u043e\u0431\u0435\u0449\u0430\u0435\u0442.\n\n3) \u0414\u043e\u043f\u0443\u0441\u043a \u043a\u043b\u0438\u0435\u043d\u0442\u0430 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u044b omp (GreenTech) \u0441 \u044d\u043c\u0443\u043b\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0433\u043e \u043e\u043a\u0440\u0443\u0436\u0435\u043d\u0438\u044f \u041d\u0415 \u0433\u0430\u0440\u0430\u043d\u0442\u0438\u0440\u043e\u0432\u0430\u043d \u2014 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u044b \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u044f/\u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 \u0441\u0435\u0440\u0432\u0435\u0440\u0430."

    invoke-static {p0, v3, v1, v2}, Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    new-instance v1, Lcom/greentech/GTBridge$3;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$3;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0439 \u0441\u0430\u0439\u0442 greentech-rp.com"

    invoke-static {p0, v2, v1}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    new-instance v1, Lcom/greentech/GTBridge$4;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$4;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0440\u0435\u0441\u0435\u0442\u044b \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u043e\u0432 \u043f\u043e\u0434 FPS"

    invoke-static {p0, v2, v1}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    new-instance v1, Lcom/greentech/GTBridge$5;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$5;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041a\u0430\u043a \u0441\u043a\u0430\u0447\u0430\u0442\u044c, \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c (\u0448\u043f\u0430\u0440\u0433\u0430\u043b\u043a\u0430)"

    invoke-static {p0, v2, v1}, Lcom/greentech/GTBridge;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    const-string v1, "Winlator GreenTech"

    const-string v2, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-static {p0, v1, v0, v2}, Lcom/greentech/GTBridge;->showScrollDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 129
    return-void
.end method

.method private static touchProfileDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 132
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "profiles"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 133
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 134
    :cond_14
    return-object v0
.end method
