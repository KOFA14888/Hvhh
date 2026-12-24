.class final Lcom/greentech/GTBridge$8;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge;->showHubDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 261
    iput-object p1, p0, Lcom/greentech/GTBridge$8;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 263
    iget-object p1, p0, Lcom/greentech/GTBridge$8;->val$activity:Landroid/app/Activity;

    const/4 v0, 0x1

    # invokes: Lcom/greentech/GTBridge;->ensureTouchProfile(Landroid/content/Context;Z)Z
    invoke-static {p1, v0}, Lcom/greentech/GTBridge;->access$600(Landroid/content/Context;Z)Z

    move-result p1

    .line 264
    iget-object v1, p0, Lcom/greentech/GTBridge$8;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {v1}, Lcom/greentech/GTBridge;->access$700(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "gt_touch_auto"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 265
    iget-object v0, p0, Lcom/greentech/GTBridge$8;->val$activity:Landroid/app/Activity;

    if-eqz p1, :cond_21

    const-string p1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u00abGTA / CRMP\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d \u043a \u0430\u0432\u0442\u043e\u043f\u043e\u043a\u0430\u0437\u0443!"

    goto :goto_23

    :cond_21
    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u044f."

    :goto_23
    # invokes: Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/greentech/GTBridge;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 266
    iget-object p1, p0, Lcom/greentech/GTBridge$8;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->showHubDialog(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/greentech/GTBridge;->access$100(Landroid/app/Activity;)V

    .line 267
    return-void
.end method
