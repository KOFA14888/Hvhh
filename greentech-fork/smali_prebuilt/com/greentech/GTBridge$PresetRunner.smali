.class final Lcom/greentech/GTBridge$PresetRunner;
.super Ljava/lang/Object;
.source "GTBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/greentech/GTBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PresetRunner"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private createdCount:I

.field private final createdNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final existingNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final failedNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private index:I

.field private manager:Lcom/winlator/container/ContainerManager;

.field private final names:[Ljava/lang/String;

.field private final progressDialog:Landroid/app/AlertDialog;

.field private final progressText:Landroid/widget/TextView;

.field private final skippedNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 8

    .line 420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 407
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/greentech/GTBridge$PresetRunner;->existingNames:Ljava/util/Set;

    .line 408
    const/4 v0, 0x0

    iput v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    .line 409
    iput v0, p0, Lcom/greentech/GTBridge$PresetRunner;->createdCount:I

    .line 410
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->createdNames:Ljava/util/List;

    .line 411
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->skippedNames:Ljava/util/List;

    .line 412
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    .line 414
    const-string v1, "GT \u0411\u0430\u043b\u0430\u043d\u0441 (960x544)"

    const-string v2, "GT Adreno Turnip (960x544)"

    const-string v3, "GT \u041c\u0430\u043a\u0441 FPS (854x480)"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->names:[Ljava/lang/String;

    .line 421
    iput-object p1, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    .line 422
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 423
    const/16 v2, 0x14

    # invokes: Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I
    invoke-static {p1, v2}, Lcom/greentech/GTBridge;->access$900(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x10

    # invokes: Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I
    invoke-static {p1, v4}, Lcom/greentech/GTBridge;->access$900(Landroid/content/Context;I)I

    move-result v4

    # invokes: Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I
    invoke-static {p1, v2}, Lcom/greentech/GTBridge;->access$900(Landroid/content/Context;I)I

    move-result v2

    const/16 v5, 0x8

    # invokes: Lcom/greentech/GTBridge;->dp(Landroid/content/Context;I)I
    invoke-static {p1, v5}, Lcom/greentech/GTBridge;->access$900(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 424
    const-string v2, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430..."

    const/high16 v3, 0x41600000    # 14.0f

    # invokes: Lcom/greentech/GTBridge;->makeText(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    invoke-static {p1, v2, v3, v0}, Lcom/greentech/GTBridge;->access$1000(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->progressText:Landroid/widget/TextView;

    .line 425
    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->progressText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 427
    const-string p1, "\u0421\u043e\u0437\u0434\u0430\u043d\u0438\u0435 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u043e\u0432-\u043f\u0440\u0435\u0441\u0435\u0442\u043e\u0432"

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 428
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 429
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 430
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/greentech/GTBridge$PresetRunner;->progressDialog:Landroid/app/AlertDialog;

    .line 431
    iget-object p1, p0, Lcom/greentech/GTBridge$PresetRunner;->progressDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 432
    return-void
.end method

.method static synthetic access$1200(Lcom/greentech/GTBridge$PresetRunner;ILjava/lang/String;Lcom/winlator/container/Container;)V
    .registers 4

    .line 402
    invoke-direct {p0, p1, p2, p3}, Lcom/greentech/GTBridge$PresetRunner;->onResult(ILjava/lang/String;Lcom/winlator/container/Container;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/greentech/GTBridge$PresetRunner;)Landroid/app/Activity;
    .registers 1

    .line 402
    iget-object p0, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private finish()V
    .registers 7

    .line 506
    :try_start_0
    iget-object v0, p0, Lcom/greentech/GTBridge$PresetRunner;->progressDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    .line 507
    :goto_7
    iget-object v0, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    const-string v1, "greentech"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 508
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "gt_presets_done"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 511
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->createdNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v2, "  \u2022 "

    const-string v3, "\n"

    if-nez v1, :cond_62

    .line 512
    const-string v1, "\u0421\u043e\u0437\u0434\u0430\u043d\u043e \u043d\u043e\u0432\u044b\u0445 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u043e\u0432: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Lcom/greentech/GTBridge$PresetRunner;->createdCount:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 513
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->createdNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_47
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_47

    .line 514
    :cond_5f
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    :cond_62
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->skippedNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7f

    .line 517
    const-string v1, "\u041f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u044b (\u0443\u0436\u0435 \u0435\u0441\u0442\u044c \u0441 \u0442\u0430\u043a\u0438\u043c \u0438\u043c\u0435\u043d\u0435\u043c): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/greentech/GTBridge$PresetRunner;->skippedNames:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    :cond_7f
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_bf

    .line 520
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "):\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ba

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a2

    .line 522
    :cond_ba
    const-string v1, "\u041e\u0431\u044b\u0447\u043d\u043e \u043f\u0440\u0438\u0447\u0438\u043d\u0430 \u2014 \u043c\u0430\u043b\u043e \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430 \u0432\u043e \u0432\u043d\u0443\u0442\u0440\u0435\u043d\u043d\u0435\u0439 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430.\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 524
    :cond_bf
    const-string v1, "\u041a\u0410\u041a \u041f\u0420\u041e\u0414\u041e\u041b\u0416\u0418\u0422\u042c:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 525
    const-string v1, "1) \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0432 \u0433\u043b\u0430\u0432\u043d\u043e\u0435 \u043c\u0435\u043d\u044e \u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0440\u0430\u0437\u0434\u0435\u043b \u00ab\u041a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u044b\u00bb \u0441\u043b\u0435\u0432\u0430 \u0432 \u0448\u0442\u043e\u0440\u043a\u0435 (\u2261), \u0435\u0441\u043b\u0438 \u0441\u043f\u0438\u0441\u043e\u043a \u043d\u0435 \u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0441\u044f \u0441\u0430\u043c.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 526
    const-string v1, "2) \u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a \u0441 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0441\u0430\u0439\u0442\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "https://greentech-rp.com/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 527
    const-string v1, "3) \u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440 \u00abGT \u041c\u0430\u043a\u0441 FPS (854x480)\u00bb (\u043d\u0430 Mali / \u043d\u0435-Adreno) \u0438 \u0432 \u043d\u0451\u043c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 .exe \u0441 \u0434\u0438\u0441\u043a\u0430 D: (\u043f\u0430\u043f\u043a\u0430 \u00ab\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438\u00bb \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430).\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    const-string v1, "4) \u0421\u0435\u043d\u0441\u043e\u0440\u043d\u043e\u0435 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u00abGTA / CRMP\u00bb \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438.\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 529
    const-string v1, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 \u0441 Mali \u0434\u043b\u044f \u043f\u0440\u0435\u0441\u0435\u0442\u0430 Turnip \u043f\u043e\u043b\u044c\u0437\u0443\u0439\u0442\u0435\u0441\u044c \u0434\u0440\u0443\u0433\u0438\u043c \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u043e\u043c \u2014 Turnip \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0441 Adreno."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 531
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f4

    const-string v2, "\u041f\u0440\u0435\u0441\u0435\u0442\u044b GreenTech \u0433\u043e\u0442\u043e\u0432\u044b!"

    goto :goto_f6

    :cond_f4
    const-string v2, "\u0421\u043e\u0437\u0434\u0430\u043d\u0438\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e \u0441 \u043e\u0448\u0438\u0431\u043a\u0430\u043c\u0438 \u2014 \u0441\u043c\u043e\u0442\u0440\u0438\u0442\u0435 \u0434\u0435\u0442\u0430\u043b\u0438."

    :goto_f6
    # invokes: Lcom/greentech/GTBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/greentech/GTBridge;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 532
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 533
    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e: \u043f\u0440\u0435\u0441\u0435\u0442\u044b GreenTech"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 534
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 535
    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/greentech/GTBridge$PresetRunner$3;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$PresetRunner$3;-><init>(Lcom/greentech/GTBridge$PresetRunner;)V

    .line 536
    const-string v2, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 539
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 540
    return-void
.end method

.method private jsonFor(I)Lorg/json/JSONObject;
    .registers 8

    .line 451
    const-string v0, "vortek"

    const-string v1, "PERFORMANCE"

    const-string v2, "dxvk"

    if-nez p1, :cond_13

    iget-object v3, p0, Lcom/greentech/GTBridge$PresetRunner;->names:[Ljava/lang/String;

    aget-object p1, v3, p1

    const-string v3, "854x480"

    # invokes: Lcom/greentech/GTBridge;->buildPresetJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {p1, v3, v0, v2, v1}, Lcom/greentech/GTBridge;->access$1100(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 452
    :cond_13
    nop

    .line 453
    iget-object v3, p0, Lcom/greentech/GTBridge$PresetRunner;->names:[Ljava/lang/String;

    .line 452
    const-string v4, "960x544"

    const/4 v5, 0x1

    if-ne p1, v5, :cond_22

    aget-object p1, v3, p1

    # invokes: Lcom/greentech/GTBridge;->buildPresetJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {p1, v4, v0, v2, v1}, Lcom/greentech/GTBridge;->access$1100(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 453
    :cond_22
    aget-object p1, v3, p1

    const-string v0, "turnip"

    # invokes: Lcom/greentech/GTBridge;->buildPresetJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {p1, v4, v0, v2, v1}, Lcom/greentech/GTBridge;->access$1100(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private nextAfterPause()V
    .registers 5

    .line 500
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/greentech/GTBridge$PresetRunner$2;

    invoke-direct {v1, p0}, Lcom/greentech/GTBridge$PresetRunner$2;-><init>(Lcom/greentech/GTBridge$PresetRunner;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 503
    return-void
.end method

.method private onResult(ILjava/lang/String;Lcom/winlator/container/Container;)V
    .registers 4

    .line 485
    if-eqz p3, :cond_13

    .line 486
    :try_start_2
    iget p3, p0, Lcom/greentech/GTBridge$PresetRunner;->createdCount:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/greentech/GTBridge$PresetRunner;->createdCount:I

    .line 487
    iget-object p3, p0, Lcom/greentech/GTBridge$PresetRunner;->createdNames:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 488
    iget-object p3, p0, Lcom/greentech/GTBridge$PresetRunner;->existingNames:Ljava/util/Set;

    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 490
    :cond_13
    iget-object p3, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_19

    .line 494
    :goto_18
    goto :goto_1f

    .line 492
    :catchall_19
    move-exception p3

    .line 493
    iget-object p3, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 495
    :goto_1f
    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    .line 496
    invoke-direct {p0}, Lcom/greentech/GTBridge$PresetRunner;->nextAfterPause()V

    .line 497
    return-void
.end method


# virtual methods
.method start()V
    .registers 5

    .line 436
    :try_start_0
    new-instance v0, Lcom/winlator/container/ContainerManager;

    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/winlator/container/ContainerManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/greentech/GTBridge$PresetRunner;->manager:Lcom/winlator/container/ContainerManager;

    .line 437
    iget-object v0, p0, Lcom/greentech/GTBridge$PresetRunner;->manager:Lcom/winlator/container/ContainerManager;

    invoke-virtual {v0}, Lcom/winlator/container/ContainerManager;->getContainers()Ljava/util/ArrayList;

    move-result-object v0

    .line 438
    if-eqz v0, :cond_33

    .line 439
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/container/Container;

    .line 440
    if-eqz v1, :cond_32

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_32

    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->existingNames:Ljava/util/Set;

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 441
    :cond_32
    goto :goto_15

    .line 443
    :cond_33
    invoke-virtual {p0}, Lcom/greentech/GTBridge$PresetRunner;->step()V
    :try_end_36
    .catchall {:try_start_0 .. :try_end_36} :catchall_37

    .line 447
    goto :goto_5b

    .line 444
    :catchall_37
    move-exception v0

    .line 445
    :try_start_38
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->progressDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_3e

    goto :goto_3f

    :catchall_3e
    move-exception v1

    .line 446
    :goto_3f
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430\u043c: "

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

    .line 448
    :goto_5b
    return-void
.end method

.method step()V
    .registers 6

    .line 457
    iget v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->names:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_b

    .line 458
    invoke-direct {p0}, Lcom/greentech/GTBridge$PresetRunner;->finish()V

    .line 459
    return-void

    .line 461
    :cond_b
    iget v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    .line 462
    iget-object v1, p0, Lcom/greentech/GTBridge$PresetRunner;->names:[Ljava/lang/String;

    aget-object v1, v1, v0

    .line 463
    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->existingNames:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 464
    iget-object v0, p0, Lcom/greentech/GTBridge$PresetRunner;->skippedNames:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    iget v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    .line 466
    invoke-virtual {p0}, Lcom/greentech/GTBridge$PresetRunner;->step()V

    .line 467
    return-void

    .line 469
    :cond_28
    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->progressText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0421\u043e\u0437\u0434\u0430\u0451\u043c \u043f\u0440\u0435\u0441\u0435\u0442 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0438\u0437 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/greentech/GTBridge$PresetRunner;->names:[Ljava/lang/String;

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":\n\u00ab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u00bb\n\n\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 Wine-\u043f\u0440\u043e\u0444\u0438\u043b\u044f \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440\u0430...\n\u042d\u0442\u043e \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043d\u044f\u0442\u044c \u0434\u043e 1 \u043c\u0438\u043d\u0443\u0442\u044b \u043d\u0430 \u0441\u043b\u0430\u0431\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 471
    :try_start_5f
    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->manager:Lcom/winlator/container/ContainerManager;

    invoke-direct {p0, v0}, Lcom/greentech/GTBridge$PresetRunner;->jsonFor(I)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lcom/greentech/GTBridge$PresetRunner$1;

    invoke-direct {v4, p0, v0, v1}, Lcom/greentech/GTBridge$PresetRunner$1;-><init>(Lcom/greentech/GTBridge$PresetRunner;ILjava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Lcom/winlator/container/ContainerManager;->createContainerAsync(Lorg/json/JSONObject;Lcom/winlator/core/Callback;)V
    :try_end_6d
    .catchall {:try_start_5f .. :try_end_6d} :catchall_6e

    .line 480
    goto :goto_9e

    .line 476
    :catchall_6e
    move-exception v0

    .line 477
    iget-object v2, p0, Lcom/greentech/GTBridge$PresetRunner;->failedNames:Ljava/util/List;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 478
    iget v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/greentech/GTBridge$PresetRunner;->index:I

    .line 479
    invoke-direct {p0}, Lcom/greentech/GTBridge$PresetRunner;->nextAfterPause()V

    .line 481
    :goto_9e
    return-void
.end method
