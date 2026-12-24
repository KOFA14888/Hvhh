.class Lcom/greentech/GTBridge$PresetRunner$2;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge$PresetRunner;->nextAfterPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/greentech/GTBridge$PresetRunner;


# direct methods
.method constructor <init>(Lcom/greentech/GTBridge$PresetRunner;)V
    .registers 2

    .line 500
    iput-object p1, p0, Lcom/greentech/GTBridge$PresetRunner$2;->this$0:Lcom/greentech/GTBridge$PresetRunner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 501
    iget-object v0, p0, Lcom/greentech/GTBridge$PresetRunner$2;->this$0:Lcom/greentech/GTBridge$PresetRunner;

    invoke-virtual {v0}, Lcom/greentech/GTBridge$PresetRunner;->step()V

    return-void
.end method
