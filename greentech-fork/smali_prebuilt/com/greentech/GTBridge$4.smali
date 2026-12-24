.class final Lcom/greentech/GTBridge$4;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge;->showWelcomeDialog(Landroid/app/Activity;)V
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

    .line 232
    iput-object p1, p0, Lcom/greentech/GTBridge$4;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 233
    iget-object p1, p0, Lcom/greentech/GTBridge$4;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/greentech/GTBridge;->confirmCreatePresets(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/greentech/GTBridge;->access$400(Landroid/app/Activity;)V

    return-void
.end method
