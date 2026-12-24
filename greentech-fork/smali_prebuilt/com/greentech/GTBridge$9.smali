.class final Lcom/greentech/GTBridge$9;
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

.field final synthetic val$curAuto:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .registers 3

    .line 270
    iput-object p1, p0, Lcom/greentech/GTBridge$9;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/greentech/GTBridge$9;->val$curAuto:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 272
    iget-object p1, p0, Lcom/greentech/GTBridge$9;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {p1}, Lcom/greentech/GTBridge;->access$700(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/greentech/GTBridge$9;->val$curAuto:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "gt_touch_auto"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 273
    iget-object p1, p0, Lcom/greentech/GTBridge$9;->val$activity:Landroid/app/Activity;

    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430. \u0418\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0435 \u043f\u043e\u0434\u0435\u0439\u0441\u0442\u0432\u0443\u0435\u0442 \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430."

    # invokes: Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/greentech/GTBridge;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 274
    return-void
.end method
