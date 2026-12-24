.class final Lcom/greentech/GTBridge$2;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge;->handleDrawerItem(Landroid/app/Activity;Landroid/view/MenuItem;)Z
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

    .line 108
    iput-object p1, p0, Lcom/greentech/GTBridge$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 111
    :try_start_0
    iget-object v0, p0, Lcom/greentech/GTBridge$2;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->showHubDialog(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/greentech/GTBridge;->access$100(Landroid/app/Activity;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 114
    goto :goto_23

    .line 112
    :catchall_6
    move-exception v0

    .line 113
    iget-object v1, p0, Lcom/greentech/GTBridge$2;->val$activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043e\u043a\u043d\u043e GreenTech: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/greentech/GTBridge;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 115
    :goto_23
    return-void
.end method
