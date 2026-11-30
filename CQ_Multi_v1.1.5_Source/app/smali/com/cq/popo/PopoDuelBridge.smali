.class public final Lcom/cq/popo/PopoDuelBridge;
.super Ljava/lang/Object;
.source "PopoDuelBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/PopoDuelBridge$StartAttempt;
    }
.end annotation


# static fields
.field private static final ENTRY_CLOSE:Lcom/cq/duel/core/TapTarget;

.field private static final LOADING_POLL_MS:I = 0x15e

.field private static final MODE_CLOSE:Lcom/cq/duel/core/TapTarget;

.field private static final TOWN:Lcom/cq/duel/core/TapTarget;


# instance fields
.field private volatile boutEndedAt:J

.field private volatile boutGeneration:J

.field private volatile capturedAt:J

.field private volatile closed:Z

.field private volatile commandEpoch:J

.field private final config:Lcom/cq/duel/Config;

.field private departedAdmission:Z

.field private final engine:Lcom/cq/duel/core/DuelEngine;

.field private entryAcceptedAt:J

.field private volatile entryAvailability:Lcom/cq/duel/core/TicketState;

.field private entryCountBefore:Ljava/lang/Integer;

.field private foregroundAgain:Z

.field private foregroundBusy:Z

.field private final foregroundWorker:Ljava/util/concurrent/ExecutorService;

.field private gameWasConfirmed:Z

.field private volatile gameWindowId:I

.field private geometryChangedAt:J

.field private volatile geometryGeneration:J

.field private geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

.field private volatile geometryUnverified:Z

.field private volatile height:I

.field private final inputGate:Lcom/cq/duel/core/CombatInputGate;

.field private final inputThread:Landroid/os/HandlerThread;

.field private lastAux:Ljava/lang/String;

.field private lastAuxAt:J

.field private latestFrameAt:J

.field private final main:Landroid/os/Handler;

.field private manualEntryAt:J

.field private manualEntryLatestAt:J

.field private manualEntryState:Lcom/cq/duel/core/TicketState;

.field private volatile overlay:Landroid/graphics/Rect;

.field private volatile pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

.field private final policy:Lcom/cq/popo/DuelWaitPolicy;

.field private probeWindowId:I

.field private probedGeometryGeneration:J

.field private volatile quizPaused:Z

.field private volatile scene:Lcom/cq/duel/core/DuelEngine$Screen;

.field private volatile sceneEpoch:J

.field private final securityTick:Ljava/lang/Runnable;

.field private final service:Lcom/cq/popo/PopoService;

.field private volatile session:I

.field private volatile startedGeneration:J

.field private final tickets:Lcom/cq/duel/core/TicketConsensus;

.field private final touch:Lcom/cq/duel/TouchController;

.field private volatile townDepartureTarget:Lcom/cq/duel/core/TapTarget;

.field private townReturnCandidate:Lcom/cq/duel/core/TapTarget;

.field private townReturnCapturedAt:J

.field private townReturnLatestAt:J

.field private volatile verifiedViewport:Landroid/graphics/Rect;

.field private volatile viewport:Landroid/graphics/Rect;

.field private vision:Lcom/cq/duel/core/Vision;

.field private final visionLock:Ljava/lang/Object;

.field private volatile width:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 74
    new-instance v0, Lcom/cq/duel/core/TapTarget;

    const/high16 v1, 0x43520000    # 210.0f

    const/high16 v2, 0x43f00000    # 480.0f

    const/high16 v3, 0x433e0000    # 190.0f

    const/high16 v4, 0x43e60000    # 460.0f

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    sput-object v0, Lcom/cq/popo/PopoDuelBridge;->TOWN:Lcom/cq/duel/core/TapTarget;

    .line 75
    new-instance v0, Lcom/cq/duel/core/TapTarget;

    const/high16 v1, 0x44640000    # 912.0f

    const/high16 v2, 0x42980000    # 76.0f

    const v3, 0x44618000    # 902.0f

    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    sput-object v0, Lcom/cq/popo/PopoDuelBridge;->ENTRY_CLOSE:Lcom/cq/duel/core/TapTarget;

    .line 76
    new-instance v0, Lcom/cq/duel/core/TapTarget;

    const v1, 0x44812000    # 1033.0f

    const/high16 v2, 0x421c0000    # 39.0f

    const v3, 0x447e4000    # 1017.0f

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    sput-object v0, Lcom/cq/popo/PopoDuelBridge;->MODE_CLOSE:Lcom/cq/duel/core/TapTarget;

    return-void
.end method

.method public constructor <init>(Lcom/cq/popo/PopoService;)V
    .locals 1

    .line 78
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/cq/popo/PopoDuelBridge;-><init>(Lcom/cq/popo/PopoService;Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method

.method constructor <init>(Lcom/cq/popo/PopoService;Ljava/util/concurrent/ExecutorService;)V
    .locals 6

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/cq/duel/core/CombatInputGate;

    invoke-direct {v0}, Lcom/cq/duel/core/CombatInputGate;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    .line 28
    new-instance v0, Lcom/cq/duel/core/DuelEngine;

    invoke-direct {v0}, Lcom/cq/duel/core/DuelEngine;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    .line 29
    new-instance v0, Lcom/cq/duel/core/TicketConsensus;

    invoke-direct {v0}, Lcom/cq/duel/core/TicketConsensus;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    .line 30
    new-instance v0, Lcom/cq/popo/DuelWaitPolicy;

    invoke-direct {v0}, Lcom/cq/popo/DuelWaitPolicy;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    .line 31
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->visionLock:Ljava/lang/Object;

    .line 34
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    .line 35
    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    iput-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 38
    const/4 v2, -0x1

    iput v2, p0, Lcom/cq/popo/PopoDuelBridge;->probeWindowId:I

    .line 39
    iput v2, p0, Lcom/cq/popo/PopoDuelBridge;->gameWindowId:I

    .line 43
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryChangedAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->probedGeometryGeneration:J

    .line 44
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->overlay:Landroid/graphics/Rect;

    .line 45
    const-string v2, ""

    iput-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    .line 46
    const-wide/32 v2, -0x186a0

    iput-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    .line 49
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCapturedAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnLatestAt:J

    .line 50
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAcceptedAt:J

    .line 51
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    .line 52
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->latestFrameAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryLatestAt:J

    .line 53
    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryState:Lcom/cq/duel/core/TicketState;

    .line 72
    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;

    .line 73
    new-instance v0, Lcom/cq/duel/Config;

    invoke-direct {v0}, Lcom/cq/duel/Config;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->config:Lcom/cq/duel/Config;

    .line 533
    new-instance v0, Lcom/cq/popo/PopoDuelBridge$1;

    invoke-direct {v0, p0}, Lcom/cq/popo/PopoDuelBridge$1;-><init>(Lcom/cq/popo/PopoDuelBridge;)V

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->securityTick:Ljava/lang/Runnable;

    .line 80
    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    .line 81
    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundWorker:Ljava/util/concurrent/ExecutorService;

    .line 82
    new-instance p2, Landroid/os/HandlerThread;

    const-string v0, "cq-popo-duel-input"

    invoke-direct {p2, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->inputThread:Landroid/os/HandlerThread;

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->inputThread:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->start()V

    .line 83
    new-instance p2, Lcom/cq/duel/TouchController;

    new-instance v2, Landroid/os/Handler;

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda12;-><init>(Lcom/cq/popo/PopoDuelBridge;)V

    new-instance v4, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda13;

    invoke-direct {v4, p0}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda13;-><init>(Lcom/cq/popo/PopoDuelBridge;)V

    new-instance v5, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda14;

    invoke-direct {v5}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda14;-><init>()V

    move-object v0, p2

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/TouchController;-><init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Monitor;)V

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    .line 87
    invoke-static {p1, p0}, Lcom/cq/popo/DuelSnapshot;->register(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoDuelBridge;)V

    .line 88
    invoke-virtual {p0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    .line 89
    return-void
.end method

.method private declared-synchronized acceptedEnter(Ljava/lang/Integer;IJJ)V
    .locals 2

    monitor-enter p0

    .line 484
    :try_start_0
    invoke-direct {p0, p2}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/cq/popo/PopoDuelBridge;->session:I

    if-ne v0, p2, :cond_1

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    cmp-long p2, v0, p3

    if-nez p2, :cond_1

    iget-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    cmp-long p2, p2, p5

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object p3, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p2, p3, :cond_1

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p2}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 485
    :cond_0
    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->entryCountBefore:Ljava/lang/Integer;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/cq/popo/PopoDuelBridge;->entryAcceptedAt:J

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p1}, Lcom/cq/popo/DuelWaitPolicy;->pendingAdmission()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 486
    monitor-exit p0

    return-void

    .line 484
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 483
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private acceptedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 6

    .line 428
    iget v1, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->session:I

    iget-wide v2, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iget-wide v4, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->mapping:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/cq/popo/PopoDuelBridge;->startContextCurrent(IJJ)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->combatEpoch()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->combat:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    .line 429
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->pollLoading(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    .line 430
    return-void

    .line 428
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/PopoDuelBridge;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/cq/popo/PopoDuelBridge;)Lcom/cq/popo/DuelWaitPolicy;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    return-object p0
.end method

.method static synthetic access$200(Lcom/cq/popo/PopoDuelBridge;)Z
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/cq/popo/PopoDuelBridge;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    return-void
.end method

.method static synthetic access$400(Lcom/cq/popo/PopoDuelBridge;)Lcom/cq/duel/TouchController;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    return-object p0
.end method

.method static synthetic access$500(Lcom/cq/popo/PopoDuelBridge;)Landroid/os/Handler;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    return-object p0
.end method

.method private adoptManualDuel(Z)V
    .locals 5

    .line 333
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 334
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p1}, Lcom/cq/popo/DuelWaitPolicy;->reset()V

    .line 335
    :cond_0
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v1}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/cq/popo/DuelWaitPolicy;->onManualDuel(Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 336
    :cond_1
    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 337
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {p1}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p1}, Lcom/cq/duel/TouchController;->stop()V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {p1}, Lcom/cq/duel/core/DuelEngine;->reset()V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {p1}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearAdmission()V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    .line 338
    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    const-string p1, ""

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    const-wide/32 v0, -0x186a0

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/PopoDuelBridge;->departedAdmission:Z

    .line 339
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    .line 340
    return-void
.end method

