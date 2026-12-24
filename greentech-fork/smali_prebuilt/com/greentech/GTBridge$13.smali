.class final Lcom/greentech/GTBridge$13;
.super Ljava/lang/Object;
.source "GTBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/greentech/GTBridge;->confirmCreatePresets(Landroid/app/Activity;)V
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

    .line 373
    iput-object p1, p0, Lcom/greentech/GTBridge$13;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 375
    new-instance p1, Lcom/greentech/GTBridge$PresetRunner;

    iget-object v0, p0, Lcom/greentech/GTBridge$13;->val$activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Lcom/greentech/GTBridge$PresetRunner;-><init>(Landroid/app/Activity;)V

    .line 376
    invoke-virtual {p1}, Lcom/greentech/GTBridge$PresetRunner;->start()V

    .line 377
    return-void
.end method
