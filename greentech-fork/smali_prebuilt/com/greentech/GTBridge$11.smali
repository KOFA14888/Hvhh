.class final Lcom/greentech/GTBridge$11;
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

    .line 279
    iput-object p1, p0, Lcom/greentech/GTBridge$11;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 280
    iget-object p1, p0, Lcom/greentech/GTBridge$11;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->showHonestFpsInfo(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/greentech/GTBridge;->access$800(Landroid/app/Activity;)V

    return-void
.end method