.method private beginLoadedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 8

    .line 447
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->loadingAt:J

    .line 448
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->startAttemptCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-wide v4, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-ltz v4, :cond_1

    iget-wide v4, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    cmp-long v4, v2, v4

    if-lez v4, :cond_1

    cmp-long v4, v2, v0

    if-gtz v4, :cond_1

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x708

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    iget-wide v1, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->combat:J

    .line 449
    invoke-virtual {v0, v1, v2}, Lcom/cq/duel/core/CombatInputGate;->armAfterStart(J)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 450
    :cond_0
    iget-wide v0, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 454
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p1}, Lcom/cq/duel/TouchController;->refreshCombat()V

    .line 455
    return-void

    .line 449
    :cond_1
    :goto_0
    return-void
.end method

.method private blocked(Ljava/lang/String;)V
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0, p1}, Lcom/cq/popo/PopoService;->access$10(Lcom/cq/popo/PopoService;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->currentPendingStart()Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->startedBout()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x15e

    goto :goto_0

    :cond_0
    const/16 v0, 0x1c2

    :goto_0
    invoke-static {p1, v0}, Lcom/cq/popo/PopoService;->access$11(Lcom/cq/popo/PopoService;I)V

    return-void
.end method

.method private declared-synchronized clearAdmission()V
    .locals 2

    monitor-enter p0

    .line 494
    const-wide/16 v0, -0x1

    :try_start_0
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAcceptedAt:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryCountBefore:Ljava/lang/Integer;

    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 494
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private clearManualEntry()V
    .locals 2

    .line 341
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryAt:J

    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryState:Lcom/cq/duel/core/TicketState;

    return-void
.end method

.method private clearTownReturn()V
    .locals 2

    .line 361
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCandidate:Lcom/cq/duel/core/TapTarget;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCapturedAt:J

    return-void
.end method

.method private combatPointsSafe()Z
    .locals 5

    .line 396
    iget v0, p0, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v1, p0, Lcom/cq/popo/PopoDuelBridge;->height:I

    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->config:Lcom/cq/duel/Config;

    iget v2, v2, Lcom/cq/duel/Config;->ax:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->config:Lcom/cq/duel/Config;

    iget v3, v3, Lcom/cq/duel/Config;->ay:I

    int-to-float v3, v3

    invoke-static {v0, v1, v2, v3}, Lcom/cq/duel/core/Coordinates;->referencePoint(IIFF)Lcom/cq/duel/core/Coordinates$Point;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v2, p0, Lcom/cq/popo/PopoDuelBridge;->height:I

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->config:Lcom/cq/duel/Config;

    iget v3, v3, Lcom/cq/duel/Config;->bx:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/cq/popo/PopoDuelBridge;->config:Lcom/cq/duel/Config;

    iget v4, v4, Lcom/cq/duel/Config;->by:I

    int-to-float v4, v4

    invoke-static {v1, v2, v3, v4}, Lcom/cq/duel/core/Coordinates;->referencePoint(IIFF)Lcom/cq/duel/core/Coordinates$Point;

    move-result-object v1

    .line 397
    iget v2, v0, Lcom/cq/duel/core/Coordinates$Point;->x:F

    iget v0, v0, Lcom/cq/duel/core/Coordinates$Point;->y:F

    invoke-direct {p0, v2, v0}, Lcom/cq/popo/PopoDuelBridge;->safePoint(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, v1, Lcom/cq/duel/core/Coordinates$Point;->x:F

    iget v1, v1, Lcom/cq/duel/core/Coordinates$Point;->y:F

    invoke-direct {p0, v0, v1}, Lcom/cq/popo/PopoDuelBridge;->safePoint(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private completedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 4

    .line 433
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->startAttemptCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 434
    :cond_0
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->beginLoadedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->pollLoading(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    .line 435
    return-void

    .line 433
    :cond_1
    :goto_0
    return-void
.end method

.method private confirmedTownReturn(Lcom/cq/duel/core/TapTarget;J)Z
    .locals 4

    .line 363
    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnLatestAt:J

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 364
    :cond_0
    iput-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnLatestAt:J

    .line 365
    if-eqz p1, :cond_4

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/cq/popo/PopoDuelBridge;->safeTarget(Lcom/cq/duel/core/TapTarget;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 366
    :cond_1
    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCandidate:Lcom/cq/duel/core/TapTarget;

    invoke-direct {p0, v2, p1}, Lcom/cq/popo/PopoDuelBridge;->sameTarget(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/core/TapTarget;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 367
    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCandidate:Lcom/cq/duel/core/TapTarget;

    iput-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCapturedAt:J

    return v1

    .line 369
    :cond_2
    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnCapturedAt:J

    sub-long/2addr p2, v2

    const-wide/16 v2, 0x1c2

    cmp-long p1, p2, v2

    if-ltz p1, :cond_3

    move v1, v0

    :cond_3
    return v1

    .line 365
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    return v1
.end method

.method private currentPendingStart()Lcom/cq/popo/PopoDuelBridge$StartAttempt;
    .locals 2

    .line 410
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 411
    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoDuelBridge;->startAttemptIdentityCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private ensureMonitor()V
    .locals 4

    .line 532
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->securityTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->securityTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private fresh()Z
    .locals 6

    .line 93
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x708

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private invalidateGeometry(Z)V
    .locals 7

    .line 588
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    .line 589
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 590
    if-eqz v0, :cond_0

    iget-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 591
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 592
    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    const-wide/16 v1, -0x1

    const-wide/16 v3, 0x1

    if-eqz v0, :cond_1

    if-eqz p1, :cond_2

    .line 593
    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    iget-wide v5, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/cq/popo/PopoDuelBridge;->geometryChangedAt:J

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->probedGeometryGeneration:J

    .line 594
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {p1, v0}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V

    .line 596
    :cond_2
    iget-wide v5, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {p1}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {p1}, Lcom/cq/duel/core/DuelEngine;->endCombat()V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p1}, Lcom/cq/duel/TouchController;->stop()V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    .line 597
    return-void
.end method

.method static synthetic lambda$new$2(Ljava/lang/String;)V
    .locals 1

    .line 86
    const-string v0, "CQ_DuelInput"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private observeManualEntry(Lcom/cq/popo/DuelSnapshot;ZZ)Z
    .locals 6

    .line 344
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p3}, Lcom/cq/popo/DuelWaitPolicy;->phase()Lcom/cq/popo/DuelWaitPolicy$Phase;

    move-result-object p3

    sget-object v2, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne p3, v2, :cond_1

    iget-boolean p3, p0, Lcom/cq/popo/PopoDuelBridge;->departedAdmission:Z

    if-eqz p3, :cond_1

    .line 345
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->currentPendingStart()Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    move-result-object p3

    if-nez p3, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->startedBout()Z

    move-result p3

    if-eqz p3, :cond_1

    :cond_0
    iget-object p3, p1, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object p3, p3, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p3, v2, :cond_1

    move p3, v1

    goto :goto_0

    :cond_1
    move p3, v0

    .line 348
    :goto_0
    if-eqz p2, :cond_8

    iget-wide v2, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v4, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryLatestAt:J

    cmp-long p2, v2, v4

    if-gtz p2, :cond_2

    goto :goto_2

    .line 349
    :cond_2
    iget-wide v2, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryLatestAt:J

    .line 350
    if-nez p3, :cond_3

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    return v0

    .line 351
    :cond_3
    iget-object p2, p1, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object p2, p2, Lcom/cq/duel/core/Vision$Result;->ticketState:Lcom/cq/duel/core/TicketState;

    sget-object p3, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    if-ne p2, p3, :cond_4

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    return v1

    .line 352
    :cond_4
    iget-object p2, p1, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object p2, p2, Lcom/cq/duel/core/Vision$Result;->ticketState:Lcom/cq/duel/core/TicketState;

    .line 353
    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryAt:J

    const-wide/16 v4, 0x0

    cmp-long p3, v2, v4

    if-ltz p3, :cond_7

    iget-object p3, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryState:Lcom/cq/duel/core/TicketState;

    if-eq p3, p2, :cond_5

    goto :goto_1

    .line 354
    :cond_5
    iget-wide p1, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryAt:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x1c2

    cmp-long p1, p1, v2

    if-gez p1, :cond_6

    return v1

    .line 355
    :cond_6
    invoke-direct {p0, v1}, Lcom/cq/popo/PopoDuelBridge;->adoptManualDuel(Z)V

    return v0

    .line 353
    :cond_7
    :goto_1
    iget-wide v2, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryAt:J

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryState:Lcom/cq/duel/core/TicketState;

    return v1

    .line 348
    :cond_8
    :goto_2
    return p3
.end method

.method private observeStartLoading(Lcom/cq/popo/DuelSnapshot;)V
    .locals 9

    .line 437
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->currentPendingStart()Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    move-result-object v0

    .line 438
    if-eqz v0, :cond_4

    iget-wide v1, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v3, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->queuedAt:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_4

    iget-wide v1, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v3, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->latestAt:J

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    goto :goto_1

    .line 439
    :cond_0
    iget-wide v1, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->latestAt:J

    .line 440
    iget-object v1, p1, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v1, v1, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 441
    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v1, v2, :cond_3

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v1, v2, :cond_3

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 442
    :cond_1
    iget-object v1, p1, Lcom/cq/popo/DuelSnapshot;->signature:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    if-eqz v1, :cond_2

    iget-object v2, p1, Lcom/cq/popo/DuelSnapshot;->signature:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->source:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    iget-object v4, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->sourceOverlay:Landroid/graphics/Rect;

    invoke-virtual {p1}, Lcom/cq/popo/DuelSnapshot;->overlayBounds()Landroid/graphics/Rect;

    move-result-object v5

    iget-object v6, p0, Lcom/cq/popo/PopoDuelBridge;->overlay:Landroid/graphics/Rect;

    iget v7, p0, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v8, p0, Lcom/cq/popo/PopoDuelBridge;->height:I

    invoke-virtual/range {v2 .. v8}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->changedFrom(Lcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;II)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 443
    iget-wide v1, p1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->loadingAt:J

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoDuelBridge;->beginLoadedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    .line 445
    :cond_2
    return-void

    .line 441
    :cond_3
    :goto_0
    return-void

    .line 438
    :cond_4
    :goto_1
    return-void
.end method

.method private pollLoading(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 2

    .line 421
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 424
    return-void
.end method

.method private probeForeground(Ljava/lang/String;)Lcom/cq/duel/core/CombatInputGate$Foreground;
    .locals 0

    .line 600
    const/4 p1, -0x1

    iput p1, p0, Lcom/cq/popo/PopoDuelBridge;->probeWindowId:I

    .line 602
    :try_start_0
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    return-object p1

    .line 603
    :cond_0
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->windowId()I

    move-result p1

    iput p1, p0, Lcom/cq/popo/PopoDuelBridge;->probeWindowId:I

    .line 604
    iget p1, p0, Lcom/cq/popo/PopoDuelBridge;->probeWindowId:I

    if-ltz p1, :cond_1

    sget-object p1, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    .line 605
    :catch_0
    move-exception p1

    sget-object p1, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    return-object p1
.end method

.method private queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V
    .locals 11

    .line 380
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 381
    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x898

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p1}, Lcom/cq/duel/TouchController;->refreshCombat()V

    return-void

    .line 382
    :cond_0
    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    .line 383
    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-wide v4, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    .line 384
    iget-object v6, p0, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 385
    new-instance v10, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;

    move-object v0, v10

    move-object v1, p0

    move-object v7, p2

    move-object v8, p1

    move v9, p3

    invoke-direct/range {v0 .. v9}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;-><init>(Lcom/cq/popo/PopoDuelBridge;JJLcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/String;Lcom/cq/duel/core/TapTarget;Z)V

    .line 387
    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    new-instance v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, v10, p3, p1}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;-><init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/TapTarget;)V

    invoke-virtual {p2, v0}, Lcom/cq/duel/TouchController;->refreshCombat(Ljava/lang/Runnable;)V

    .line 388
    return-void
.end method

.method private refreshSecurity()V
    .locals 2

    .line 538
    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 539
    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->screenOn()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    sget-object v1, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {v0, v1}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->stop()V

    return-void

    .line 540
    :cond_1
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->requestForeground()V

    .line 541
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->mayObserveGame()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->stop()V

    .line 542
    :cond_2
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->canonicalOverlay()Landroid/graphics/Rect;

    move-result-object v0

    .line 543
    if-nez v0, :cond_3

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    goto :goto_0

    :cond_3
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->overlay:Landroid/graphics/Rect;

    .line 545
    return-void
.end method

.method private releaseOwner()V
    .locals 5

    .line 495
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v3}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v3}, Lcom/cq/duel/TouchController;->stop()V

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v3}, Lcom/cq/duel/core/DuelEngine;->reset()V

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearAdmission()V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    iput-wide v1, p0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    const-wide/32 v0, -0x186a0

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->securityTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private requestCurrent(I)Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private requestForeground()V
    .locals 12

    .line 547
    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 548
    :cond_0
    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundBusy:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundAgain:Z

    return-void

    .line 549
    :cond_1
    iput-boolean v1, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundBusy:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundAgain:Z

    .line 550
    iget v4, p0, Lcom/cq/popo/PopoDuelBridge;->session:I

    .line 551
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->observationEpoch()J

    move-result-wide v5

    .line 552
    iget-wide v7, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    .line 553
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 554
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->target()Ljava/lang/String;

    move-result-object v3

    .line 555
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v11, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;

    move-object v1, v11

    move-object v2, p0

    invoke-direct/range {v1 .. v10}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;-><init>(Lcom/cq/popo/PopoDuelBridge;Ljava/lang/String;IJJJ)V

    invoke-interface {v0, v11}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 584
    return-void

    .line 547
    :cond_2
    :goto_0
    return-void
