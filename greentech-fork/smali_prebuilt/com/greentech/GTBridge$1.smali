.class final Lcom/greentech/GTBridge$1;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge;->onMainCreate(Landroid/app/Activity;)V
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

    .line 80
    iput-object p1, p0, Lcom/greentech/GTBridge$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 83
    :try_start_0
    iget-object v0, p0, Lcom/greentech/GTBridge$1;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->showWelcomeDialog(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/greentech/GTBridge;->access$000(Landroid/app/Activity;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    .line 84
    :catchall_6
    move-exception v0

    :goto_7
    nop

    .line 85
    return-void
.end method
