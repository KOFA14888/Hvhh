.class Lcom/greentech/GTBridge$PresetRunner$3;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge$PresetRunner;->finish()V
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

    .line 536
    iput-object p1, p0, Lcom/greentech/GTBridge$PresetRunner$3;->this$0:Lcom/greentech/GTBridge$PresetRunner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 537
    iget-object p1, p0, Lcom/greentech/GTBridge$PresetRunner$3;->this$0:Lcom/greentech/GTBridge$PresetRunner;

    # getter for: Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lcom/greentech/GTBridge$PresetRunner;->access$1300(Lcom/greentech/GTBridge$PresetRunner;)Landroid/app/Activity;

    move-result-object p1

    # invokes: Lcom/greentech/GTBridge;->openOfficialSite(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/greentech/GTBridge;->access$300(Landroid/app/Activity;)V

    return-void
.end method