.end method

.method private restoreGeometryPendingStart(Lcom/cq/popo/DuelSnapshot;)V
    .locals 17

    .line 457
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 458
    if-eqz v2, :cond_8

    iget-boolean v3, v0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-eqz v3, :cond_0

    goto/16 :goto_2

    .line 459
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    iget v3, v2, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->session:I

    iget v5, v0, Lcom/cq/popo/PopoDuelBridge;->session:I

    if-ne v3, v5, :cond_7

    iget-wide v5, v2, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iget-wide v7, v0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    cmp-long v3, v5, v7

    if-nez v3, :cond_7

    iget-wide v5, v0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-gez v3, :cond_7

    iget-boolean v3, v0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez v3, :cond_7

    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v3}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v3}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 462
    :cond_1
    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v3}, Lcom/cq/duel/core/CombatInputGate;->mayObserveGame()Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 463
    :cond_2
    iput-object v4, v0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 464
    iget-object v3, v1, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v3, v3, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 465
    sget-object v4, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v3, v4, :cond_6

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v3, v4, :cond_6

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v3, v4, :cond_3

    goto :goto_0

    .line 466
    :cond_3
    new-instance v4, Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iget v6, v0, Lcom/cq/popo/PopoDuelBridge;->session:I

    iget-wide v7, v2, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iget-object v5, v0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v5}, Lcom/cq/duel/core/CombatInputGate;->combatEpoch()J

    move-result-wide v9

    iget-wide v11, v0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    iget-wide v13, v2, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->queuedAt:J

    iget-object v15, v1, Lcom/cq/popo/DuelSnapshot;->signature:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    .line 467
    invoke-virtual/range {p1 .. p1}, Lcom/cq/popo/DuelSnapshot;->overlayBounds()Landroid/graphics/Rect;

    move-result-object v16

    move-object v5, v4

    invoke-direct/range {v5 .. v16}, Lcom/cq/popo/PopoDuelBridge$StartAttempt;-><init>(IJJJJLcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;)V

    .line 468
    iget-wide v5, v2, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    iput-wide v5, v4, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    iget-wide v5, v1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v5, v4, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->latestAt:J

    .line 469
    iput-object v4, v0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 472
    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v3, v2, :cond_4

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v3, v2, :cond_5

    .line 473
    :cond_4
    iget-wide v1, v1, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v1, v4, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->loadingAt:J

    invoke-direct {v0, v4}, Lcom/cq/popo/PopoDuelBridge;->beginLoadedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    .line 475
    :cond_5
    return-void

    .line 465
    :cond_6
    :goto_0
    return-void

    .line 460
    :cond_7
    :goto_1
    iput-object v4, v0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    return-void

    .line 458
    :cond_8
    :goto_2
    return-void
.end method

.method private restoreStartedCombat()V
    .locals 1

    .line 477
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->startedBout()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->screenOn()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->combatPointsSafe()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 478
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->armAfterStart()Z

    .line 479
    :cond_0
    return-void
.end method

.method private safePoint(FF)Z
    .locals 3

    .line 399
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->overlay:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_1

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    cmpg-float v2, p1, v2

    if-gez v2, :cond_1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    float-to-int p1, p1

    float-to-int p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private safeTarget(Lcom/cq/duel/core/TapTarget;Z)Z
    .locals 3

    .line 390
    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/cq/popo/PopoDuelBridge;->width:I

    int-to-float p2, p2

    const v0, 0x44924000    # 1170.0f

    div-float/2addr p2, v0

    iget v0, p0, Lcom/cq/popo/PopoDuelBridge;->height:I

    int-to-float v0, v0

    const/high16 v1, 0x44070000    # 540.0f

    div-float/2addr v0, v1

    invoke-virtual {p1, p2, v0}, Lcom/cq/duel/core/TapTarget;->scale(FF)Lcom/cq/duel/core/TapTarget;

    move-result-object p1

    .line 391
    :goto_0
    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->overlay:Landroid/graphics/Rect;

    .line 392
    iget v1, p1, Lcom/cq/duel/core/TapTarget;->left:F

    iget v2, p2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2

    iget v1, p1, Lcom/cq/duel/core/TapTarget;->top:F

    iget v2, p2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2

    iget v1, p1, Lcom/cq/duel/core/TapTarget;->right:F

    iget v2, p2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    iget v1, p1, Lcom/cq/duel/core/TapTarget;->bottom:F

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p2, p2

    cmpg-float p2, v1, p2

    if-gtz p2, :cond_2

    .line 393
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    iget p2, p1, Lcom/cq/duel/core/TapTarget;->right:F

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    cmpg-float p2, p2, v1

    if-lez p2, :cond_1

    iget p2, p1, Lcom/cq/duel/core/TapTarget;->left:F

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    cmpl-float p2, p2, v1

    if-gez p2, :cond_1

    iget p2, p1, Lcom/cq/duel/core/TapTarget;->bottom:F

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    cmpg-float p2, p2, v1

    if-lez p2, :cond_1

    iget p1, p1, Lcom/cq/duel/core/TapTarget;->top:F

    iget p2, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 392
    :goto_1
    return p1
.end method

