.class Lcom/greentech/GTBridge$PresetRunner$1;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Lcom/winlator/core/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge$PresetRunner;->step()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/winlator/core/Callback<",
        "Lcom/winlator/container/Container;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/greentech/GTBridge$PresetRunner;

.field final synthetic val$cname:Ljava/lang/String;

.field final synthetic val$curIdx:I


# direct methods
.method constructor <init>(Lcom/greentech/GTBridge$PresetRunner;ILjava/lang/String;)V
    .registers 4

    .line 471
    iput-object p1, p0, Lcom/greentech/GTBridge$PresetRunner$1;->this$0:Lcom/greentech/GTBridge$PresetRunner;

    iput p2, p0, Lcom/greentech/GTBridge$PresetRunner$1;->val$curIdx:I

    iput-object p3, p0, Lcom/greentech/GTBridge$PresetRunner$1;->val$cname:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/winlator/container/Container;)V
    .registers 5

    .line 473
    iget-object v0, p0, Lcom/greentech/GTBridge$PresetRunner$1;->this$0:Lcom/greentech/GTBridge$PresetRunner;

    iget v1, p0, Lcom/greentech/GTBridge$PresetRunner$1;->val$curIdx:I

    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner$1;->val$cname:Ljava/lang/String;

    # invokes: Lcom/greentech/GTBridge$PresetRunner;->onResult(ILjava/lang/String;Lcom/winlator/container/Container;)V
    invoke-static {v0, v1, v2, p1}, Lcom/greentech/GTBridge$PresetRunner;->access$1200(Lcom/greentech/GTBridge$PresetRunner;ILjava/lang/String;Lcom/winlator/container/Container;)V

    .line 474
    return-void
.end method

.method public bridge synthetic call(Ljava/lang/Object;)V
    .registers 2

    .line 471
    check-cast p1, Lcom/winlator/container/Container;

    invoke-virtual {p0, p1}, Lcom/greentech/GTBridge$PresetRunner$1;->call(Lcom/winlator/container/Container;)V

    return-void
.end method
