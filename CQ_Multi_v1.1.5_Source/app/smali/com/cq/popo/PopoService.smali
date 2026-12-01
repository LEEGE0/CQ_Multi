.class public final Lcom/cq/popo/PopoService;
.super Landroid/content/ContextWrapper;
.source "PopoService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/PopoService$PendingFarm;,
        Lcom/cq/popo/PopoService$FrameRequest;
    }
.end annotation


# instance fields
.field private actionEpoch:J

.field private volatile challengeStages:Lcom/cq/popo/ChallengeStageAdapter;

.field private final controller:Lcom/cq/popo/core/Controller;

.field private final delegateCount:Lcom/cq/popo/DelegateCountDrag;

.field private volatile dueAt:J

.field private final duelBridge:Lcom/cq/popo/PopoDuelBridge;

.field private final entropy:Ljava/util/Random;

.field private volatile farmBattle:Lcom/cq/popo/FarmBattleAdapter;

.field private farmReadyAfter:J

.field private final gate:Lcom/cq/popo/core/SessionGate;

.field private volatile generation:J

.field private volatile geometry:Lcom/cq/popo/PaneGeometry;

.field final host:Lcom/cq/popo/MultiService;

.field private lastFrameTrace:Ljava/lang/String;

.field private lastOwner:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private volatile occlusion:Lcom/cq/popo/PaneOcclusion;

.field private volatile packageName:Ljava/lang/String;

.field private pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

.field private final quizBridge:Lcom/cq/popo/PopoQuizBridge;

.field private final recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

.field private volatile recognizer:Lcom/cq/popo/core/Recognizer;

.field private final shopGuard:Lcom/cq/popo/ShopScanGuard;

.field private volatile shopViewport:Lcom/cq/popo/ShopViewportAdapter;

.field public final slot:I

.field private status:Ljava/lang/String;

.field private volatile targetStage:I

.field private final townGesture:Lcom/cq/popo/PopoTownGesture;

.field private volatile townMerchant:Lcom/cq/popo/TownMerchantAdapter;

.field private volatile visible:Z

.field private volatile windowId:I


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiService;I)V
    .locals 3

    .line 57
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 29
    new-instance v0, Lcom/cq/popo/core/Controller;

    invoke-direct {v0}, Lcom/cq/popo/core/Controller;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    .line 30
    new-instance v0, Lcom/cq/popo/DelegateCountDrag;

    invoke-direct {v0}, Lcom/cq/popo/DelegateCountDrag;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->delegateCount:Lcom/cq/popo/DelegateCountDrag;

    .line 31
    new-instance v0, Lcom/cq/popo/ShopScanGuard;

    invoke-direct {v0}, Lcom/cq/popo/ShopScanGuard;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    .line 32
    new-instance v0, Lcom/cq/popo/core/SessionGate;

    invoke-direct {v0}, Lcom/cq/popo/core/SessionGate;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    .line 33
    new-instance v0, Lcom/cq/popo/QuizSnapshot$Recognition;

    invoke-direct {v0}, Lcom/cq/popo/QuizSnapshot$Recognition;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    .line 37
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->entropy:Ljava/util/Random;

    .line 43
    const/4 v0, 0x3

    iput v0, p0, Lcom/cq/popo/PopoService;->targetStage:I

    .line 46
    const-wide/16 v1, 0x1

    iput-wide v1, p0, Lcom/cq/popo/PopoService;->generation:J

    .line 48
    const-string v1, ""

    iput-object v1, p0, Lcom/cq/popo/PopoService;->packageName:Ljava/lang/String;

    .line 49
    const/4 v2, -0x1

    iput v2, p0, Lcom/cq/popo/PopoService;->windowId:I

    .line 53
    const-string v2, "\uac8c\uc784 \ucc3d \uc5f0\uacb0 \ub300\uae30"

    iput-object v2, p0, Lcom/cq/popo/PopoService;->status:Ljava/lang/String;

    iput-object v1, p0, Lcom/cq/popo/PopoService;->lastFrameTrace:Ljava/lang/String;

    iput-object v1, p0, Lcom/cq/popo/PopoService;->lastOwner:Ljava/lang/String;

    .line 57
    iput-object p1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    iput p2, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {p1}, Lcom/cq/popo/MultiService;->mainHandler()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/PopoService;->main:Landroid/os/Handler;

    .line 58
    const-string p1, "state"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 59
    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v2, "cycles"

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lcom/cq/popo/core/Controller;->cycles:I

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v2, "tickets"

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lcom/cq/popo/core/Controller;->tickets:I

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v2, "keys"

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, v1, Lcom/cq/popo/core/Controller;->keys:I

    .line 60
    const-string p2, "target_stage"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/cq/popo/PopoService;->targetStage:I

    iget-object p1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget p2, p0, Lcom/cq/popo/PopoService;->targetStage:I

    invoke-static {p2}, Lcom/cq/popo/ChallengeStages;->coreStage(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/cq/popo/core/Controller;->setTargetStage(I)V

    .line 61
    new-instance p1, Lcom/cq/popo/PopoQuizBridge;

    invoke-direct {p1, p0}, Lcom/cq/popo/PopoQuizBridge;-><init>(Lcom/cq/popo/PopoService;)V

    iput-object p1, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    new-instance p1, Lcom/cq/popo/PopoDuelBridge;

    invoke-direct {p1, p0}, Lcom/cq/popo/PopoDuelBridge;-><init>(Lcom/cq/popo/PopoService;)V

    iput-object p1, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    new-instance p1, Lcom/cq/popo/PopoTownGesture;

    invoke-direct {p1, p0}, Lcom/cq/popo/PopoTownGesture;-><init>(Lcom/cq/popo/PopoService;)V

    iput-object p1, p0, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    .line 62
    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/PopoService;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/cq/popo/PopoService;->targetStage:I

    return p0
.end method

.method static access$10(Lcom/cq/popo/PopoService;Ljava/lang/String;)V
    .locals 0

    .line 319
    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PaneOcclusion;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->occlusion:Lcom/cq/popo/PaneOcclusion;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/cq/popo/PopoService;)Lcom/cq/popo/ShopScanGuard;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    return-object p0
.end method