.method private sameTarget(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/core/TapTarget;)Z
    .locals 2

    .line 358
    if-eq p1, p2, :cond_1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    iget v0, p1, Lcom/cq/duel/core/TapTarget;->left:F

    iget v1, p2, Lcom/cq/duel/core/TapTarget;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p1, Lcom/cq/duel/core/TapTarget;->top:F

    iget v1, p2, Lcom/cq/duel/core/TapTarget;->top:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p1, Lcom/cq/duel/core/TapTarget;->right:F

    iget v1, p2, Lcom/cq/duel/core/TapTarget;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget p1, p1, Lcom/cq/duel/core/TapTarget;->bottom:F

    iget p2, p2, Lcom/cq/duel/core/TapTarget;->bottom:F

    cmpl-float p1, p1, p2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private screenOn()Z
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 96
    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    const-string v2, "keyguard"

    invoke-virtual {v1, v2}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 97
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private declared-synchronized settleAdmission(Lcom/cq/duel/core/DuelEngine$Screen;Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;)V
    .locals 5

    monitor-enter p0

    .line 488
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAcceptedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    monitor-exit p0

    return-void

    .line 489
    :cond_0
    :try_start_1
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v2

    .line 490
    :goto_1
    sget-object v3, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, v3, :cond_4

    sget-object v3, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    if-eq p2, v3, :cond_3

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->entryCountBefore:Ljava/lang/Integer;

    if-eqz v3, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->entryCountBefore:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge p3, v3, :cond_4

    :cond_3
    move p3, v2

    goto :goto_2

    :cond_4
    move p3, v1

    .line 491
    :goto_2
    sget-object v3, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, v3, :cond_5

    sget-object p1, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    if-ne p2, p1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide v3, p0, Lcom/cq/popo/PopoDuelBridge;->entryAcceptedAt:J

    sub-long/2addr p1, v3

    const-wide/16 v3, 0x898

    cmp-long p1, p1, v3

    if-ltz p1, :cond_5

    move p1, v2

    goto :goto_3

    :cond_5
    move p1, v1

    .line 492
    :goto_3
    if-nez v0, :cond_6

    if-nez p3, :cond_6

    if-eqz p1, :cond_9

    :cond_6
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/cq/popo/PopoDuelBridge;->entryAcceptedAt:J

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->entryCountBefore:Ljava/lang/Integer;

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    if-nez v0, :cond_7

    if-eqz p3, :cond_8

    :cond_7
    move v1, v2

    :cond_8
    invoke-virtual {p1, v1}, Lcom/cq/popo/DuelWaitPolicy;->settleAdmission(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 493
    :cond_9
    monitor-exit p0

    return-void

    .line 487
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private startAttemptCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z
    .locals 7

    .line 418
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->startAttemptIdentityCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v2, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->session:I

    iget-wide v3, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iget-wide v5, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->mapping:J

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/PopoDuelBridge;->startCompletionCurrent(IJJ)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private startAttemptIdentityCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z
    .locals 7

    .line 414
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    if-ne v0, p1, :cond_0

    iget v2, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->session:I

    iget-wide v3, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iget-wide v5, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->mapping:J

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/PopoDuelBridge;->startContextCurrent(IJJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    .line 415
    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->combatEpoch()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->combat:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 414
    :goto_0
    return p1
.end method

.method private startCompletionCurrent(IJJ)Z
    .locals 0

    .line 407
    invoke-direct/range {p0 .. p5}, Lcom/cq/popo/PopoDuelBridge;->startContextCurrent(IJJ)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->screenOn()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->combatPointsSafe()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private startContextCurrent(IJJ)Z
    .locals 2

    .line 402
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoDuelBridge;->session:I

    if-ne v0, p1, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    cmp-long p1, v0, p2

    if-nez p1, :cond_0

    iget-wide p1, p0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    iget-wide p1, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    cmp-long p1, p1, p4

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    .line 403
    invoke-virtual {p1}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p1}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    .line 404
    invoke-virtual {p1}, Lcom/cq/duel/core/CombatInputGate;->mayObserveGame()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 402
    :goto_0
    return p1
.end method

.method private startedBout()Z
    .locals 4

    .line 400
    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private updateTownDeparture(Lcom/cq/duel/core/TapTarget;)V
    .locals 2

    .line 373
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    .line 374
    invoke-direct {p0, v0, p1}, Lcom/cq/popo/PopoDuelBridge;->sameTarget(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/core/TapTarget;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 375
    :cond_0
    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    .line 376
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    const-string v0, "leave-town"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, ""

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    const-wide/32 v0, -0x186a0

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    .line 377
    :cond_1
    return-void
.end method

.method private validSession()Z
    .locals 2

    .line 91
    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v0

    iget v1, p0, Lcom/cq/popo/PopoDuelBridge;->session:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public acceptsHost(ILjava/lang/String;)Z
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    return p1

    .line 529
    :cond_0
    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p2}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->screenOn()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 530
    :cond_1
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {p1}, Lcom/cq/duel/core/CombatInputGate;->mayObserveGame()Z

    move-result p1

    return p1

    .line 529
    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public active()Z
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    return v0
.end method

.method capture(Landroid/graphics/Bitmap;IJ)Lcom/cq/popo/DuelSnapshot;
    .locals 6

    .line 100
    move-object v0, p0

    move-object v1, p1

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/cq/popo/PopoDuelBridge;->capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJ)Lcom/cq/popo/DuelSnapshot;

    move-result-object p1

    return-object p1
.end method

.method capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJ)Lcom/cq/popo/DuelSnapshot;
    .locals 7

    .line 101
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/cq/popo/PopoDuelBridge;->capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;)Lcom/cq/popo/DuelSnapshot;

    move-result-object p1

    return-object p1
.end method

.method capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;)Lcom/cq/popo/DuelSnapshot;
    .locals 8

    .line 103
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/cq/popo/PopoDuelBridge;->capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;Z)Lcom/cq/popo/DuelSnapshot;

    move-result-object p1

    return-object p1
.end method

.method capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;Z)Lcom/cq/popo/DuelSnapshot;
    .locals 20

    .line 107
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    invoke-direct {v0, v3}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result v2

    const/4 v11, 0x0

    if-eqz v2, :cond_d

    if-nez p7, :cond_0

    iget-object v2, v0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v2}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, v0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_7

    .line 108
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 109
    if-eqz v1, :cond_c

    const-wide/16 v6, 0x0

    cmp-long v2, p4, v6

    if-lez v2, :cond_c

    cmp-long v2, p4, v4

    if-gtz v2, :cond_c

    sub-long v4, v4, p4

    const-wide/16 v6, 0x708

    cmp-long v2, v4, v6

    if-ltz v2, :cond_1

    goto/16 :goto_6

    .line 110
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-le v2, v4, :cond_b

    if-nez p2, :cond_2

    goto/16 :goto_5

    .line 111
    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-le v2, v4, :cond_a

    if-gtz v4, :cond_3

    goto/16 :goto_4

    .line 112
    :cond_3
    nop

    .line 114
    const/4 v5, 0x1

    const/16 v6, 0x21c

    const/16 v7, 0x492

    :try_start_0
    invoke-static {v1, v7, v6, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 115
    const v5, 0x9a3f8

    :try_start_1
    new-array v9, v5, [I

    const/16 v18, 0x492

    const/16 v19, 0x21c

    const/4 v14, 0x0

    const/16 v15, 0x492

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v12, v10

    move-object v13, v9

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 117
    int-to-double v12, v4

    const-wide/high16 v14, 0x4048000000000000L    # 48.0

    mul-double/2addr v12, v14

    const-wide v14, 0x4080e00000000000L    # 540.0

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v5, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 118
    mul-int v8, v2, v5

    new-array v8, v8, [I

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v14, 0x0

    move-object/from16 v12, p2

    move-object v13, v8

    move v15, v2

    move/from16 v18, v2

    move/from16 v19, v5

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 120
    iget-object v12, v0, Lcom/cq/popo/PopoDuelBridge;->visionLock:Ljava/lang/Object;

    monitor-enter v12
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 121
    :try_start_2
    iget-object v13, v0, Lcom/cq/popo/PopoDuelBridge;->vision:Lcom/cq/duel/core/Vision;

    if-nez v13, :cond_4

    new-instance v13, Lcom/cq/duel/core/Vision;

    new-instance v14, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda6;

    invoke-direct {v14, v0}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda6;-><init>(Lcom/cq/popo/PopoDuelBridge;)V

    invoke-direct {v13, v14}, Lcom/cq/duel/core/Vision;-><init>(Lcom/cq/duel/core/Vision$AssetSource;)V

    iput-object v13, v0, Lcom/cq/popo/PopoDuelBridge;->vision:Lcom/cq/duel/core/Vision;

    .line 122
    :cond_4
    iget-object v13, v0, Lcom/cq/popo/PopoDuelBridge;->vision:Lcom/cq/duel/core/Vision;

    new-instance v14, Lcom/cq/duel/core/Pixels;

    invoke-direct {v14, v7, v6, v9}, Lcom/cq/duel/core/Pixels;-><init>(II[I)V

    new-instance v6, Lcom/cq/duel/core/Pixels;

    invoke-direct {v6, v2, v5, v8}, Lcom/cq/duel/core/Pixels;-><init>(II[I)V

    invoke-virtual {v13, v14, v6, v4}, Lcom/cq/duel/core/Vision;->analyze(Lcom/cq/duel/core/Pixels;Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/Vision$Result;

    move-result-object v8

    .line 123
    monitor-exit v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 124
    :try_start_3
    invoke-direct {v0, v3}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-nez v0, :cond_6

    .line 127
    if-eqz v10, :cond_5

    if-eq v10, v1, :cond_5

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 124
    :cond_5
    return-object v11

    .line 125
    :cond_6
    :try_start_4
    new-instance v0, Lcom/cq/popo/DuelSnapshot;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const/16 v4, 0x492

    const/16 v5, 0x21c

    move-object v2, v0

    move/from16 v3, p3

    move-wide/from16 v6, p4

    move-object v13, v10

    move-object/from16 v10, p6

    :try_start_5
    invoke-direct/range {v2 .. v10}, Lcom/cq/popo/DuelSnapshot;-><init>(IIIJLcom/cq/duel/core/Vision$Result;[ILandroid/graphics/Rect;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 127
    if-eqz v13, :cond_7

    if-eq v13, v1, :cond_7

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 125
    :cond_7
    return-object v0

    .line 123
    :catchall_0
    move-exception v0

    move-object v13, v10

    :goto_0
    :try_start_6
    monitor-exit v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    throw v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 127
    :catchall_1
    move-exception v0

    goto :goto_1

    .line 126
    :catch_0
    move-exception v0

    move-object v10, v13

    goto :goto_2

    .line 123
    :catchall_2
    move-exception v0

    goto :goto_0

    .line 127
    :catchall_3
    move-exception v0

    move-object v13, v10

    :goto_1
    move-object v11, v13

    goto :goto_3

    .line 126
    :catch_1
    move-exception v0

    move-object v13, v10

    goto :goto_2

    .line 127
    :catchall_4
    move-exception v0

    goto :goto_3

    .line 126
    :catch_2
    move-exception v0

    move-object v10, v11

    :goto_2
    :try_start_8
    const-string v2, "CQ_DuelInput"

    const-string v3, "duel frame unavailable"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 127
    if-eqz v10, :cond_8

    if-eq v10, v1, :cond_8

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 126
    :cond_8
    return-object v11

    .line 127
    :catchall_5
    move-exception v0

    move-object v11, v10

    :goto_3
    if-eqz v11, :cond_9

    if-eq v11, v1, :cond_9

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    :cond_9
    throw v0

    .line 111
    :cond_a
    :goto_4
    return-object v11

    .line 110
    :cond_b
    :goto_5
    return-object v11

    .line 109
    :cond_c
    :goto_6
    return-object v11

    .line 107
    :cond_d
    :goto_7
    return-object v11
.end method

.method public close()V
    .locals 1

    .line 511
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    invoke-virtual {p0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/DuelSnapshot;->unregister(Lcom/cq/popo/PopoService;)V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method

.method synthetic lambda$capture$3$com-cq-popo-PopoDuelBridge(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$new$0$com-cq-popo-PopoDuelBridge()Z
    .locals 1

    .line 84
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->commandsAllowed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->fresh()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->screenOn()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$new$1$com-cq-popo-PopoDuelBridge()Z
    .locals 1

    .line 85
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->startedBout()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->combatAllowed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->screenOn()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->combatPointsSafe()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$onFrame$4$com-cq-popo-PopoDuelBridge(JJLcom/cq/duel/core/DuelEngine$Screen;ZLcom/cq/duel/core/DuelEngine$Decision;)Z
    .locals 2

    .line 316
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v0

    if-nez v0, :cond_2

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_2

    iget-wide p1, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    cmp-long p1, p1, p3

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, p5, :cond_2

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_0
    iget-object p1, p7, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;

    sget-object p2, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    if-ne p1, p2, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$onFrame$5$com-cq-popo-PopoDuelBridge(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 0

    .line 323
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->acceptedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    return-void
.end method

.method synthetic lambda$onFrame$6$com-cq-popo-PopoDuelBridge(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 0

    .line 323
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->completedStart(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    return-void
.end method

.method synthetic lambda$onFrame$7$com-cq-popo-PopoDuelBridge(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z
    .locals 0

    .line 324
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->startAttemptCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$onFrame$8$com-cq-popo-PopoDuelBridge(Ljava/lang/Integer;IJJ)V
    .locals 0

    .line 326
    invoke-direct/range {p0 .. p6}, Lcom/cq/popo/PopoDuelBridge;->acceptedEnter(Ljava/lang/Integer;IJJ)V

    return-void
.end method

.method synthetic lambda$onFrame$9$com-cq-popo-PopoDuelBridge(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/core/DuelEngine$Decision;IJJJLcom/cq/popo/DuelSnapshot;Landroid/graphics/Rect;Ljava/lang/Integer;JJ)V
    .locals 17

    .line 320
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    if-eqz v1, :cond_2

    invoke-interface/range {p2 .. p2}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lcom/cq/popo/PopoDuelBridge;->safeTarget(Lcom/cq/duel/core/TapTarget;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 321
    iget-object v3, v2, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Action;->START:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne v3, v4, :cond_0

    .line 322
    new-instance v2, Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    move-object/from16 v3, p11

    iget-object v15, v3, Lcom/cq/popo/DuelSnapshot;->signature:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    move-object v5, v2

    move/from16 v6, p4

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move-wide/from16 v11, p9

    move-object/from16 v16, p12

    invoke-direct/range {v5 .. v16}, Lcom/cq/popo/PopoDuelBridge$StartAttempt;-><init>(IJJJJLcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;)V

    .line 323
    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    new-instance v4, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda7;

    invoke-direct {v4, v0, v2}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda7;-><init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    new-instance v5, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda8;

    invoke-direct {v5, v0, v2}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda8;-><init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    new-instance v6, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;

    invoke-direct {v6, v0, v2}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;-><init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V

    move-object/from16 p3, v3

    move-object/from16 p4, p1

    move-object/from16 p5, v4

    move-object/from16 p6, v5

    move-object/from16 p7, p2

    move-object/from16 p8, v6

    invoke-virtual/range {p3 .. p8}, Lcom/cq/duel/TouchController;->menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;)V

    .line 325
    goto :goto_1

    .line 326
    :cond_0
    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    iget-object v2, v2, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne v2, v4, :cond_1

    new-instance v2, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;

    move-object/from16 p5, v2

    move-object/from16 p6, p0

    move-object/from16 p7, p13

    move/from16 p8, p4

    move-wide/from16 p9, p14

    move-wide/from16 p11, p16

    invoke-direct/range {p5 .. p12}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;-><init>(Lcom/cq/popo/PopoDuelBridge;Ljava/lang/Integer;IJJ)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    move-object/from16 v0, p2

    invoke-virtual {v3, v1, v2, v0}, Lcom/cq/duel/TouchController;->menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    .line 328
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$pollLoading$12$com-cq-popo-PopoDuelBridge(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 1

    .line 421
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->startAttemptIdentityCurrent(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 422
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    const-string v0, "\uc2dc\uc791 \uc785\ub825 \ud6c4 \ud654\uba74 \uc804\ud658 \ud655\uc778 \uc911"

    invoke-static {p1, v0}, Lcom/cq/popo/PopoService;->access$10(Lcom/cq/popo/PopoService;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    const/16 v0, 0x15e

    invoke-static {p1, v0}, Lcom/cq/popo/PopoService;->access$11(Lcom/cq/popo/PopoService;I)V

    .line 423
    :cond_0
    return-void
.end method

.method synthetic lambda$queueAux$10$com-cq-popo-PopoDuelBridge(JJLcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/String;Lcom/cq/duel/core/TapTarget;Z)Z
    .locals 2

    .line 385
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_1

    iget-wide p1, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    cmp-long p1, p1, p3

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, p5, :cond_1

    .line 386
    const-string p1, "leave-town"

    invoke-virtual {p6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p1}, Lcom/cq/popo/DuelWaitPolicy;->phase()Lcom/cq/popo/DuelWaitPolicy$Phase;

    move-result-object p1

    sget-object p2, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    if-ne p1, p7, :cond_1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p1}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    invoke-direct {p0, p7, p8}, Lcom/cq/popo/PopoDuelBridge;->safeTarget(Lcom/cq/duel/core/TapTarget;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 385
    :goto_1
    return p1
.end method

.method synthetic lambda$queueAux$11$com-cq-popo-PopoDuelBridge(Lcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/TapTarget;)V
    .locals 1

    .line 387
    invoke-interface {p1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p2, p3, p1}, Lcom/cq/duel/TouchController;->absolute(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0, p1}, Lcom/cq/duel/TouchController;->menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$requestForeground$13$com-cq-popo-PopoDuelBridge(IJLcom/cq/duel/core/CombatInputGate$Foreground;Landroid/graphics/Rect;IJJ)V
    .locals 5

    .line 562
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundBusy:Z

    .line 563
    iget-boolean v1, p0, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    if-eqz v1, :cond_0

    return-void

    .line 564
    :cond_0
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/cq/popo/PopoDuelBridge;->session:I

    if-ne v1, p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {p1}, Lcom/cq/duel/core/CombatInputGate;->observationEpoch()J

    move-result-wide v3

    cmp-long p1, v3, p2

    if-nez p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v0

    .line 566
    :goto_0
    if-eqz p1, :cond_2

    sget-object v1, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne p4, v1, :cond_2

    if-eqz p5, :cond_2

    invoke-virtual {p5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    .line 567
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    invoke-virtual {v1, p5}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 568
    invoke-direct {p0, v0}, Lcom/cq/popo/PopoDuelBridge;->invalidateGeometry(Z)V

    .line 570
    :cond_2
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {p1, p2, p3, p4}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(JLcom/cq/duel/core/CombatInputGate$Foreground;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v2

    goto :goto_1

    :cond_3
    move p1, v0

    .line 571
    :goto_1
    if-eqz p1, :cond_4

    sget-object p2, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne p4, p2, :cond_4

    .line 572
    iput-boolean v2, p0, Lcom/cq/popo/PopoDuelBridge;->gameWasConfirmed:Z

    iput p6, p0, Lcom/cq/popo/PopoDuelBridge;->gameWindowId:I

    .line 573
    if-eqz p5, :cond_4

    invoke-virtual {p5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    .line 574
    iput-object p5, p0, Lcom/cq/popo/PopoDuelBridge;->verifiedViewport:Landroid/graphics/Rect;

    .line 575
    iget-boolean p2, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-eqz p2, :cond_4

    iget-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    cmp-long p2, p7, p2

    if-nez p2, :cond_4

    iget-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->geometryChangedAt:J

    cmp-long p2, p9, p2

    if-ltz p2, :cond_4

    .line 576
    iput-wide p7, p0, Lcom/cq/popo/PopoDuelBridge;->probedGeometryGeneration:J

    .line 579
    :cond_4
    if-eqz p1, :cond_5

    sget-object p2, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne p4, p2, :cond_5

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iget-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 p4, 0x1

    add-long/2addr p2, p4

    iput-wide p2, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p2}, Lcom/cq/duel/TouchController;->stop()V

    .line 580
    :cond_5
    if-eqz p1, :cond_6

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {p2}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->restoreStartedCombat()V

    iget-object p2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p2}, Lcom/cq/duel/TouchController;->refreshCombat()V

    .line 581
    :cond_6
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->validSession()Z

    move-result p2

    if-eqz p2, :cond_8

    iget-boolean p2, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundAgain:Z

    if-nez p2, :cond_7

    if-nez p1, :cond_8

    :cond_7
    iput-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->foregroundAgain:Z

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->requestForeground()V

    .line 582
    :cond_8
    return-void
.end method

.method synthetic lambda$requestForeground$14$com-cq-popo-PopoDuelBridge(Ljava/lang/String;IJJJ)V
    .locals 14

    .line 556
    move-object v2, p0

    invoke-direct {p0, p1}, Lcom/cq/popo/PopoDuelBridge;->probeForeground(Ljava/lang/String;)Lcom/cq/duel/core/CombatInputGate$Foreground;

    move-result-object v6

    .line 557
    iget v8, v2, Lcom/cq/popo/PopoDuelBridge;->probeWindowId:I

    .line 558
    nop

    .line 559
    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne v6, v0, :cond_0

    :try_start_0
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, v2, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v1}, Lcom/cq/popo/PopoService;->quizCurrentBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 560
    :cond_0
    const/4 v0, 0x0

    move-object v7, v0

    :goto_0
    nop

    .line 561
    iget-object v0, v2, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    new-instance v13, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;

    move-object v1, v13

    move-object v2, p0

    move/from16 v3, p2

    move-wide/from16 v4, p3

    move-wide/from16 v9, p5

    move-wide/from16 v11, p7

    invoke-direct/range {v1 .. v12}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;-><init>(Lcom/cq/popo/PopoDuelBridge;IJLcom/cq/duel/core/CombatInputGate$Foreground;Landroid/graphics/Rect;IJJ)V

    invoke-virtual {v0, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 583
    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 4

    .line 513
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/high16 v1, 0x400000

    if-ne v0, v1, :cond_2

    .line 514
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    sget-object v1, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {v0, v1}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V

    .line 519
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 520
    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v1}, Lcom/cq/popo/PopoService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "com.cq.popo.MultiActivity"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 521
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {p1, v0}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-object p1, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {p1}, Lcom/cq/duel/TouchController;->stop()V

    .line 523
    :cond_1
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    .line 525
    :cond_2
    return-void
.end method

.method public onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    .locals 30

    .line 132
    move-object/from16 v15, p0

    move/from16 v14, p1

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    iget-boolean v2, v15, Lcom/cq/popo/PopoDuelBridge;->closed:Z

    const/4 v3, 0x0

    if-nez v2, :cond_49

    invoke-direct/range {p0 .. p1}, Lcom/cq/popo/PopoDuelBridge;->requestCurrent(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_13

    .line 133
    :cond_0
    iget v2, v15, Lcom/cq/popo/PopoDuelBridge;->session:I

    if-eq v2, v14, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    .line 134
    :cond_1
    iget-object v2, v15, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cq/popo/core/Controller;->waitingForTimer()Z

    move-result v2

    .line 135
    iget-object v4, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v4, v2}, Lcom/cq/popo/DuelWaitPolicy;->observeWaiting(Z)V

    .line 136
    iget-object v4, v15, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v4}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v4

    .line 137
    iget-object v13, v0, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 139
    const/4 v11, 0x1

    if-eqz v13, :cond_47

    iget v7, v13, Lcom/cq/popo/DuelSnapshot;->session:I

    if-ne v7, v14, :cond_47

    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-lez v7, :cond_47

    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    cmp-long v7, v7, v5

    if-gtz v7, :cond_47

    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x708

    cmp-long v5, v5, v7

    if-ltz v5, :cond_2

    move v2, v11

    move-object v7, v15

    goto/16 :goto_12

    .line 143
    :cond_2
    iget v5, v15, Lcom/cq/popo/PopoDuelBridge;->width:I

    if-lez v5, :cond_4

    iget v5, v15, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v6, v13, Lcom/cq/popo/DuelSnapshot;->width:I

    if-ne v5, v6, :cond_3

    iget v5, v15, Lcom/cq/popo/PopoDuelBridge;->height:I

    iget v6, v13, Lcom/cq/popo/DuelSnapshot;->height:I

    if-eq v5, v6, :cond_4

    :cond_3
    invoke-direct {v15, v3}, Lcom/cq/popo/PopoDuelBridge;->invalidateGeometry(Z)V

    .line 144
    :cond_4
    iget-boolean v5, v15, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    if-eqz v5, :cond_8

    .line 145
    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->verifiedViewport:Landroid/graphics/Rect;

    .line 146
    iget-wide v6, v15, Lcom/cq/popo/PopoDuelBridge;->probedGeometryGeneration:J

    iget-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    cmp-long v6, v6, v9

    if-nez v6, :cond_6

    iget-wide v6, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v8, v15, Lcom/cq/popo/PopoDuelBridge;->geometryChangedAt:J

    cmp-long v6, v6, v8

    if-lez v6, :cond_6

    if-eqz v5, :cond_6

    invoke-virtual {v5, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_0

    .line 153
    :cond_5
    iput-boolean v3, v15, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    goto :goto_1

    .line 147
    :cond_6
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    .line 148
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "\uacb0\ud22c\uc7a5 \uc0c8 \ud654\uba74 \uc601\uc5ed \ud655\uc778 \uc911"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v11

    .line 149
    :cond_7
    return v3

    .line 155
    :cond_8
    :goto_1
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 156
    iget-object v6, v15, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    invoke-virtual {v6, v5}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-wide/16 v7, 0x1

    if-nez v6, :cond_9

    iput-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    iget-wide v5, v15, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    add-long/2addr v5, v7

    iput-wide v5, v15, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    .line 157
    :cond_9
    iget v5, v15, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v6, v13, Lcom/cq/popo/DuelSnapshot;->width:I

    if-ne v5, v6, :cond_a

    iget v5, v15, Lcom/cq/popo/PopoDuelBridge;->height:I

    iget v6, v13, Lcom/cq/popo/DuelSnapshot;->height:I

    if-eq v5, v6, :cond_b

    .line 158
    :cond_a
    iget v5, v13, Lcom/cq/popo/DuelSnapshot;->width:I

    iput v5, v15, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v5, v13, Lcom/cq/popo/DuelSnapshot;->height:I

    iput v5, v15, Lcom/cq/popo/PopoDuelBridge;->height:I

    iget-wide v5, v15, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    add-long/2addr v5, v7

    iput-wide v5, v15, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    .line 159
    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    sget-object v6, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {v5, v6}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V

    .line 160
    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    iget v6, v15, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v9, v15, Lcom/cq/popo/PopoDuelBridge;->height:I

    invoke-virtual {v5, v6, v9}, Lcom/cq/duel/core/CombatInputGate;->updateGeometry(II)Z

    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    iget-object v6, v15, Lcom/cq/popo/PopoDuelBridge;->config:Lcom/cq/duel/Config;

    iget v9, v15, Lcom/cq/popo/PopoDuelBridge;->width:I

    iget v10, v15, Lcom/cq/popo/PopoDuelBridge;->height:I

    invoke-virtual {v5, v6, v9, v10}, Lcom/cq/duel/TouchController;->configure(Lcom/cq/duel/Config;II)V

    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v5}, Lcom/cq/duel/core/DuelEngine;->endCombat()V

    .line 165
    :cond_b
    iget-boolean v5, v15, Lcom/cq/popo/PopoDuelBridge;->gameWasConfirmed:Z

    if-nez v5, :cond_c

    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v5}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v5

    iget-object v6, v15, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v6}, Lcom/cq/popo/PopoService;->access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v14, v6}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 166
    iput-boolean v11, v15, Lcom/cq/popo/PopoDuelBridge;->gameWasConfirmed:Z

    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    sget-object v6, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {v5, v6}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V

    .line 168
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    .line 169
    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->verifiedViewport:Landroid/graphics/Rect;

    .line 170
    if-eqz v5, :cond_e

    invoke-virtual {v5, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    .line 171
    invoke-direct {v15, v3}, Lcom/cq/popo/PopoDuelBridge;->invalidateGeometry(Z)V

    .line 172
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "\uacb0\ud22c\uc7a5 \ud654\uba74 \uc601\uc5ed \uc7ac\ud655\uc778 \uc911"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v11

    .line 173
    :cond_d
    return v3

    .line 175
    :cond_e
    iput-boolean v3, v15, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    .line 176
    iget-object v5, v13, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v6, v5, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 177
    iget-wide v9, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v7, v15, Lcom/cq/popo/PopoDuelBridge;->latestFrameAt:J

    cmp-long v5, v9, v7

    if-lez v5, :cond_f

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v5, :cond_f

    sget-object v5, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;

    .line 178
    :cond_f
    iget-object v5, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v7, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq v5, v7, :cond_10

    iget-object v5, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v7, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v5, v7, :cond_11

    :cond_10
    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v5, :cond_11

    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->latestFrameAt:J

    cmp-long v5, v7, v9

    if-lez v5, :cond_11

    .line 179
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->startedBout()Z

    move-result v5

    if-nez v5, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->currentPendingStart()Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    move-result-object v5

    if-nez v5, :cond_11

    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v5}, Lcom/cq/popo/DuelWaitPolicy;->yieldUnchargedFarm()Z

    move-result v5

    if-eqz v5, :cond_11

    .line 180
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->releaseOwner()V

    .line 181
    return v3

    .line 183
    :cond_11
    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v5}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v5

    if-eqz v5, :cond_12

    iget-object v5, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v7, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    if-ne v5, v7, :cond_12

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v5, :cond_12

    move v5, v11

    goto :goto_2

    :cond_12
    move v5, v3

    .line 184
    :goto_2
    iget-wide v7, v15, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_14

    if-nez v5, :cond_14

    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    cmp-long v5, v7, v9

    if-lez v5, :cond_13

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v5, :cond_13

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v5, :cond_13

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v5, :cond_13

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v5, :cond_13

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_WAIT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v5, :cond_14

    .line 189
    :cond_13
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    const-string v0, "\uacb0\ud22c \uacb0\uacfc \ucc98\ub9ac \uc911 \u00b7 \ub2e4\uc74c \ud654\uba74 \ud655\uc778"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v11

    .line 191
    :cond_14
    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iget-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->latestFrameAt:J

    cmp-long v5, v7, v9

    if-lez v5, :cond_15

    move v5, v11

    goto :goto_3

    :cond_15
    move v5, v3

    .line 192
    :goto_3
    if-eqz v5, :cond_16

    iget-wide v7, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v7, v15, Lcom/cq/popo/PopoDuelBridge;->latestFrameAt:J

    .line 193
    :cond_16
    iget-object v7, v15, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 194
    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_18

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_18

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v8, :cond_17

    goto :goto_4

    :cond_17
    move v8, v3

    goto :goto_5

    :cond_18
    :goto_4
    move v8, v11

    .line 195
    :goto_5
    iget-object v9, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v9}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v9

    if-eqz v9, :cond_1a

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v9, :cond_19

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v9, :cond_19

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v9, :cond_1a

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v7, v9, :cond_19

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v7, v9, :cond_1a

    :cond_19
    move v7, v11

    goto :goto_6

    :cond_1a
    move v7, v3

    .line 197
    :goto_6
    if-eqz v5, :cond_1c

    if-eqz v4, :cond_1c

    if-eqz v8, :cond_1c

    iget-object v8, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v8}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v8

    if-eqz v8, :cond_1b

    if-eqz v7, :cond_1c

    :cond_1b
    invoke-direct {v15, v3}, Lcom/cq/popo/PopoDuelBridge;->adoptManualDuel(Z)V

    .line 198
    :cond_1c
    invoke-direct {v15, v13, v5, v4}, Lcom/cq/popo/PopoDuelBridge;->observeManualEntry(Lcom/cq/popo/DuelSnapshot;ZZ)Z

    move-result v7

    .line 199
    iget-object v8, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v8}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v8

    if-eqz v8, :cond_1e

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_1d

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_1d

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_1d

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v8, :cond_1e

    :cond_1d
    iput-boolean v11, v15, Lcom/cq/popo/PopoDuelBridge;->departedAdmission:Z

    .line 200
    :cond_1e
    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    const-wide/16 v9, -0x1

    if-eq v6, v8, :cond_1f

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_1f

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v8, :cond_20

    .line 201
    :cond_1f
    iput-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    .line 202
    :cond_20
    iget-wide v9, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    .line 203
    iget-object v8, v15, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v8, v6, :cond_21

    iget-wide v8, v15, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    const-wide/16 v18, 0x1

    add-long v8, v8, v18

    iput-wide v8, v15, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "popo duel scene "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v15, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " -> "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "CQ_DuelInput"

    invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    :cond_21
    iput-object v6, v15, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 205
    invoke-direct {v15, v13}, Lcom/cq/popo/PopoDuelBridge;->restoreGeometryPendingStart(Lcom/cq/popo/DuelSnapshot;)V

    .line 207
    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_22

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_22

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v8, :cond_22

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->restoreStartedCombat()V

    .line 208
    :cond_22
    if-nez v7, :cond_23

    invoke-direct {v15, v13}, Lcom/cq/popo/PopoDuelBridge;->observeStartLoading(Lcom/cq/popo/DuelSnapshot;)V

    .line 214
    :cond_23
    iget-object v7, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v7}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v7

    if-eqz v7, :cond_24

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->startedBout()Z

    move-result v7

    if-eqz v7, :cond_24

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_24

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_24

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_24

    .line 216
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->ensureMonitor()V

    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    .line 217
    const-string v0, "\ud654\uba74 \uc804\ud658 \ud6c4 A/B \ubc18\ubcf5 \uc911 \u00b7 \uacb0\uacfc\uae4c\uc9c0 \uc720\uc9c0"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v11

    .line 220
    :cond_24
    iget-object v7, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v7}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v7

    if-eqz v7, :cond_25

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->currentPendingStart()Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    move-result-object v7

    if-eqz v7, :cond_25

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_25

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_25

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_25

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v7, :cond_25

    .line 222
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->ensureMonitor()V

    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    const-string v0, "\uc2dc\uc791 \uc785\ub825 \ud6c4 \ud654\uba74 \uc804\ud658 \ud655\uc778 \uc911"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v11

    .line 226
    :cond_25
    iget-object v7, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v8, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    if-ne v7, v8, :cond_26

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v7, :cond_26

    move v7, v11

    goto :goto_7

    :cond_26
    move v7, v3

    .line 227
    :goto_7
    const/4 v8, 0x0

    if-nez v7, :cond_27

    .line 228
    invoke-direct {v15, v8}, Lcom/cq/popo/PopoDuelBridge;->updateTownDeparture(Lcom/cq/duel/core/TapTarget;)V

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    .line 229
    iget-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->townReturnLatestAt:J

    iget-wide v11, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    iput-wide v9, v15, Lcom/cq/popo/PopoDuelBridge;->townReturnLatestAt:J

    .line 231
    :cond_27
    if-eqz v7, :cond_2e

    .line 232
    iget-object v5, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v5}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v5

    .line 233
    iget-object v6, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    const-string v7, "timer"

    invoke-virtual {v0, v7}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {v6, v4, v2, v7}, Lcom/cq/popo/DuelWaitPolicy;->onTown(ZZZ)Z

    move-result v2

    if-nez v2, :cond_29

    .line 234
    if-eqz v5, :cond_28

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->releaseOwner()V

    .line 235
    :cond_28
    return v3

    .line 237
    :cond_29
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->ensureMonitor()V

    .line 238
    const-string v2, "townStart"

    invoke-virtual {v0, v2}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v2

    .line 239
    nop

    .line 240
    if-eqz v2, :cond_2a

    iget v3, v0, Lcom/cq/popo/core/Observation;->width:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2a

    iget v3, v0, Lcom/cq/popo/core/Observation;->height:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2a

    .line 241
    iget v3, v1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v2, Lcom/cq/popo/core/Observation$Point;->x:F

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v4, v5

    iget v5, v0, Lcom/cq/popo/core/Observation;->width:F

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 242
    iget v4, v1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v2, v2, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v2, v5

    iget v5, v0, Lcom/cq/popo/core/Observation;->height:F

    div-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 243
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->width()I

    move-result v2

    mul-int/lit8 v2, v2, 0x3

    int-to-float v2, v2

    iget v5, v0, Lcom/cq/popo/core/Observation;->width:F

    div-float/2addr v2, v5

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    int-to-float v1, v1

    iget v0, v0, Lcom/cq/popo/core/Observation;->height:F

    div-float/2addr v1, v0

    .line 244
    new-instance v0, Lcom/cq/duel/core/TapTarget;

    sub-float v5, v3, v2

    sub-float v6, v4, v1

    add-float/2addr v3, v2

    add-float/2addr v4, v1

    invoke-direct {v0, v5, v6, v3, v4}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    goto :goto_8

    .line 246
    :cond_2a
    move-object v0, v8

    :goto_8
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->phase()Lcom/cq/popo/DuelWaitPolicy$Phase;

    move-result-object v1

    sget-object v2, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne v1, v2, :cond_2c

    .line 250
    invoke-direct {v15, v8}, Lcom/cq/popo/PopoDuelBridge;->updateTownDeparture(Lcom/cq/duel/core/TapTarget;)V

    .line 251
    iget-wide v1, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    invoke-direct {v15, v0, v1, v2}, Lcom/cq/popo/PopoDuelBridge;->confirmedTownReturn(Lcom/cq/duel/core/TapTarget;J)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->resumeTownDeparture()Z

    move-result v1

    if-nez v1, :cond_2c

    .line 252
    :cond_2b
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    const-string v0, "\uacb0\ud22c\uc7a5 \uc774\ub3d9 \uc911 \u00b7 \ub2e4\uc74c \ud654\uba74 \ud655\uc778"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    .line 255
    :cond_2c
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    .line 256
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v1}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine;->endCombat()V

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {v1}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    .line 257
    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->updateTownDeparture(Lcom/cq/duel/core/TapTarget;)V

    .line 258
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    if-eqz v0, :cond_2d

    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    const-string v1, "leave-town"

    const/4 v2, 0x1

    invoke-direct {v15, v0, v1, v2}, Lcom/cq/popo/PopoDuelBridge;->queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V

    goto :goto_9

    :cond_2d
    const/4 v2, 0x1

    .line 259
    :goto_9
    const-string v0, "\ud3ec\ud3ec \ud0c0\uc774\uba38 \ub300\uae30 \u00b7 \uacb0\ud22c\uc7a5 \uc774\ub3d9"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v2

    .line 261
    :cond_2e
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v1

    if-nez v1, :cond_30

    iget-object v1, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v7, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq v1, v7, :cond_30

    iget-object v0, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_30

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v0, :cond_2f

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v0, :cond_2f

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v0, :cond_30

    .line 263
    :cond_2f
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0, v4, v2}, Lcom/cq/popo/DuelWaitPolicy;->onDuelMenu(ZZ)V

    .line 264
    :cond_30
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-nez v0, :cond_31

    return v3

    .line 265
    :cond_31
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->ensureMonitor()V

    .line 266
    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    .line 269
    if-eqz v5, :cond_34

    .line 270
    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v1, :cond_33

    .line 271
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    iget-object v1, v13, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v1, v1, Lcom/cq/duel/core/Vision$Result;->ticketState:Lcom/cq/duel/core/TicketState;

    invoke-virtual {v0, v1}, Lcom/cq/duel/core/TicketConsensus;->observeState(Lcom/cq/duel/core/TicketState;)Lcom/cq/duel/core/TicketState;

    move-result-object v0

    .line 272
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    iget-object v2, v13, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v2, v2, Lcom/cq/duel/core/Vision$Result;->tickets:Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Lcom/cq/duel/core/TicketConsensus;->observe(Ljava/lang/Integer;)I

    move-result v1

    if-ltz v1, :cond_32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_a

    :cond_32
    move-object v1, v8

    .line 273
    :goto_a
    goto :goto_b

    :cond_33
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {v1}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    move-object v1, v8

    .line 274
    :goto_b
    iput-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;

    move-object v11, v1

    goto :goto_c

    .line 269
    :cond_34
    move-object v11, v8

    .line 276
    :goto_c
    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v1, :cond_35

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->leftTown()V

    .line 277
    :cond_35
    invoke-direct {v15, v6, v0, v11}, Lcom/cq/popo/PopoDuelBridge;->settleAdmission(Lcom/cq/duel/core/DuelEngine$Screen;Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;)V

    .line 278
    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v1, :cond_36

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v1, :cond_36

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v1, :cond_36

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v1, :cond_37

    :cond_36
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->admit()V

    .line 281
    :cond_37
    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v1, :cond_38

    sget-object v1, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    if-ne v0, v1, :cond_38

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->emptyEntry()V

    .line 282
    :cond_38
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1, v4}, Lcom/cq/popo/DuelWaitPolicy;->observeEnabled(Z)V

    .line 283
    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v1, :cond_39

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v1, :cond_3c

    .line 284
    :cond_39
    iget-wide v1, v15, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    const-wide/16 v9, 0x0

    cmp-long v1, v1, v9

    if-gez v1, :cond_3a

    .line 285
    iget-wide v1, v15, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    const-wide/16 v9, 0x1

    add-long/2addr v1, v9

    iput-wide v1, v15, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    const-wide/16 v1, -0x1

    iput-wide v1, v15, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    iput-object v8, v15, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iput-object v8, v15, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 286
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v1}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine;->endCombat()V

    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v1}, Lcom/cq/duel/TouchController;->stop()V

    .line 288
    :cond_3a
    iget-wide v1, v13, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-wide v1, v15, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    .line 289
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->clearAdmission()V

    .line 290
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v2, :cond_3b

    const/4 v2, 0x1

    goto :goto_d

    :cond_3b
    move v2, v3

    :goto_d
    invoke-virtual {v1, v2, v4}, Lcom/cq/popo/DuelWaitPolicy;->result(ZZ)V

    .line 292
    :cond_3c
    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v1, :cond_3d

    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->pauseForQuiz()V

    const-string v0, "\ud034\uc988 \ucc98\ub9ac \uc911 \u00b7 \uacb0\ud22c \uc785\ub825 \uc77c\uc2dc \uc815\uc9c0"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    .line 294
    :cond_3d
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v1}, Lcom/cq/popo/DuelWaitPolicy;->returning()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 295
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v0}, Lcom/cq/duel/core/DuelEngine;->endCombat()V

    .line 296
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq v6, v0, :cond_42

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v0, :cond_3e

    goto :goto_e

    .line 298
    :cond_3e
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v0, :cond_3f

    sget-object v0, Lcom/cq/popo/PopoDuelBridge;->ENTRY_CLOSE:Lcom/cq/duel/core/TapTarget;

    const-string v1, "close-entry"

    invoke-direct {v15, v0, v1, v3}, Lcom/cq/popo/PopoDuelBridge;->queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V

    goto :goto_f

    .line 299
    :cond_3f
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v0, :cond_40

    sget-object v0, Lcom/cq/popo/PopoDuelBridge;->MODE_CLOSE:Lcom/cq/duel/core/TapTarget;

    const-string v1, "close-mode"

    invoke-direct {v15, v0, v1, v3}, Lcom/cq/popo/PopoDuelBridge;->queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V

    goto :goto_f

    .line 300
    :cond_40
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v0, :cond_41

    sget-object v0, Lcom/cq/popo/PopoDuelBridge;->TOWN:Lcom/cq/duel/core/TapTarget;

    const-string v1, "return-main"

    invoke-direct {v15, v0, v1, v3}, Lcom/cq/popo/PopoDuelBridge;->queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V

    goto :goto_f

    .line 301
    :cond_41
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    goto :goto_f

    .line 297
    :cond_42
    :goto_e
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Action;->RETURN_VILLAGE:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-static {v0}, Lcom/cq/duel/core/MenuTargets;->forAction(Lcom/cq/duel/core/DuelEngine$Action;)Lcom/cq/duel/core/TapTarget;

    move-result-object v0

    const-string v1, "return-result"

    invoke-direct {v15, v0, v1, v3}, Lcom/cq/popo/PopoDuelBridge;->queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V

    .line 302
    :goto_f
    const-string v0, "\uacb0\ud22c \uc885\ub8cc \u00b7 \ub9c8\uc744\uc5d0\uc11c \ud3ec\ud3ec \ud0c0\uc774\uba38 \ud655\uc778"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    .line 305
    :cond_43
    iget-object v1, v15, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    const/16 v22, 0x1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v23

    move-object/from16 v18, v1

    move-object/from16 v19, v6

    move-object/from16 v20, v0

    move-object/from16 v21, v11

    invoke-virtual/range {v18 .. v24}, Lcom/cq/duel/core/DuelEngine;->update(Lcom/cq/duel/core/DuelEngine$Screen;Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;ZJ)Lcom/cq/duel/core/DuelEngine$Decision;

    move-result-object v10

    .line 306
    iget-object v0, v10, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->NO_TICKETS:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne v0, v1, :cond_44

    .line 307
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lcom/cq/popo/DuelWaitPolicy;->returnToTown(Z)V

    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    .line 308
    sget-object v0, Lcom/cq/popo/PopoDuelBridge;->ENTRY_CLOSE:Lcom/cq/duel/core/TapTarget;

    const-string v1, "close-empty-entry"

    invoke-direct {v15, v0, v1, v3}, Lcom/cq/popo/PopoDuelBridge;->queueAux(Lcom/cq/duel/core/TapTarget;Ljava/lang/String;Z)V

    .line 309
    const-string v0, "\uacb0\ud22c\uc7a5 \ud2f0\ucf13 0\uac1c \u00b7 \ud3ec\ud3ec \ub300\uae30\ub85c \ubcf5\uadc0"

    invoke-direct {v15, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v9

    .line 311
    :cond_44
    const/4 v9, 0x1

    iget-object v0, v10, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-static {v0}, Lcom/cq/duel/core/MenuTargets;->forAction(Lcom/cq/duel/core/DuelEngine$Action;)Lcom/cq/duel/core/TapTarget;

    move-result-object v16

    .line 312
    nop

    .line 313
    iget-wide v7, v15, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-wide v4, v15, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    .line 314
    iget-wide v1, v15, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->combatEpoch()J

    move-result-wide v17

    move-object/from16 v19, v13

    iget-wide v13, v15, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    .line 315
    iget-object v0, v10, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v12, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    if-eq v0, v12, :cond_46

    iget-object v0, v10, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v12, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

    if-eq v0, v12, :cond_46

    iget-object v0, v10, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v12, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

    if-eq v0, v12, :cond_46

    iget-object v0, v10, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v12, Lcom/cq/duel/core/DuelEngine$Action;->NEXT:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne v0, v12, :cond_45

    goto :goto_10

    :cond_45
    move/from16 v20, v3

    goto :goto_11

    :cond_46
    :goto_10
    move/from16 v20, v9

    .line 316
    :goto_11
    new-instance v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;

    move-object v12, v0

    move-wide/from16 v23, v1

    move-object/from16 v1, p0

    move-wide v2, v7

    move-wide/from16 v26, v4

    move-wide/from16 v28, v7

    move/from16 v7, v20

    move-object v8, v10

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/PopoDuelBridge;JJLcom/cq/duel/core/DuelEngine$Screen;ZLcom/cq/duel/core/DuelEngine$Decision;)V

    .line 318
    invoke-virtual/range {v19 .. v19}, Lcom/cq/popo/DuelSnapshot;->overlayBounds()Landroid/graphics/Rect;

    move-result-object v22

    .line 319
    iget-object v0, v15, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    new-instance v1, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;

    move v2, v9

    move-object v9, v1

    move-object v3, v10

    move-object/from16 v10, p0

    move-object v8, v11

    move-object/from16 v11, v16

    move-wide v5, v13

    move-object/from16 v4, v19

    move-object v13, v3

    move/from16 v14, p1

    move-object v7, v15

    move-wide/from16 v15, v23

    move-wide/from16 v19, v5

    move-object/from16 v21, v4

    move-object/from16 v23, v8

    move-wide/from16 v24, v28

    invoke-direct/range {v9 .. v27}, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;-><init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/core/DuelEngine$Decision;IJJJLcom/cq/popo/DuelSnapshot;Landroid/graphics/Rect;Ljava/lang/Integer;JJ)V

    invoke-virtual {v0, v1}, Lcom/cq/duel/TouchController;->refreshCombat(Ljava/lang/Runnable;)V

    .line 329
    iget-object v0, v3, Lcom/cq/duel/core/DuelEngine$Decision;->status:Ljava/lang/String;

    invoke-direct {v7, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v2

    .line 139
    :cond_47
    move v2, v11

    move-object v7, v15

    .line 140
    :goto_12
    iget-object v0, v7, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/PopoDuelBridge;->onUnavailable()V

    const-string v0, "\uacb0\ud22c\uc7a5 \ucd5c\uc2e0 \ud654\uba74 \uc7ac\ud655\uc778 \uc911"

    invoke-direct {v7, v0}, Lcom/cq/popo/PopoDuelBridge;->blocked(Ljava/lang/String;)V

    return v2

    .line 141
    :cond_48
    return v3

    .line 132
    :cond_49
    :goto_13
    return v3
.end method

.method public onGeometryChanged()V
    .locals 1

    .line 586
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoDuelBridge;->invalidateGeometry(Z)V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    return-void
.end method

.method public onUnavailable()V
    .locals 4

    .line 499
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {v0}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->refreshSecurity()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    :cond_0
    return-void
.end method

.method public pauseForQuiz()V
    .locals 4

    .line 497
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v0}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v0}, Lcom/cq/duel/core/DuelEngine;->endCombat()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->stop()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {v0}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->entryAvailability:Lcom/cq/duel/core/TicketState;

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    return-void
.end method