.method static access$11(Lcom/cq/popo/PopoService;I)V
    .locals 0

    .line 320
    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/cq/popo/PopoService;J)J
    .locals 0

    .line 25
    iput-wide p1, p0, Lcom/cq/popo/PopoService;->farmReadyAfter:J

    return-wide p1
.end method

.method static access$2(Lcom/cq/popo/PopoService;)Landroid/widget/LinearLayout;
    .locals 0

    .line 312
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic access$200(Lcom/cq/popo/PopoService;)Lcom/cq/popo/QuizSnapshot$Recognition;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    return-object p0
.end method

.method static synthetic access$300(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    return-object p0
.end method

.method static access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;
    .locals 0

    .line 313
    iget-object p0, p0, Lcom/cq/popo/PopoService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/cq/popo/PopoService;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    return-wide v0
.end method

.method static access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;
    .locals 0

    .line 314
    iget-object p0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    return-object p0
.end method

.method static synthetic access$500(Lcom/cq/popo/PopoService;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    return-wide v0
.end method

.method static access$6(Lcom/cq/popo/PopoService;Z)V
    .locals 0

    .line 315
    return-void
.end method

.method static synthetic access$600(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PopoService$PendingFarm;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    return-object p0
.end method

.method static synthetic access$602(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoService$PendingFarm;)Lcom/cq/popo/PopoService$PendingFarm;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    return-object p1
.end method

.method static access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;
    .locals 1

    .line 316
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/cq/popo/PopoService;->packageName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method static synthetic access$700(Lcom/cq/popo/PopoService;)Ljava/util/Random;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->entropy:Ljava/util/Random;

    return-object p0
.end method

.method static access$8(Lcom/cq/popo/PopoService;Ljava/lang/String;I)V
    .locals 0

    .line 317
    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$800(Lcom/cq/popo/PopoService;)Landroid/os/Handler;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;
    .locals 0

    .line 318
    iget-object p0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    return-object p0
.end method

.method static synthetic access$900(Lcom/cq/popo/PopoService;)Lcom/cq/popo/DelegateCountDrag;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->delegateCount:Lcom/cq/popo/DelegateCountDrag;

    return-object p0
.end method

.method private cancelFarm(Z)V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    :cond_0
    return-void
.end method

.method private deferCapture(Ljava/lang/String;I)V
    .locals 4

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unavailable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " deferredCapture=true visible="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " generation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/cq/popo/PopoService;->generation:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->suspend()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->onUnavailable()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/cq/popo/PopoService;->schedule(I)V

    .line 256
    return-void
.end method

.method private persist()V
    .locals 3

    .line 264
    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->cycles:I

    const-string v2, "cycles"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->tickets:I

    const-string v2, "tickets"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->keys:I

    const-string v2, "keys"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private traceFrameState(Lcom/cq/popo/core/Observation;Lcom/cq/popo/PopoService$FrameRequest;)V
    .locals 6

    .line 247
    iget-object v0, p1, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " active="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->duelIsActive()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " farm="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rawFarm="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/cq/popo/PopoService$FrameRequest;->rawFarmScreen:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " farmOffsetX="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p2, p2, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " duel="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-nez v0, :cond_0

    const-string v1, "not-captured"

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v1, v1, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    :goto_0
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " quiz="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p1, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    iget-object v1, v1, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-boolean v1, v1, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 249
    iget-object v1, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq v1, v2, :cond_2

    iget-object v1, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v1, v2, :cond_4

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/core/Observation$Product;

    iget-object v4, v3, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v3, Lcom/cq/popo/core/Observation$Product;->x:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x2c

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v3, v3, Lcom/cq/popo/core/Observation$Product;->y:F

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3b

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " itemType="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p1, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " products="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 250
    :cond_4
    const-string v1, "merchantTimer"

    invoke-virtual {p1, v1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "popo"

    invoke-virtual {p1, v1}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " merchantTimer=true timer="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "timer"

    invoke-virtual {p1, v2}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " popo="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez v1, :cond_5

    const-string p2, "none"

    goto :goto_3

    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v1, Lcom/cq/popo/core/Observation$Point;->x:F

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ","

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v1, v1, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_3
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 251
    :cond_6
    iget-object p1, p0, Lcom/cq/popo/PopoService;->lastFrameTrace:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    iput-object p2, p0, Lcom/cq/popo/PopoService;->lastFrameTrace:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "duel"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_4

    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " confidence="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-wide v2, v2, Lcom/cq/duel/core/Vision$Result;->confidence:D

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tickets="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v0, v0, Lcom/cq/duel/core/Vision$Result;->ticketState:Lcom/cq/duel/core/TicketState;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    :cond_8
    return-void
.end method

.method private traceOwner(Ljava/lang/String;)V
    .locals 3

    .line 245
    iget-object v0, p0, Lcom/cq/popo/PopoService;->lastOwner:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/cq/popo/PopoService;->lastOwner:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "duel"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "owner="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method bind(Lcom/cq/popo/GameWindowPolicy$Candidate;)V
    .locals 5

    .line 95
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    iget-object v0, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/cq/popo/PopoService;->packageName:Ljava/lang/String;

    iget v0, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    iput v0, p0, Lcom/cq/popo/PopoService;->windowId:I

    .line 96
    new-instance v0, Lcom/cq/popo/PaneGeometry;

    new-instance v1, Landroid/graphics/Rect;

    iget v2, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v3, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v4, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget p1, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v0, v1}, Lcom/cq/popo/PaneGeometry;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/PopoService;->visible:Z

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    .line 97
    const-string p1, "\ucc3d \uc5f0\uacb0 \uc644\ub8cc \u00b7 \uc2dc\uc791\uc744 \ub204\ub974\uc138\uc694"

    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    .line 98
    return-void
.end method

.method public canonicalOverlay()Landroid/graphics/Rect;
    .locals 7

    .line 144
    iget-object v0, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    iget-object v1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v1}, Lcom/cq/popo/MultiService;->overlayBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 145
    if-eqz v0, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    invoke-virtual {v0}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0

    .line 147
    :cond_1
    new-instance v2, Landroid/graphics/Rect;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Lcom/cq/popo/PaneGeometry;->canonicalX(F)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget v4, v1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Lcom/cq/popo/PaneGeometry;->canonicalY(F)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    iget v5, v1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    .line 148
    invoke-virtual {v0, v5}, Lcom/cq/popo/PaneGeometry;->canonicalX(F)F

    move-result v5

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/cq/popo/PaneGeometry;->canonicalY(F)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-direct {v2, v3, v4, v5, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 147
    return-object v2

    .line 145
    :cond_2
    :goto_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0
.end method

.method close()V
    .locals 1

    .line 141
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->close()V

    return-void
.end method

.method public cycles()I
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v0, v0, Lcom/cq/popo/core/Controller;->cycles:I

    return v0
.end method

.method public dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z
    .locals 7

    .line 92
    new-instance v5, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/PopoService;)V

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/cq/popo/PopoService;->submitGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z

    move-result p1

    return p1
.end method

.method dueAt()J
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->dueAt:J

    return-wide v0
.end method

.method public duelAccepts(ILjava/lang/String;)Z
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/PopoDuelBridge;->acceptsHost(ILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public duelIsActive()Z
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->active()Z

    move-result v0

    return v0
.end method

.method public duelPauseForQuiz()V
    .locals 4

    .line 138
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->pauseForQuiz()V

    return-void
.end method

.method farmOwnership()J
    .locals 2

    .line 79
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    return-wide v0
.end method

.method frameReady(Lcom/cq/popo/PopoService$FrameRequest;Lcom/cq/popo/core/Observation;)V
    .locals 16

    .line 196
    move-object/from16 v11, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    invoke-virtual/range {p1 .. p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "frame"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "discarded current=false"

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 197
    :cond_0
    const/16 v1, 0x1c2

    if-nez v9, :cond_1

    const-string v0, "\ud654\uba74 \ud310\ub3c5 \uc7ac\ud655\uc778 \uc911"

    invoke-virtual {v11, v0, v1}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void

    .line 198
    :cond_1
    iget-wide v2, v0, Lcom/cq/popo/PopoService$FrameRequest;->capturedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_19

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/cq/popo/PopoService$FrameRequest;->capturedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x708

    cmp-long v2, v2, v4

    if-ltz v2, :cond_2

    goto/16 :goto_8

    .line 199
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/PopoService;->physicalAllowed()Z

    move-result v2

    if-nez v2, :cond_3

    const-string v0, "\ucc3d \uc0c1\ud0dc \uc7ac\ud655\uc778 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    invoke-virtual {v11, v0, v1}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void

    .line 200
    :cond_3
    invoke-direct {v11, v9, v0}, Lcom/cq/popo/PopoService;->traceFrameState(Lcom/cq/popo/core/Observation;Lcom/cq/popo/PopoService$FrameRequest;)V

    .line 201
    new-instance v10, Landroid/graphics/Rect;

    const/16 v1, 0x492

    const/16 v2, 0x21c

    const/4 v12, 0x0

    invoke-direct {v10, v12, v12, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 202
    iget-object v1, v11, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    iget v2, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    invoke-virtual {v1, v2, v9, v10}, Lcom/cq/popo/PopoQuizBridge;->onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z

    move-result v1

    const-wide/16 v2, 0x1

    if-eqz v1, :cond_5

    .line 203
    iget-object v0, v11, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->ownsInput()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "quiz"

    invoke-direct {v11, v0}, Lcom/cq/popo/PopoService;->traceOwner(Ljava/lang/String;)V

    iget-wide v0, v11, Lcom/cq/popo/PopoService;->actionEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, v11, Lcom/cq/popo/PopoService;->actionEpoch:J

    invoke-direct {v11, v12}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-object v0, v11, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture;->reset()V

    goto :goto_0

    .line 204
    :cond_4
    const-string v0, "frame-wait"

    invoke-direct {v11, v0}, Lcom/cq/popo/PopoService;->traceOwner(Ljava/lang/String;)V

    const-string v0, "\ucd5c\uc2e0 \uac8c\uc784 \ud654\uba74 \ub300\uae30"

    const/16 v1, 0x12c

    invoke-direct {v11, v0, v1}, Lcom/cq/popo/PopoService;->deferCapture(Ljava/lang/String;I)V

    .line 205
    :goto_0
    return-void

    .line 207
    :cond_5
    iget-object v1, v11, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    iget v4, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    invoke-virtual {v1, v4, v9, v10}, Lcom/cq/popo/PopoDuelBridge;->onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "duel"

    invoke-direct {v11, v0}, Lcom/cq/popo/PopoService;->traceOwner(Ljava/lang/String;)V

    iget-wide v0, v11, Lcom/cq/popo/PopoService;->actionEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, v11, Lcom/cq/popo/PopoService;->actionEpoch:J

    invoke-direct {v11, v12}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-object v0, v11, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture;->reset()V

    return-void

    .line 208
    :cond_6
    iget-object v1, v9, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    iget v4, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    invoke-static {v1, v4, v5, v6}, Lcom/cq/popo/DuelMenuProtection;->protects(Lcom/cq/popo/DuelSnapshot;IJ)Z

    move-result v1

    const/16 v13, 0x15e

    if-eqz v1, :cond_8

    .line 209
    const-string v0, "duel-menu-protected"

    invoke-direct {v11, v0}, Lcom/cq/popo/PopoService;->traceOwner(Ljava/lang/String;)V

    iget-wide v0, v11, Lcom/cq/popo/PopoService;->actionEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, v11, Lcom/cq/popo/PopoService;->actionEpoch:J

    invoke-direct {v11, v12}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-object v0, v11, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture;->reset()V

    iget-object v0, v11, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    .line 210
    invoke-static/range {p0 .. p0}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "\uacb0\ud22c\uc7a5 \ud654\uba74 \ud655\uc778 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    goto :goto_1

    :cond_7
    const-string v0, "\uacb0\ud22c OFF \u00b7 \uacb0\ud22c\uc7a5 \ud654\uba74 \uc720\uc9c0"

    :goto_1
    invoke-virtual {v11, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void

    .line 212
    :cond_8
    const-string v1, "farm"

    invoke-direct {v11, v1}, Lcom/cq/popo/PopoService;->traceOwner(Ljava/lang/String;)V

    .line 213
    iget v1, v0, Lcom/cq/popo/PopoService$FrameRequest;->stageChoice:I

    iget v2, v11, Lcom/cq/popo/PopoService;->targetStage:I

    if-eq v1, v2, :cond_a

    iget v1, v0, Lcom/cq/popo/PopoService$FrameRequest;->stageChoice:I

    invoke-static {v1}, Lcom/cq/popo/ChallengeStages;->east(I)Z

    move-result v1

    if-nez v1, :cond_9

    iget v1, v11, Lcom/cq/popo/PopoService;->targetStage:I

    invoke-static {v1}, Lcom/cq/popo/ChallengeStages;->east(I)Z

    move-result v1

    if-eqz v1, :cond_a

    :cond_9
    const/16 v0, 0x64

    invoke-virtual {v11, v0}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void

    .line 214
    :cond_a
    iget-object v1, v11, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    if-eqz v1, :cond_c

    .line 217
    iget-object v0, v11, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    iget-boolean v0, v0, Lcom/cq/popo/PopoService$PendingFarm;->accepted:Z

    if-nez v0, :cond_b

    iget-object v0, v11, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    iget-object v0, v0, Lcom/cq/popo/PopoService$PendingFarm;->fence:Lcom/cq/popo/PaneActionFence;

    iget-object v1, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cq/popo/PaneActionFence;->observe(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, v11, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    const/4 v1, 0x1

    invoke-virtual {v0, v12, v1}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    goto :goto_2

    .line 218
    :cond_b
    invoke-virtual {v11, v13}, Lcom/cq/popo/PopoService;->schedule(I)V

    .line 219
    :goto_2
    return-void

    .line 221
    :cond_c
    iget-object v1, v11, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    iget-object v2, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1, v2}, Lcom/cq/popo/PopoTownGesture;->onObservation(Lcom/cq/popo/core/Observation$Screen;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v11, v13}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void

    .line 224
    :cond_d
    iget-wide v1, v0, Lcom/cq/popo/PopoService$FrameRequest;->capturedAt:J

    iget-wide v3, v11, Lcom/cq/popo/PopoService;->farmReadyAfter:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_e

    iget-wide v0, v11, Lcom/cq/popo/PopoService;->farmReadyAfter:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x64

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {v11, v0}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void

    .line 225
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 226
    iget-object v1, v11, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    iget-object v2, v11, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget-object v3, v0, Lcom/cq/popo/PopoService$FrameRequest;->shopSample:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Lcom/cq/popo/ShopScanGuard$Sample;

    const-string v3, "SHOP"

    iget-object v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->rawFarmScreen:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iget v6, v0, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    move-object/from16 v3, p2

    move-wide v7, v14

    invoke-virtual/range {v1 .. v8}, Lcom/cq/popo/ShopScanGuard;->beforeCore(Lcom/cq/popo/core/Controller;Lcom/cq/popo/core/Observation;Lcom/cq/popo/ShopScanGuard$Sample;ZFJ)V

    .line 227
    iget-object v1, v11, Lcom/cq/popo/PopoService;->delegateCount:Lcom/cq/popo/DelegateCountDrag;

    iget-object v2, v11, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4, v9}, Lcom/cq/popo/DelegateCountDrag;->next(Lcom/cq/popo/core/Controller;JLcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    move-result-object v1

    .line 228
    iget-object v2, v11, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    invoke-virtual {v2, v9, v1, v14, v15}, Lcom/cq/popo/ShopScanGuard;->afterCore(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Action;J)Lcom/cq/popo/core/Action;

    move-result-object v1

    .line 229
    iget-object v2, v11, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    invoke-virtual {v2}, Lcom/cq/popo/ShopScanGuard;->note()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v8, "shop-scroll"

    if-nez v3, :cond_f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v11, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "guard "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    :cond_f
    iget-object v2, v11, Lcom/cq/popo/PopoService;->challengeStages:Lcom/cq/popo/ChallengeStageAdapter;

    if-eqz v2, :cond_10

    iget v2, v11, Lcom/cq/popo/PopoService;->targetStage:I

    invoke-static {v1, v9, v2}, Lcom/cq/popo/ChallengeStageAdapter;->relabel(Lcom/cq/popo/core/Action;Lcom/cq/popo/core/Observation;I)Lcom/cq/popo/core/Action;

    move-result-object v1

    :cond_10
    move-object v14, v1

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoService;->persist()V

    .line 231
    const-string v1, "state"

    invoke-virtual {v11, v1, v12}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v2}, Lcom/cq/popo/core/Observation$Screen;->name()Ljava/lang/String;

    move-result-object v2

    const-string v3, "screen"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 232
    iget-object v1, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    const-string v3, " target="

    const-string v4, " kind="

    if-eq v1, v2, :cond_12

    iget-object v1, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v1, v2, :cond_11

    goto :goto_3

    :cond_11
    move-object v15, v14

    goto/16 :goto_4

    :cond_12
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v11, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "decision screen="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v14, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v14, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " tickets="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v11, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v5, v5, Lcom/cq/popo/core/Controller;->tickets:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " keys="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v11, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v5, v5, Lcom/cq/popo/core/Controller;->keys:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " cycles="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v11, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v5, v5, Lcom/cq/popo/core/Controller;->cycles:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " frameAge="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    move-object v15, v14

    iget-wide v13, v0, Lcom/cq/popo/PopoService$FrameRequest;->capturedAt:J

    sub-long/2addr v5, v13

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " offset="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "action"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v11, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "screen="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object v13, v15

    iget-object v4, v13, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v13, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " x="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v13, Lcom/cq/popo/core/Action;->x:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " y="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v13, Lcom/cq/popo/core/Action;->y:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " x2="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v13, Lcom/cq/popo/core/Action;->x2:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " y2="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v13, Lcom/cq/popo/core/Action;->y2:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " farmOffsetX="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " message="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v13, Lcom/cq/popo/core/Action;->message:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v13, Lcom/cq/popo/core/Action;->message:Ljava/lang/String;

    invoke-virtual {v11, v1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    .line 234
    iget-object v1, v13, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v2, Lcom/cq/popo/core/Action$Kind;->NONE:Lcom/cq/popo/core/Action$Kind;

    if-ne v1, v2, :cond_13

    iget v0, v13, Lcom/cq/popo/core/Action;->delay:I

    invoke-virtual {v11, v0}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void

    .line 235
    :cond_13
    iget-object v2, v11, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    iget v3, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    iget v6, v9, Lcom/cq/popo/core/Observation;->width:F

    iget v7, v9, Lcom/cq/popo/core/Observation;->height:F

    move-object v4, v13

    move-object v5, v10

    invoke-virtual/range {v2 .. v7}, Lcom/cq/popo/PopoTownGesture;->onAction(ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    .line 236
    :cond_14
    iget-object v1, v11, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    invoke-virtual {v1, v9, v13}, Lcom/cq/popo/ShopScanGuard;->virtual(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Action;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "guard virtual-swipe"

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x15e

    invoke-virtual {v11, v0}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void

    .line 241
    :cond_15
    iget-object v1, v11, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    invoke-virtual {v1, v13}, Lcom/cq/popo/ShopScanGuard;->canonicalTap(Lcom/cq/popo/core/Action;)Z

    move-result v1

    .line 242
    new-instance v14, Lcom/cq/popo/PopoService$PendingFarm;

    iget v2, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    if-eqz v1, :cond_16

    const v3, 0x44924000    # 1170.0f

    goto :goto_5

    :cond_16
    iget v3, v9, Lcom/cq/popo/core/Observation;->width:F

    :goto_5
    move v4, v3

    if-eqz v1, :cond_17

    const/high16 v3, 0x44070000    # 540.0f

    goto :goto_6

    :cond_17
    iget v3, v9, Lcom/cq/popo/core/Observation;->height:F

    :goto_6
    move v5, v3

    iget-wide v6, v0, Lcom/cq/popo/PopoService$FrameRequest;->capturedAt:J

    iget-object v3, v9, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v3}, Lcom/cq/popo/core/Observation$Screen;->name()Ljava/lang/String;

    move-result-object v8

    if-eqz v1, :cond_18

    const/4 v0, 0x0

    goto :goto_7

    :cond_18
    iget v0, v0, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    :goto_7
    move v10, v0

    invoke-static/range {p2 .. p2}, Lcom/cq/popo/ChallengeStageAdapter;->stageSelection(Lcom/cq/popo/core/Observation;)Z

    move-result v15

    move-object v0, v14

    move-object/from16 v1, p0

    move-object v3, v13

    move v9, v10

    move v10, v15

    invoke-direct/range {v0 .. v10}, Lcom/cq/popo/PopoService$PendingFarm;-><init>(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;FFJLjava/lang/String;FZ)V

    iput-object v14, v11, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    .line 243
    iget-object v0, v11, Lcom/cq/popo/PopoService;->main:Landroid/os/Handler;

    iget-object v1, v11, Lcom/cq/popo/PopoService;->pendingFarm:Lcom/cq/popo/PopoService$PendingFarm;

    iget-object v2, v11, Lcom/cq/popo/PopoService;->entropy:Ljava/util/Random;

    const/16 v3, 0x259

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit16 v2, v2, 0xc8

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/16 v0, 0x15e

    invoke-virtual {v11, v0}, Lcom/cq/popo/PopoService;->schedule(I)V

    .line 244
    return-void

    .line 198
    :cond_19
    :goto_8
    const-string v0, "\ud654\uba74 \ud310\ub3c5 \uc9c0\uc5f0 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    invoke-direct {v11, v0, v1}, Lcom/cq/popo/PopoService;->deferCapture(Ljava/lang/String;I)V

    return-void
.end method

.method frameRequest()Lcom/cq/popo/PopoService$FrameRequest;
    .locals 8

    .line 142
    new-instance v7, Lcom/cq/popo/PopoService$FrameRequest;

    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v2

    iget-wide v3, p0, Lcom/cq/popo/PopoService;->generation:J

    iget-object v5, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->canonicalOverlay()Landroid/graphics/Rect;

    move-result-object v6

    move-object v0, v7

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/PopoService$FrameRequest;-><init>(Lcom/cq/popo/PopoService;IJLcom/cq/popo/PaneGeometry;Landroid/graphics/Rect;)V

    return-object v7
.end method

.method public generation()J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    return-wide v0
.end method

.method public geometry()Lcom/cq/popo/PaneGeometry;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    return-object v0
.end method

.method public getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    .locals 1

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-slot"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1, p2}, Landroid/content/ContextWrapper;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method inspect(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;J)Lcom/cq/popo/core/Observation;
    .locals 24

    .line 168
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v8, p2

    invoke-virtual/range {p1 .. p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v1

    const/4 v10, 0x0

    if-nez v1, :cond_0

    return-object v10

    .line 169
    :cond_0
    move-wide/from16 v11, p4

    iput-wide v11, v9, Lcom/cq/popo/PopoService$FrameRequest;->capturedAt:J

    .line 170
    new-instance v3, Landroid/graphics/Rect;

    const/4 v13, 0x0

    const/16 v14, 0x492

    const/16 v15, 0x21c

    invoke-direct {v3, v13, v13, v14, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 171
    iget-object v1, v0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    iget-object v4, v9, Lcom/cq/popo/PopoService$FrameRequest;->controls:Landroid/graphics/Rect;

    iget-object v7, v9, Lcom/cq/popo/PopoService$FrameRequest;->quizToken:Lcom/cq/popo/QuizCaptureSession$Token;

    move-object/from16 v2, p2

    move-wide/from16 v5, p4

    invoke-virtual/range {v1 .. v7}, Lcom/cq/popo/QuizSnapshot$Recognition;->capture(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;JLcom/cq/popo/QuizCaptureSession$Token;)Lcom/cq/popo/QuizSnapshot;

    move-result-object v1

    .line 173
    iget-object v2, v1, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-boolean v2, v2, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    new-instance v2, Lcom/cq/popo/core/Observation;

    sget-object v4, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {v2, v4}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    move-object v10, v2

    goto/16 :goto_0

    .line 175
    :cond_1
    const v2, 0x44400555

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 176
    const/16 v4, 0x163

    invoke-static {v8, v2, v4, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 178
    mul-int/lit16 v6, v2, 0x163

    :try_start_0
    new-array v6, v6, [I

    const/16 v21, 0x0

    const/16 v23, 0x163

    const/16 v18, 0x0

    const/16 v20, 0x0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move/from16 v19, v2

    move/from16 v22, v2

    invoke-virtual/range {v16 .. v23}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 179
    new-instance v7, Lcom/cq/popo/core/RgbImage;

    invoke-direct {v7, v2, v4, v6}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    .line 180
    iget-object v6, v9, Lcom/cq/popo/PopoService$FrameRequest;->controls:Landroid/graphics/Rect;

    .line 181
    invoke-virtual {v6}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_2

    iget v3, v6, Landroid/graphics/Rect;->left:I

    mul-int/2addr v3, v2

    div-int/2addr v3, v14

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v10, v6, Landroid/graphics/Rect;->top:I

    mul-int/2addr v10, v4

    div-int/2addr v10, v15

    invoke-static {v13, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget v13, v6, Landroid/graphics/Rect;->right:I

    mul-int/2addr v13, v2

    add-int/lit16 v13, v13, 0x491

    div-int/2addr v13, v14

    invoke-static {v2, v13}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    mul-int/2addr v6, v4

    add-int/lit16 v6, v6, 0x21b

    div-int/2addr v6, v15

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v7, v3, v10, v2, v4}, Lcom/cq/popo/core/RgbImage;->maskRect(IIII)V

    .line 182
    :cond_2
    iget-object v2, v0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    invoke-virtual {v2, v7}, Lcom/cq/popo/core/Recognizer;->inspect(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation;

    move-result-object v2

    iget-object v3, v2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v3}, Lcom/cq/popo/core/Observation$Screen;->name()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v9, Lcom/cq/popo/PopoService$FrameRequest;->rawFarmScreen:Ljava/lang/String;

    .line 183
    iget-object v3, v0, Lcom/cq/popo/PopoService;->shopViewport:Lcom/cq/popo/ShopViewportAdapter;

    .line 184
    if-eqz v3, :cond_3

    invoke-virtual {v3, v7, v2}, Lcom/cq/popo/ShopViewportAdapter;->inspect(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/ShopViewportAdapter$Result;

    move-result-object v2

    iget-object v3, v2, Lcom/cq/popo/ShopViewportAdapter$Result;->observation:Lcom/cq/popo/core/Observation;

    iget v2, v2, Lcom/cq/popo/ShopViewportAdapter$Result;->offsetX:F

    iput v2, v9, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    move-object v2, v3

    .line 185
    :cond_3
    iget-object v3, v0, Lcom/cq/popo/PopoService;->farmBattle:Lcom/cq/popo/FarmBattleAdapter;

    if-eqz v3, :cond_4

    invoke-virtual {v3, v7, v2}, Lcom/cq/popo/FarmBattleAdapter;->refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;

    move-result-object v2

    .line 186
    :cond_4
    iget-object v3, v0, Lcom/cq/popo/PopoService;->challengeStages:Lcom/cq/popo/ChallengeStageAdapter;

    if-eqz v3, :cond_5

    iget v4, v9, Lcom/cq/popo/PopoService$FrameRequest;->stageChoice:I

    invoke-virtual {v3, v7, v2, v4}, Lcom/cq/popo/ChallengeStageAdapter;->refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;I)Lcom/cq/popo/core/Observation;

    move-result-object v2

    .line 187
    :cond_5
    iget-object v3, v0, Lcom/cq/popo/PopoService;->townMerchant:Lcom/cq/popo/TownMerchantAdapter;

    if-eqz v3, :cond_6

    invoke-virtual {v3, v7, v2}, Lcom/cq/popo/TownMerchantAdapter;->refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;

    move-result-object v2

    .line 188
    :cond_6
    iget-object v3, v2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v4, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne v3, v4, :cond_7

    iget v3, v9, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    invoke-static {v7, v3}, Lcom/cq/popo/ShopScanGuard;->capture(Lcom/cq/popo/core/RgbImage;F)Lcom/cq/popo/ShopScanGuard$Sample;

    move-result-object v3

    iput-object v3, v9, Lcom/cq/popo/PopoService$FrameRequest;->shopSample:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    :cond_7
    if-eq v5, v8, :cond_8

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 191
    :cond_8
    move-object v10, v2

    :goto_0
    iput-object v1, v10, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    .line 192
    iget v4, v9, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    iget-object v7, v9, Lcom/cq/popo/PopoService$FrameRequest;->controls:Landroid/graphics/Rect;

    iget-object v1, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v1, v2, :cond_9

    const/16 v16, 0x1

    goto :goto_1

    :cond_9
    const/16 v16, 0x0

    :goto_1
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v5, p4

    move/from16 v8, v16

    invoke-static/range {v1 .. v8}, Lcom/cq/popo/DuelSnapshot;->capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;Z)Lcom/cq/popo/DuelSnapshot;

    move-result-object v0

    iput-object v0, v10, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    .line 193
    invoke-virtual/range {p1 .. p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_2

    :cond_a
    const/4 v10, 0x0

    :goto_2
    return-object v10

    .line 189
    :catchall_0
    move-exception v0

    if-eq v5, v8, :cond_b

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    :cond_b
    throw v0
.end method

.method public isSafePath(Landroid/graphics/Path;)Z
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    .line 84
    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/cq/popo/PaneGeometry;->containsCanonicalPath(Landroid/graphics/Path;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0, p1}, Lcom/cq/popo/PaneGeometry;->canonicalToScreen(Landroid/graphics/Path;)Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cq/popo/MultiService;->pathAvoidsOverlay(Landroid/graphics/Path;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0, p1}, Lcom/cq/popo/PaneGeometry;->canonicalToScreen(Landroid/graphics/Path;)Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Lcom/cq/popo/MultiService;->pathAvoidsOcclusion(Lcom/cq/popo/PopoService;Landroid/graphics/Path;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public keys()I
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v0, v0, Lcom/cq/popo/core/Controller;->keys:I

    return v0
.end method

.method synthetic lambda$dispatchGesture$0$com-cq-popo-PopoService()Z
    .locals 1

    .line 92
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->physicalAllowed()Z

    move-result v0

    return v0
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0, p1}, Lcom/cq/popo/PopoDuelBridge;->onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method

.method public physicalAllowed()Z
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0, p0}, Lcom/cq/popo/MultiService;->slotAllowed(Lcom/cq/popo/PopoService;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public quizCurrentBounds()Landroid/graphics/Rect;
    .locals 4

    .line 80
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/Rect;

    const/16 v1, 0x492

    const/16 v2, 0x21c

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    :goto_0
    return-object v0
.end method

.method public quizRecognition()Lcom/cq/popo/QuizSnapshot$Recognition;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    return-object v0
.end method

.method public resetCounters()V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->resetCounters()V

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->persist()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    return-void
.end method

.method public running()Z
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v0

    return v0
.end method

.method schedule(I)V
    .locals 4

    .line 260
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const/16 v2, 0x64

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->dueAt:J

    iget-object p1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {p1}, Lcom/cq/popo/MultiService;->wakeCapture()V

    return-void
.end method

.method scheduleQuizCapture(I)V
    .locals 2

    .line 262
    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->schedule(I)V

    iget-object p1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->dueAt:J

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/MultiService;->wakeCaptureAt(J)V

    return-void
.end method

.method selectedPackage()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/cq/popo/PopoService;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public setTargetStage(I)V
    .locals 2

    .line 135
    iput p1, p0, Lcom/cq/popo/PopoService;->targetStage:I

    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-static {p1}, Lcom/cq/popo/ChallengeStages;->coreStage(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/Controller;->setTargetStage(I)V

    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "target_stage"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public startRun()V
    .locals 4

    .line 121
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    if-nez v0, :cond_1

    const-string v0, "\uc778\uc2dd \uc790\ub8cc \uc900\ube44 \uc911"

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void

    .line 123
    :cond_1
    iget v0, p0, Lcom/cq/popo/PopoService;->windowId:I

    if-ltz v0, :cond_5

    iget-object v0, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    if-nez v0, :cond_2

    goto/16 :goto_1

    .line 124
    :cond_2
    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/MultiGestureBroker;->ready()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/MultiGestureBroker;->reset()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "\uc774\uc804 \ud130\uce58 \ud574\uc81c \ud655\uc778 \uc911 \u00b7 \uc7a0\uc2dc \ub4a4 \uc2dc\uc791\ud558\uc138\uc694"

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void

    .line 125
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "run"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start window="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/cq/popo/PopoService;->windowId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pkg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/cq/popo/PopoService;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " visible="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    iget-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/cq/popo/MultiGestureBroker;->cancel(Lcom/cq/popo/PopoService;)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    invoke-virtual {v0}, Lcom/cq/popo/core/Recognizer;->resetTracking()V

    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "target_stage"

    const/4 v2, 0x3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/cq/popo/PopoService;->targetStage:I

    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, p0, Lcom/cq/popo/PopoService;->targetStage:I

    invoke-static {v1}, Lcom/cq/popo/ChallengeStages;->coreStage(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/Controller;->setTargetStage(I)V

    .line 127
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->start()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->delegateCount:Lcom/cq/popo/DelegateCountDrag;

    invoke-virtual {v0}, Lcom/cq/popo/DelegateCountDrag;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    invoke-virtual {v0}, Lcom/cq/popo/ShopScanGuard;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    iget-object v1, p0, Lcom/cq/popo/PopoService;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/SessionGate;->start(Ljava/lang/String;)I

    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    invoke-virtual {v0}, Lcom/cq/popo/QuizSnapshot$Recognition;->resetRecognition()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture;->reset()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->farmReadyAfter:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->dueAt:J

    .line 128
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\uac8c\uc784 \ud654\uba74 \ud655\uc778 \uc911"

    goto :goto_0

    :cond_4
    const-string v0, "\uc120\ud0dd\ud55c \uac8c\uc784 \ucc3d \ub300\uae30 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    :goto_0
    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->wakeCapture()V

    .line 129
    return-void

    .line 123
    :cond_5
    :goto_1
    const-string v0, "\ucc3d \uc5f0\uacb0\uc5d0\uc11c \ud45c\uc2dc \uc911\uc778 \ud06c\ud018 \ucc3d\uc744 \uc120\ud0dd\ud558\uc138\uc694"

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method status(Ljava/lang/String;)V
    .locals 3

    .line 263
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoService;->status:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "action"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iput-object p1, p0, Lcom/cq/popo/PopoService;->status:Ljava/lang/String;

    :cond_1
    iget-object p1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {p1}, Lcom/cq/popo/MultiService;->refreshPanel()V

    return-void
.end method

.method public statusText()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/cq/popo/PopoService;->status:Ljava/lang/String;

    return-object v0
.end method

.method public stopAndHidePanel()V
    .locals 0

    .line 134
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    return-void
.end method

.method public stopRun()V
    .locals 4

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "run"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "stop"

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->stop()V

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->actionEpoch:J

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/cq/popo/MultiGestureBroker;->cancel(Lcom/cq/popo/PopoService;)V

    .line 132
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->stop()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->delegateCount:Lcom/cq/popo/DelegateCountDrag;

    invoke-virtual {v0}, Lcom/cq/popo/DelegateCountDrag;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->shopGuard:Lcom/cq/popo/ShopScanGuard;

    invoke-virtual {v0}, Lcom/cq/popo/ShopScanGuard;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    invoke-virtual {v0}, Lcom/cq/popo/QuizSnapshot$Recognition;->resetRecognition()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture;->reset()V

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->persist()V

    const-string v0, "\uc815\uc9c0"

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    .line 133
    return-void
.end method

.method public submitGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z
    .locals 9

    .line 88
    iget-object v0, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object v1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/cq/popo/MultiGestureBroker;->submit(Lcom/cq/popo/PopoService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z

    move-result p1

    return p1
.end method

.method templates(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 64
    new-instance v0, Lcom/cq/popo/ShopViewportAdapter;

    invoke-direct {v0, p1}, Lcom/cq/popo/ShopViewportAdapter;-><init>(Ljava/util/Map;)V

    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/PopoService;->templates(Ljava/util/Map;Lcom/cq/popo/ShopViewportAdapter;)V

    return-void
.end method

.method templates(Ljava/util/Map;Lcom/cq/popo/ShopViewportAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;",
            "Lcom/cq/popo/ShopViewportAdapter;",
            ")V"
        }
    .end annotation

    .line 65
    iput-object p2, p0, Lcom/cq/popo/PopoService;->shopViewport:Lcom/cq/popo/ShopViewportAdapter;

    new-instance p2, Lcom/cq/popo/FarmBattleAdapter;

    invoke-direct {p2, p1}, Lcom/cq/popo/FarmBattleAdapter;-><init>(Ljava/util/Map;)V

    iput-object p2, p0, Lcom/cq/popo/PopoService;->farmBattle:Lcom/cq/popo/FarmBattleAdapter;

    new-instance p2, Lcom/cq/popo/ChallengeStageAdapter;

    invoke-direct {p2, p1}, Lcom/cq/popo/ChallengeStageAdapter;-><init>(Ljava/util/Map;)V

    iput-object p2, p0, Lcom/cq/popo/PopoService;->challengeStages:Lcom/cq/popo/ChallengeStageAdapter;

    new-instance p2, Lcom/cq/popo/TownMerchantAdapter;

    invoke-direct {p2, p1}, Lcom/cq/popo/TownMerchantAdapter;-><init>(Ljava/util/Map;)V

    iput-object p2, p0, Lcom/cq/popo/PopoService;->townMerchant:Lcom/cq/popo/TownMerchantAdapter;

    new-instance p2, Lcom/cq/popo/core/Recognizer;

    invoke-direct {p2, p1}, Lcom/cq/popo/core/Recognizer;-><init>(Ljava/util/Map;)V

    iput-object p2, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    const-string p1, "\uc900\ube44 \uc644\ub8cc \u00b7 \uac8c\uc784 \ud654\uba74\uc5d0\uc11c \uc2dc\uc791"

    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method public tickets()I
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v0, v0, Lcom/cq/popo/core/Controller;->tickets:I

    return v0
.end method

.method unavailable(Ljava/lang/String;I)V
    .locals 4

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unavailable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " visible="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " generation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/cq/popo/PopoService;->generation:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->suspend()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->onUnavailable()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/cq/popo/PopoService;->schedule(I)V

    .line 259
    return-void
.end method

.method updateOcclusion(Lcom/cq/popo/PaneOcclusion;)V
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/cq/popo/PopoService;->occlusion:Lcom/cq/popo/PaneOcclusion;

    iput-object p1, p0, Lcom/cq/popo/PopoService;->occlusion:Lcom/cq/popo/PaneOcclusion;

    .line 101
    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Lcom/cq/popo/PaneOcclusion;->sameMask(Lcom/cq/popo/PaneOcclusion;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 102
    :cond_0
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoService;->generation:J

    iget-object p1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {p1}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/cq/popo/MultiGestureBroker;->cancel(Lcom/cq/popo/PopoService;)V

    iget-object p1, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {p1}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    iget-object p1, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    invoke-virtual {p1}, Lcom/cq/popo/QuizSnapshot$Recognition;->resetRecognition()V

    iget-object p1, p0, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {p1}, Lcom/cq/popo/PopoTownGesture;->reset()V

    iget-object p1, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {p1}, Lcom/cq/popo/PopoDuelBridge;->onUnavailable()V

    iget-object p1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {p1}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    .line 104
    :cond_1
    return-void
.end method

.method updateWindow(Lcom/cq/popo/GameWindowPolicy$Candidate;Z)V
    .locals 8

    .line 107
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v0

    .line 108
    :goto_0
    iget-boolean v2, p0, Lcom/cq/popo/PopoService;->visible:Z

    if-nez v2, :cond_1

    if-eqz p2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v0

    .line 109
    :goto_1
    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    goto :goto_2

    :cond_2
    new-instance v3, Lcom/cq/popo/PaneGeometry;

    new-instance v4, Landroid/graphics/Rect;

    iget v5, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v6, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v7, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget p1, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v4, v5, v6, v7, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v3, v4}, Lcom/cq/popo/PaneGeometry;-><init>(Landroid/graphics/Rect;)V

    move-object p1, v3

    .line 110
    :goto_2
    iget-object v3, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    if-nez v3, :cond_3

    if-nez p1, :cond_4

    :cond_3
    iget-object v3, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    if-eqz v3, :cond_5

    if-eqz p1, :cond_5

    iget-object v3, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {v3}, Lcom/cq/popo/PaneGeometry;->windowBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {p1}, Lcom/cq/popo/PaneGeometry;->windowBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    :cond_4
    move v0, v1

    .line 111
    :cond_5
    iget-boolean v3, p0, Lcom/cq/popo/PopoService;->visible:Z

    if-ne v3, p2, :cond_6

    if-eqz v0, :cond_9

    .line 112
    :cond_6
    invoke-direct {p0, v1}, Lcom/cq/popo/PopoService;->cancelFarm(Z)V

    iget-wide v3, p0, Lcom/cq/popo/PopoService;->generation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/cq/popo/PopoService;->generation:J

    iget-object v1, p0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    invoke-virtual {v1}, Lcom/cq/popo/MultiService;->broker()Lcom/cq/popo/MultiGestureBroker;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/cq/popo/MultiGestureBroker;->cancel(Lcom/cq/popo/PopoService;)V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v1}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->recognition:Lcom/cq/popo/QuizSnapshot$Recognition;

    invoke-virtual {v1}, Lcom/cq/popo/QuizSnapshot$Recognition;->resetRecognition()V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->townGesture:Lcom/cq/popo/PopoTownGesture;

    invoke-virtual {v1}, Lcom/cq/popo/PopoTownGesture;->reset()V

    .line 113
    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->onGeometryChanged()V

    goto :goto_3

    :cond_7
    if-nez p2, :cond_8

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->onUnavailable()V

    .line 114
    :cond_8
    :goto_3
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    .line 116
    :cond_9
    iput-object p1, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    iput-boolean p2, p0, Lcom/cq/popo/PopoService;->visible:Z

    .line 117
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->running()Z

    move-result p1

    if-eqz p1, :cond_a

    if-nez p2, :cond_a

    const-string p1, "\uc120\ud0dd\ud55c \uac8c\uc784 \ucc3d \ub300\uae30 \u00b7 \uc790\ub3d9 \uc785\ub825 \ubcf4\ub958"

    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    goto :goto_4

    .line 118
    :cond_a
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->running()Z

    move-result p1

    if-eqz p1, :cond_b

    if-eqz v2, :cond_b

    const-string p1, "\uac8c\uc784 \ud654\uba74 \ud655\uc778 \uc911"

    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    .line 119
    :cond_b
    :goto_4
    return-void
.end method

.method wantsCapture(J)Z
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PopoService;->dueAt:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public windowId()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/cq/popo/PopoService;->windowId:I

    return v0
.end method

.method public windowVisible()Z
    .locals 1

    .line 69
    iget-boolean v0, p0, Lcom/cq/popo/PopoService;->visible:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService;->geometry:Lcom/cq/popo/PaneGeometry;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