.method public reset()V
    .locals 8

    .line 501
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v0

    iput v0, p0, Lcom/cq/popo/PopoDuelBridge;->session:I

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->commandEpoch:J

    iget-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->sceneEpoch:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->capturedAt:J

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    iput-object v4, p0, Lcom/cq/popo/PopoDuelBridge;->scene:Lcom/cq/duel/core/DuelEngine$Screen;

    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/cq/popo/PopoDuelBridge;->quizPaused:Z

    iput-boolean v4, p0, Lcom/cq/popo/PopoDuelBridge;->gameWasConfirmed:Z

    const/4 v5, 0x0

    iput-object v5, p0, Lcom/cq/popo/PopoDuelBridge;->verifiedViewport:Landroid/graphics/Rect;

    const/4 v6, -0x1

    iput v6, p0, Lcom/cq/popo/PopoDuelBridge;->gameWindowId:I

    .line 502
    iput-boolean v4, p0, Lcom/cq/popo/PopoDuelBridge;->geometryUnverified:Z

    iget-wide v6, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Lcom/cq/popo/PopoDuelBridge;->geometryGeneration:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->geometryChangedAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->probedGeometryGeneration:J

    .line 503
    iput v4, p0, Lcom/cq/popo/PopoDuelBridge;->width:I

    iput v4, p0, Lcom/cq/popo/PopoDuelBridge;->height:I

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    iput-object v6, p0, Lcom/cq/popo/PopoDuelBridge;->viewport:Landroid/graphics/Rect;

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    iput-object v6, p0, Lcom/cq/popo/PopoDuelBridge;->overlay:Landroid/graphics/Rect;

    .line 504
    iget-wide v6, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Lcom/cq/popo/PopoDuelBridge;->boutGeneration:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->startedGeneration:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->boutEndedAt:J

    iput-object v5, p0, Lcom/cq/popo/PopoDuelBridge;->pendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    iput-object v5, p0, Lcom/cq/popo/PopoDuelBridge;->geometryPendingStart:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    .line 505
    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->latestFrameAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->manualEntryLatestAt:J

    iput-boolean v4, p0, Lcom/cq/popo/PopoDuelBridge;->departedAdmission:Z

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearManualEntry()V

    .line 506
    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->policy:Lcom/cq/popo/DuelWaitPolicy;

    invoke-virtual {v2}, Lcom/cq/popo/DuelWaitPolicy;->reset()V

    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->engine:Lcom/cq/duel/core/DuelEngine;

    invoke-virtual {v2}, Lcom/cq/duel/core/DuelEngine;->reset()V

    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->tickets:Lcom/cq/duel/core/TicketConsensus;

    invoke-virtual {v2}, Lcom/cq/duel/core/TicketConsensus;->reset()V

    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v2}, Lcom/cq/duel/core/CombatInputGate;->stop()V

    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->touch:Lcom/cq/duel/TouchController;

    invoke-virtual {v2}, Lcom/cq/duel/TouchController;->stop()V

    .line 507
    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearAdmission()V

    .line 508
    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->inputGate:Lcom/cq/duel/core/CombatInputGate;

    invoke-virtual {v2}, Lcom/cq/duel/core/CombatInputGate;->begin()V

    .line 509
    :cond_0
    iget-object v2, p0, Lcom/cq/popo/PopoDuelBridge;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge;->securityTick:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/cq/popo/PopoDuelBridge;->clearTownReturn()V

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->townReturnLatestAt:J

    iput-object v5, p0, Lcom/cq/popo/PopoDuelBridge;->townDepartureTarget:Lcom/cq/duel/core/TapTarget;

    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAux:Ljava/lang/String;

    const-wide/32 v0, -0x186a0

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge;->lastAuxAt:J

    .line 510
    return-void
.end method
