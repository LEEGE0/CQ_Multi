.class public final Lcom/cq/popo/MultiService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "MultiService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/MultiService$WindowIdentity;,
        Lcom/cq/popo/MultiService$WindowScan;,
        Lcom/cq/popo/MultiService$DisplayGeometry;,
        Lcom/cq/popo/MultiService$WindowRecord;,
        Lcom/cq/popo/MultiService$WindowRefresh;
    }
.end annotation


# static fields
.field private static final CLOSE_BUTTON_WIDTH_DP:I = 0x18

.field private static final EXPAND_BUTTON_WIDTH_DP:I = 0x30

.field private static final HANDLE_WIDTH_DP:I = 0x10

.field private static final PANEL_WIDTH_DP:I = 0xdc

.field private static final gameDiagnosticArchive:Lcom/cq/popo/GameDiagnosticsArchive;

.field public static volatile instance:Lcom/cq/popo/MultiService;


# instance fields
.field private final approvedPackages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private bindingDialog:Landroid/app/AlertDialog;

.field private volatile bindingDialogOpen:Z

.field private captureBusy:Z

.field private volatile captureSequence:J

.field private captureTimeout:Ljava/lang/Runnable;

.field private collapseButton:Landroid/widget/Button;

.field private collapsed:Z

.field private compactRunButtons:[Landroid/widget/Button;

.field private volatile destroyed:Z

.field private duelButtons:[Landroid/widget/Button;

.field private expandedContent:Landroid/widget/LinearLayout;

.field private final frameWorkers:Lcom/cq/popo/PaneFrameWorkers;

.field private gestureBroker:Lcom/cq/popo/MultiGestureBroker;

.field private final identityWorkers:Ljava/util/concurrent/ExecutorService;

.field private volatile inputBlockedUntil:J

.field private labels:[Landroid/widget/TextView;

.field private lastCapture:J

.field private final lastGateTrace:[Ljava/lang/String;

.field private lastMetadataRequest:J

.field private final lastPaneTrace:[Ljava/lang/String;

.field private volatile lastWindowTrace:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private metadataAgain:Z

.field private metadataBusy:Z

.field private metadataWorkId:J

.field private final metadataWorker:Ljava/util/concurrent/ExecutorService;

.field private volatile overlaySnapshot:Landroid/graphics/Rect;

.field private panel:Landroid/widget/LinearLayout;

.field private panelHandle:Landroid/widget/TextView;

.field private panelParams:Landroid/view/WindowManager$LayoutParams;

.field private volatile panelWindowId:I

.field private panes:[Lcom/cq/popo/PopoService;

.field private final pulse:Ljava/lang/Runnable;

.field private runButtons:[Landroid/widget/Button;

.field private wasAnyRunning:Z

.field private final windowCache:Lcom/cq/popo/WindowMetadataCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/cq/popo/WindowMetadataCache<",
            "Lcom/cq/popo/MultiService$WindowScan;",
            ">;"
        }
    .end annotation
.end field

.field private final windowIdentities:Lcom/cq/popo/WindowIdentityCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/cq/popo/WindowIdentityCache<",
            "Lcom/cq/popo/MultiService$WindowIdentity;",
            ">;"
        }
    .end annotation
.end field

.field private wm:Landroid/view/WindowManager;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$8gB3oseWLEcg8b5Vl4bIjYPV5zg(Lcom/cq/popo/MultiService;)V
    .locals 0

    invoke-direct {p0}, Lcom/cq/popo/MultiService;->captureIfDue()V

    return-void
.end method

.method public static synthetic $r8$lambda$ihBnFVc0_LJY_tQ6uEfLA8RS0OY(Lcom/cq/popo/MultiService;)V
    .locals 0

    invoke-direct {p0}, Lcom/cq/popo/MultiService;->clampPanel()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 67
    new-instance v0, Lcom/cq/popo/GameDiagnosticsArchive;

    invoke-direct {v0}, Lcom/cq/popo/GameDiagnosticsArchive;-><init>()V

    sput-object v0, Lcom/cq/popo/MultiService;->gameDiagnosticArchive:Lcom/cq/popo/GameDiagnosticsArchive;

    return-void
.end method

.method public constructor <init>()V
    .locals 8

    .line 65
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 71
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    .line 72
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/MultiService;->worker:Ljava/util/concurrent/ExecutorService;

    .line 73
    new-instance v0, Lcom/cq/popo/PaneFrameWorkers;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda20;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-direct {v0, v1}, Lcom/cq/popo/PaneFrameWorkers;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->frameWorkers:Lcom/cq/popo/PaneFrameWorkers;

    .line 74
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/MultiService;->metadataWorker:Ljava/util/concurrent/ExecutorService;

    .line 75
    new-instance v0, Lcom/cq/popo/WindowMetadataCache;

    invoke-direct {v0}, Lcom/cq/popo/WindowMetadataCache;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    .line 76
    new-instance v0, Lcom/cq/popo/WindowIdentityCache;

    invoke-direct {v0}, Lcom/cq/popo/WindowIdentityCache;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    .line 78
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v7}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    const/4 v2, 0x2

    const/4 v3, 0x2

    const-wide/16 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->identityWorkers:Ljava/util/concurrent/ExecutorService;

    .line 80
    const-wide/16 v0, -0x3e8

    iput-wide v0, p0, Lcom/cq/popo/MultiService;->lastMetadataRequest:J

    .line 83
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {v2}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, p0, Lcom/cq/popo/MultiService;->approvedPackages:Ljava/util/Set;

    .line 86
    iput-wide v0, p0, Lcom/cq/popo/MultiService;->lastCapture:J

    .line 98
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    .line 99
    const/4 v0, -0x1

    iput v0, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    .line 100
    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/MultiService;->lastWindowTrace:Ljava/lang/String;

    .line 101
    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/cq/popo/MultiService;->lastPaneTrace:[Ljava/lang/String;

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/MultiService;->lastGateTrace:[Ljava/lang/String;

    .line 104
    new-instance v0, Lcom/cq/popo/MultiService$1;

    invoke-direct {v0, p0}, Lcom/cq/popo/MultiService$1;-><init>(Lcom/cq/popo/MultiService;)V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->pulse:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/MultiService;)Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/cq/popo/MultiService;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->refreshWindows()V

    return-void
.end method

.method static synthetic access$1000(Lcom/cq/popo/MultiService;)Landroid/widget/LinearLayout;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/cq/popo/MultiService;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->captureIfDue()V

    return-void
.end method

.method static synthetic access$300(Lcom/cq/popo/MultiService;)Landroid/os/Handler;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/cq/popo/MultiService;JLjava/util/List;Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cq/popo/MultiService;->processScreenshot(JLjava/util/List;Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V

    return-void
.end method

.method static synthetic access$500(Lcom/cq/popo/MultiService;JLjava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cq/popo/MultiService;->finishCaptureFailure(JLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;J)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cq/popo/MultiService;->analyzeFrame(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;J)V

    return-void
.end method

.method static synthetic access$702(Lcom/cq/popo/MultiService;J)J
    .locals 0

    .line 65
    iput-wide p1, p0, Lcom/cq/popo/MultiService;->inputBlockedUntil:J

    return-wide p1
.end method

.method static synthetic access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$900(Lcom/cq/popo/MultiService;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->clampPanel()V

    return-void
.end method

.method private addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V
    .locals 3

    .line 616
    if-lez p3, :cond_0

    invoke-direct {p0, p3}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-direct {p0, p3}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 617
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-nez p3, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-direct {p0, p3}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v1

    :goto_0
    if-nez p3, :cond_2

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    :goto_1
    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 618
    const/4 p3, 0x2

    invoke-direct {p0, p3}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 619
    return-void
.end method

.method private analyzeFrame(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;J)V
    .locals 11

    .line 553
    nop

    .line 555
    const/4 v0, 0x0

    :try_start_0
    iget-boolean v1, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 556
    :cond_0
    const/16 v1, 0x3c0

    const/4 v2, 0x1

    const/16 v3, 0x21c

    invoke-static {p2, v1, v3, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 557
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v4, 0x492

    invoke-static {v4, v3, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/high16 v3, -0x1000000

    :try_start_2
    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 558
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v4, 0x42d20000    # 105.0f

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v4, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 559
    iget-object v5, p1, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    move-object v6, p1

    move-object v7, v2

    move-object v8, p2

    move-wide v9, p3

    invoke-virtual/range {v5 .. v10}, Lcom/cq/popo/PopoService;->inspect(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;J)Lcom/cq/popo/core/Observation;

    move-result-object v8

    .line 562
    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v3, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, p1, v8}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda14;-><init>(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;Lcom/cq/popo/core/Observation;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 563
    move-object v5, p0

    move-object v6, p1

    move-object v7, v2

    move-wide v9, p3

    invoke-direct/range {v5 .. v10}, Lcom/cq/popo/MultiService;->diagnosticFrame(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;Lcom/cq/popo/core/Observation;J)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 568
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 569
    :cond_1
    if-eqz v1, :cond_2

    if-eq v1, p2, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 570
    :cond_2
    :goto_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 571
    goto :goto_4

    .line 568
    :catchall_0
    move-exception p1

    goto :goto_5

    .line 564
    :catch_0
    move-exception p3

    goto :goto_1

    .line 568
    :catchall_1
    move-exception p1

    goto :goto_6

    .line 564
    :catch_1
    move-exception p3

    move-object v2, v0

    :goto_1
    move-object v0, v1

    goto :goto_3

    .line 568
    :cond_3
    :goto_2
    nop

    .line 569
    nop

    .line 570
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 555
    return-void

    .line 568
    :catchall_2
    move-exception p1

    move-object v1, v0

    goto :goto_6

    .line 564
    :catch_2
    move-exception p3

    move-object v2, v0

    .line 565
    :goto_3
    :try_start_3
    const-string p4, "recognition"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "slot="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v3, v3, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " failed "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p4, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const-string p4, "CQ_Multi"

    const-string v1, "pane recognition unavailable"

    invoke-static {p4, v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 566
    iget-object p3, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance p4, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;

    invoke-direct {p4, p0, p1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;-><init>(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 568
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 569
    :cond_4
    if-eqz v0, :cond_2

    if-eq v0, p2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 572
    :goto_4
    return-void

    .line 568
    :catchall_3
    move-exception p1

    move-object v1, v0

    :goto_5
    move-object v0, v2

    :goto_6
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 569
    :cond_5
    if-eqz v1, :cond_6

    if-eq v1, p2, :cond_6

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 570
    :cond_6
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 571
    throw p1
.end method

.method private applyWindows(Lcom/cq/popo/MultiService$WindowScan;)V
    .locals 13

    .line 452
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    if-nez v0, :cond_0

    goto/16 :goto_8

    .line 454
    :cond_0
    iget-object v0, p1, Lcom/cq/popo/MultiService$WindowScan;->games:Ljava/util/List;

    invoke-static {v0}, Lcom/cq/popo/GameWindowPolicy;->automaticCandidates(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 455
    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v1

    const/4 v3, 0x1

    if-gez v1, :cond_1

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v1

    if-gez v1, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_1

    .line 456
    iget-object v1, p1, Lcom/cq/popo/MultiService$WindowScan;->visible:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v4, v4, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/cq/popo/MultiService$WindowScan;->visible:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v4, v4, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 457
    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    aget-object v1, v1, v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-virtual {v1, v4}, Lcom/cq/popo/PopoService;->bind(Lcom/cq/popo/GameWindowPolicy$Candidate;)V

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    aget-object v1, v1, v3

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-virtual {v1, v0}, Lcom/cq/popo/PopoService;->bind(Lcom/cq/popo/GameWindowPolicy$Candidate;)V

    .line 460
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    array-length v1, v0

    move v4, v2

    :goto_0
    if-ge v4, v1, :cond_c

    aget-object v5, v0, v4

    .line 461
    iget-object v6, p1, Lcom/cq/popo/MultiService$WindowScan;->games:Ljava/util/List;

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v8

    invoke-static {v6, v7, v8}, Lcom/cq/popo/GameWindowPolicy;->selected(Ljava/util/List;Ljava/lang/String;I)Lcom/cq/popo/GameWindowPolicy$Candidate;

    move-result-object v6

    .line 462
    if-eqz v6, :cond_2

    move v7, v3

    goto :goto_1

    :cond_2
    move v7, v2

    .line 463
    :goto_1
    iget-object v8, p1, Lcom/cq/popo/MultiService$WindowScan;->refreshing:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cq/popo/MultiService$WindowRefresh;

    .line 464
    if-nez v6, :cond_6

    if-eqz v8, :cond_6

    iget-object v9, v8, Lcom/cq/popo/MultiService$WindowRefresh;->candidate:Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v11

    invoke-virtual {v9, v10, v11}, Lcom/cq/popo/GameWindowPolicy$Candidate;->matches(Ljava/lang/String;I)Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iget-wide v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->deadline:J

    cmp-long v9, v9, v11

    if-gez v9, :cond_6

    .line 465
    iget-object v9, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    iget-object v10, v8, Lcom/cq/popo/MultiService$WindowRefresh;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    invoke-virtual {v9, v10, v11, v12}, Lcom/cq/popo/WindowIdentityCache;->refreshing(Lcom/cq/popo/WindowIdentityCache$Key;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cq/popo/MultiService$WindowIdentity;

    iget-object v10, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    iget-object v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-virtual {v10, v11}, Lcom/cq/popo/WindowIdentityCache;->get(Lcom/cq/popo/WindowIdentityCache$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cq/popo/MultiService$WindowIdentity;

    .line 466
    if-eqz v10, :cond_4

    iget-object v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->identity:Lcom/cq/popo/MultiService$WindowIdentity;

    iget-object v11, v11, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    iget-object v12, v10, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    iget-object v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->identity:Lcom/cq/popo/MultiService$WindowIdentity;

    iget-boolean v11, v11, Lcom/cq/popo/MultiService$WindowIdentity;->manual:Z

    iget-boolean v12, v10, Lcom/cq/popo/MultiService$WindowIdentity;->manual:Z

    if-ne v11, v12, :cond_4

    iget-object v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->identity:Lcom/cq/popo/MultiService$WindowIdentity;

    iget-object v11, v11, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    if-nez v11, :cond_3

    iget-object v10, v10, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    if-nez v10, :cond_4

    goto :goto_2

    :cond_3
    iget-object v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->identity:Lcom/cq/popo/MultiService$WindowIdentity;

    iget-object v11, v11, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    iget-object v10, v10, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    .line 467
    invoke-virtual {v11, v10}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    :goto_2
    move v10, v3

    goto :goto_3

    :cond_4
    move v10, v2

    .line 470
    :goto_3
    iget-object v11, v8, Lcom/cq/popo/MultiService$WindowRefresh;->identity:Lcom/cq/popo/MultiService$WindowIdentity;

    if-eq v9, v11, :cond_5

    if-eqz v10, :cond_6

    :cond_5
    iget-object v6, v8, Lcom/cq/popo/MultiService$WindowRefresh;->candidate:Lcom/cq/popo/GameWindowPolicy$Candidate;

    .line 472
    :cond_6
    if-eqz v6, :cond_7

    iget-object v8, p1, Lcom/cq/popo/MultiService$WindowScan;->visible:Ljava/util/Set;

    iget v9, v6, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    move v8, v3

    goto :goto_4

    :cond_7
    move v8, v2

    .line 473
    :goto_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "selected="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " pkg="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " candidate="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " refreshing="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-nez v7, :cond_8

    if-eqz v6, :cond_8

    move v7, v3

    goto :goto_5

    :cond_8
    move v7, v2

    :goto_5
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " visible="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " running="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->running()Z

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " bounds="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-nez v6, :cond_9

    const-string v9, "missing"

    goto :goto_6

    :cond_9
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v6, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v6, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v6, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v6, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_6
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 474
    iget-object v9, p0, Lcom/cq/popo/MultiService;->lastPaneTrace:[Ljava/lang/String;

    iget v10, v5, Lcom/cq/popo/PopoService;->slot:I

    sub-int/2addr v10, v3

    aget-object v9, v9, v10

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    iget-object v9, p0, Lcom/cq/popo/MultiService;->lastPaneTrace:[Ljava/lang/String;

    iget v10, v5, Lcom/cq/popo/PopoService;->slot:I

    sub-int/2addr v10, v3

    aput-object v7, v9, v10

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "slot"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v5, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v7}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    :cond_a
    if-nez v6, :cond_b

    const/4 v7, 0x0

    goto :goto_7

    :cond_b
    iget-object v7, p1, Lcom/cq/popo/MultiService$WindowScan;->occlusions:Ljava/util/Map;

    iget v9, v6, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/PaneOcclusion;

    :goto_7
    invoke-virtual {v5, v7}, Lcom/cq/popo/PopoService;->updateOcclusion(Lcom/cq/popo/PaneOcclusion;)V

    invoke-virtual {v5, v6, v8}, Lcom/cq/popo/PopoService;->updateWindow(Lcom/cq/popo/GameWindowPolicy$Candidate;Z)V

    .line 460
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 477
    :cond_c
    return-void

    .line 452
    :cond_d
    :goto_8
    return-void
.end method

.method static archiveGameDiagnostics(IJLcom/cq/popo/MultiDiagnostics$Snapshot;)V
    .locals 1

    .line 70
    sget-object v0, Lcom/cq/popo/MultiService;->gameDiagnosticArchive:Lcom/cq/popo/GameDiagnosticsArchive;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/cq/popo/GameDiagnosticsArchive;->sample(IJLcom/cq/popo/MultiDiagnostics$Snapshot;)V

    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 4

    .line 602
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 603
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 605
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 606
    const v2, 0x10100a7

    filled-new-array {v2}, [I

    move-result-object v2

    const v3, -0xad9d86

    invoke-direct {p0, v3}, Lcom/cq/popo/MultiService;->buttonShape(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 607
    new-array p1, p1, [I

    const v2, -0xcac1af

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->buttonShape(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 608
    const/16 p1, 0x1c

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumHeight(I)V

    const/16 p1, 0x18

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 609
    const/4 p1, 0x5

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v1

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance p1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda26;

    invoke-direct {p1, p2}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda26;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    new-instance p1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda27;

    invoke-direct {p1, p2}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda27;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private buttonShape(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 613
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private captureIfDue()V
    .locals 10

    .line 499
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->captureBusy:Z

    if-nez v0, :cond_5

    invoke-direct {p0}, Lcom/cq/popo/MultiService;->screenUnlocked()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 500
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/cq/popo/MultiService;->lastCapture:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x15e

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    .line 501
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 502
    iget-object v3, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_3

    aget-object v7, v3, v6

    iget-object v8, p0, Lcom/cq/popo/MultiService;->frameWorkers:Lcom/cq/popo/PaneFrameWorkers;

    iget v9, v7, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v8, v9}, Lcom/cq/popo/PaneFrameWorkers;->busy(I)Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7, v0, v1}, Lcom/cq/popo/PopoService;->wantsCapture(J)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Lcom/cq/popo/PopoService;->frameRequest()Lcom/cq/popo/PopoService$FrameRequest;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 503
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    return-void

    .line 504
    :cond_4
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/cq/popo/MultiService;->captureBusy:Z

    iput-wide v0, p0, Lcom/cq/popo/MultiService;->lastCapture:J

    iget-wide v0, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    .line 505
    new-instance v3, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda21;-><init>(Lcom/cq/popo/MultiService;JLjava/util/List;)V

    iput-object v3, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    .line 506
    iget-object v3, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    iget-object v4, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    const-wide/16 v6, 0x1770

    invoke-virtual {v3, v4, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 507
    :try_start_0
    iget-object v3, p0, Lcom/cq/popo/MultiService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/cq/popo/MultiService$2;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/cq/popo/MultiService$2;-><init>(Lcom/cq/popo/MultiService;JLjava/util/List;)V

    invoke-virtual {p0, v5, v3, v4}, Lcom/cq/popo/MultiService;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 510
    goto :goto_1

    :catch_0
    move-exception v3

    const-string v3, "\ud654\uba74 \ucea1\ucc98 \uc7ac\uc2dc\ub3c4 \uc911"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/cq/popo/MultiService;->finishCaptureFailure(JLjava/util/List;Ljava/lang/String;)V

    .line 511
    :goto_1
    return-void

    .line 499
    :cond_5
    :goto_2
    return-void
.end method

.method private clampPanel()V
    .locals 5

    .line 682
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto :goto_1

    .line 683
    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iget-object v1, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v1, v0, Landroid/graphics/Point;->x:I

    if-lez v1, :cond_4

    iget v1, v0, Landroid/graphics/Point;->y:I

    if-gtz v1, :cond_1

    goto :goto_0

    .line 684
    :cond_1
    const/16 v1, 0xdc

    invoke-direct {p0, v1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v1

    iget v2, v0, Landroid/graphics/Point;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    .line 685
    iget-object v3, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v4, v0, Landroid/graphics/Point;->x:I

    invoke-static {v3, v4, v1}, Lcom/cq/popo/GameWindowPolicy;->clampPanelAxis(III)I

    move-result v3

    iget-object v4, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v4, v0, v2}, Lcom/cq/popo/GameWindowPolicy;->clampPanelAxis(III)I

    move-result v0

    .line 686
    iget-object v2, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne v1, v2, :cond_2

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v3, v2, :cond_2

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    if-eq v0, v2, :cond_3

    .line 687
    :cond_2
    iget-object v2, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 688
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 690
    :cond_3
    return-void

    .line 683
    :cond_4
    :goto_0
    return-void

    .line 682
    :cond_5
    :goto_1
    return-void
.end method

.method private diagnosticFrame(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;Lcom/cq/popo/core/Observation;J)V
    .locals 17

    .line 740
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-wide/from16 v2, p4

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 741
    sget-object v6, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    iget-object v7, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v7, v7, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v6, v7, v4, v5}, Lcom/cq/popo/MultiDiagnostics;->frameDue(IJ)Z

    move-result v6

    if-nez v6, :cond_0

    return-void

    .line 742
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    mul-int v7, v6, v15

    new-array v14, v7, [I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    move-object/from16 v7, p2

    move-object v8, v14

    move v10, v6

    move v13, v6

    move-object/from16 v16, v14

    move v14, v15

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 743
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "window="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v8}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " pkg="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v8}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " generation="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->generation:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " token="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " current="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " application="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {v8}, Lcom/cq/popo/PaneGeometry;->windowBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " content="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {v8}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " controls="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/cq/popo/PopoService$FrameRequest;->controls:Landroid/graphics/Rect;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " capturedAt="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " age="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-long/2addr v4, v2

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " screen="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "null"

    if-nez v1, :cond_1

    move-object v7, v5

    goto :goto_0

    :cond_1
    :try_start_1
    iget-object v7, v1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    :goto_0
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 744
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " itemType="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    iget-object v5, v1, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " products="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v1, :cond_3

    const/4 v5, 0x0

    goto :goto_2

    :cond_3
    iget-object v5, v1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " rawFarm="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->rawFarmScreen:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " farmOffsetX="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->farmOffsetX:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " duelEnabled="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-static {v5}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " duelActive="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v5}, Lcom/cq/popo/PopoService;->duelIsActive()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 745
    if-eqz v1, :cond_4

    iget-object v5, v1, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " duelScreen="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    iget-object v5, v5, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v5, v5, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " duelConfidence="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    iget-object v5, v5, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-wide v7, v5, Lcom/cq/duel/core/Vision$Result;->confidence:D

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " duelTickets="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    iget-object v5, v5, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object v5, v5, Lcom/cq/duel/core/Vision$Result;->ticketState:Lcom/cq/duel/core/TicketState;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 746
    :cond_4
    if-nez v1, :cond_5

    const/4 v1, 0x0

    goto :goto_3

    :cond_5
    iget-object v1, v1, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    .line 747
    :goto_3
    instance-of v5, v1, Lcom/cq/popo/QuizSnapshot;

    if-eqz v5, :cond_6

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " quizPresent="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object v5, v1

    check-cast v5, Lcom/cq/popo/QuizSnapshot;

    iget-object v5, v5, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-boolean v5, v5, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " quizCurrent="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    check-cast v1, Lcom/cq/popo/QuizSnapshot;

    iget v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    invoke-virtual {v1, v5}, Lcom/cq/popo/QuizSnapshot;->current(I)Z

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 748
    :cond_6
    sget-object v7, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    iget-object v1, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v8, v1, Lcom/cq/popo/PopoService;->slot:I

    move v9, v6

    move v10, v15

    move-object/from16 v11, v16

    move-object v12, v4

    invoke-virtual/range {v7 .. v12}, Lcom/cq/popo/MultiDiagnostics;->frame(III[ILjava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "frame"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v5, v5, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    invoke-virtual/range {p1 .. p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v0, v0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v0, v0, Lcom/cq/popo/PopoService;->slot:I

    sget-object v1, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/cq/popo/MultiActivity;->diagnosticHeader()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "Frozen after the latest sampled game analysis.\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/cq/popo/MultiDiagnostics;->snapshot(Ljava/lang/String;)Lcom/cq/popo/MultiDiagnostics$Snapshot;

    move-result-object v1

    invoke-static {v0, v2, v3, v1}, Lcom/cq/popo/MultiService;->archiveGameDiagnostics(IJLcom/cq/popo/MultiDiagnostics$Snapshot;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 750
    :cond_7
    goto :goto_4

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "frame snapshot unavailable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "diagnostics"

    invoke-static {v1, v0}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    :goto_4
    return-void
.end method

.method private discoverIdentity(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Job;)V
    .locals 8

    .line 332
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 333
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "identity"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p2, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v3, v3, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "started window="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v4, v4, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " at="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    if-eqz v3, :cond_0

    :try_start_1
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 337
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 338
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    new-instance v6, Lcom/cq/popo/MultiService$WindowIdentity;

    invoke-direct {p0, v4}, Lcom/cq/popo/MultiService;->manualApplication(Ljava/lang/String;)Z

    move-result v7

    invoke-direct {v6, v4, v5, v7}, Lcom/cq/popo/MultiService$WindowIdentity;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Z)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v2, v6

    goto :goto_0

    .line 340
    :catch_0
    move-exception v4

    goto :goto_1

    .line 341
    :cond_0
    :goto_0
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->recycle()V

    const-string p1, "root null or package missing"

    goto :goto_2

    :catchall_0
    move-exception p2

    goto/16 :goto_4

    .line 340
    :catch_1
    move-exception v4

    move-object v3, v2

    :goto_1
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CQ_Multi"

    const-string v7, "window identity unavailable"

    invoke-static {v6, v7, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 341
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :cond_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->recycle()V

    move-object p1, v5

    .line 342
    :goto_2
    iget-object v3, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, p2, v2, v4, v5}, Lcom/cq/popo/WindowIdentityCache;->complete(Lcom/cq/popo/WindowIdentityCache$Job;Ljava/lang/Object;J)Z

    move-result v3

    .line 343
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "root"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p2, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v5, v5, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "completed window="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p2, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v6, v6, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " accepted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v2, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " root="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v2, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " manual="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v1, v2, Lcom/cq/popo/MultiService$WindowIdentity;->manual:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    if-nez v3, :cond_4

    iget-object p1, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    iget-object p2, p2, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Lcom/cq/popo/WindowIdentityCache;->refreshing(Lcom/cq/popo/WindowIdentityCache$Key;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 345
    :cond_4
    iget-object p1, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance p2, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda22;

    invoke-direct {p2, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda22;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 346
    :cond_5
    return-void

    .line 341
    :catchall_1
    move-exception p2

    move-object v2, v3

    :goto_4
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :cond_6
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->recycle()V

    throw p2
.end method

.method private dp(I)I
    .locals 1

    .line 752
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private finishCapture(J)V
    .locals 2

    .line 574
    iget-wide v0, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/MultiService;->captureBusy:Z

    iget-object p1, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    .line 575
    return-void
.end method

.method private finishCaptureFailure(JLjava/util/List;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/cq/popo/PopoService$FrameRequest;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 577
    iget-wide v0, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/MultiService;->finishCapture(J)V

    iget-wide p1, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    .line 578
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/cq/popo/PopoService$FrameRequest;

    iget-boolean p3, p2, Lcom/cq/popo/PopoService$FrameRequest;->analysisQueued:Z

    if-nez p3, :cond_1

    invoke-virtual {p2}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p2, p2, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    const/16 p3, 0x1c2

    invoke-virtual {p2, p4, p3}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    goto :goto_0

    .line 579
    :cond_2
    return-void
.end method

.method public static gameDiagnostics()Lcom/cq/popo/MultiDiagnostics$Snapshot;
    .locals 1

    .line 68
    sget-object v0, Lcom/cq/popo/MultiService;->gameDiagnosticArchive:Lcom/cq/popo/GameDiagnosticsArchive;

    invoke-virtual {v0}, Lcom/cq/popo/GameDiagnosticsArchive;->latest()Lcom/cq/popo/MultiDiagnostics$Snapshot;

    move-result-object v0

    return-object v0
.end method

.method private gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/cq/popo/MultiService;->lastGateTrace:[Ljava/lang/String;

    iget v1, p1, Lcom/cq/popo/PopoService;->slot:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->lastGateTrace:[Ljava/lang/String;

    iget v1, p1, Lcom/cq/popo/PopoService;->slot:I

    add-int/lit8 v1, v1, -0x1

    aput-object p3, v0, v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "input"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " window="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->windowId()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    :cond_0
    return p2
.end method

.method private isOurOverlay(Landroid/graphics/Rect;)Z
    .locals 4

    .line 448
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->overlayBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    iget v3, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v1, v2, :cond_0

    iget v1, p1, Landroid/graphics/Rect;->right:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v1, v2, :cond_0

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic lambda$button$15(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 609
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$button$16(Ljava/lang/Runnable;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 610
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return p2
.end method

.method private liveOcclusion(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PaneOcclusion;
    .locals 8

    .line 413
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/WindowMetadataCache;->fresh(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiService$WindowScan;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->geometry()Lcom/cq/popo/PaneGeometry;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 414
    :cond_0
    iget-object v2, v0, Lcom/cq/popo/MultiService$WindowScan;->byId:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/GameWindowPolicy$Candidate;

    .line 415
    if-eqz v2, :cond_2

    iget-object v3, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Landroid/graphics/Rect;

    iget v4, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v5, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v6, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget v7, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->geometry()Lcom/cq/popo/PaneGeometry;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/PaneGeometry;->windowBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 416
    :cond_1
    iget-object p1, v0, Lcom/cq/popo/MultiService$WindowScan;->occlusions:Ljava/util/Map;

    iget v0, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/popo/PaneOcclusion;

    return-object p1

    .line 415
    :cond_2
    :goto_0
    return-object v1

    .line 413
    :cond_3
    :goto_1
    return-object v1
.end method

.method private loadTemplates()Ljava/util/Map;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 581
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 582
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/MultiService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "templates/catalog.txt"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 583
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const-string v3, ".png"

    if-eqz v2, :cond_4

    .line 584
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 585
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/MultiService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "templates/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 586
    :try_start_2
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v12, :cond_2

    .line 587
    :try_start_3
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    mul-int v4, v13, v14

    new-array v15, v4, [I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object v4, v12

    move-object v5, v15

    move v7, v13

    move v10, v13

    move v11, v14

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    new-instance v4, Lcom/cq/popo/core/RgbImage;

    invoke-direct {v4, v13, v14, v15}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 588
    :try_start_4
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 589
    if-eqz v3, :cond_1

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 585
    :cond_1
    goto :goto_0

    .line 588
    :catchall_0
    move-exception v0

    :try_start_6
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    throw v0

    .line 586
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 585
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_3

    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_8
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 591
    :cond_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 592
    const-string v1, "east_stage2_name"

    const-string v2, "east_stage3_name"

    const-string v4, "east_region_card"

    const-string v5, "east_stage_title"

    const-string v6, "east_stage1_name"

    filled-new-array {v4, v5, v6, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_2
    const/4 v4, 0x5

    if-ge v2, v4, :cond_8

    aget-object v4, v1, v2

    .line 593
    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/MultiService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "challenge-stages/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 594
    :try_start_9
    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v14
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    if-eqz v14, :cond_6

    .line 595
    :try_start_a
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    mul-int v6, v15, v13

    new-array v12, v6, [I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v6, v14

    move-object v7, v12

    move v9, v15

    move-object/from16 v16, v12

    move v12, v15

    move/from16 v17, v13

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    new-instance v6, Lcom/cq/popo/core/RgbImage;

    move-object/from16 v8, v16

    move/from16 v7, v17

    invoke-direct {v6, v15, v7, v8}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 596
    :try_start_b
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 597
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 592
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 596
    :catchall_3
    move-exception v0

    :try_start_c
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    throw v0

    .line 594
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 593
    :catchall_4
    move-exception v0

    move-object v1, v0

    if-eqz v5, :cond_7

    :try_start_d
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw v1

    .line 599
    :cond_8
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 582
    :catchall_6
    move-exception v0

    move-object v2, v0

    :try_start_e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    goto :goto_4

    :catchall_7
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v2
.end method

.method private manualApplication(Ljava/lang/String;)Z
    .locals 1

    .line 432
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/cq/popo/VisibleApplicationPolicy;->manualApplication(Ljava/lang/String;Landroid/content/pm/PackageManager;)Z

    move-result p1

    return p1
.end method

.method private maskForeignPixels(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    .line 421
    iget-object v0, p1, Lcom/cq/popo/PopoService$FrameRequest;->coverage:Lcom/cq/popo/PaneOcclusion;

    if-eqz v0, :cond_3

    .line 422
    iget-object v0, p1, Lcom/cq/popo/PopoService$FrameRequest;->coverage:Lcom/cq/popo/PaneOcclusion;

    invoke-virtual {v0}, Lcom/cq/popo/PaneOcclusion;->mask()Landroid/graphics/Region;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Region;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p2

    .line 423
    :cond_0
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 425
    :try_start_0
    iget-object p1, p1, Lcom/cq/popo/PopoService$FrameRequest;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {p1}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object p1

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 426
    new-instance v3, Landroid/graphics/RegionIterator;

    invoke-direct {v3, v0}, Landroid/graphics/RegionIterator;-><init>(Landroid/graphics/Region;)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 427
    :goto_0
    invoke-virtual {v3, v0}, Landroid/graphics/RegionIterator;->next(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget v4, p1, Landroid/graphics/Rect;->left:I

    neg-int v4, v4

    iget v5, p1, Landroid/graphics/Rect;->top:I

    neg-int v5, v5

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Rect;->offset(II)V

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 428
    :cond_1
    return-object p2

    .line 429
    :catch_0
    move-exception p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    throw p1

    .line 423
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "empty masked capture"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 421
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "missing capture occlusion"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private occlusion(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Lcom/cq/popo/PaneOcclusion;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiService$WindowRecord;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Lcom/cq/popo/PaneOcclusion;"
        }
    .end annotation

    .line 401
    new-instance v0, Lcom/cq/popo/PaneGeometry;

    new-instance v1, Landroid/graphics/Rect;

    iget v2, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v3, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v4, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget v5, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v0, v1}, Lcom/cq/popo/PaneGeometry;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 402
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    new-instance v3, Landroid/graphics/Region;

    invoke-direct {v3, v2}, Landroid/graphics/Region;-><init>(Landroid/graphics/Rect;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 403
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/popo/MultiService$WindowRecord;

    .line 404
    iget v2, p3, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v3, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-eq v2, v3, :cond_1

    iget v2, p3, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    iget v3, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->layer:I

    if-gt v2, v3, :cond_2

    goto :goto_1

    .line 405
    :cond_2
    iget v2, p3, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-ltz v2, :cond_3

    iget v2, p3, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v3, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-eq v2, v3, :cond_4

    :cond_3
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p3, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    iget v2, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-gez v2, :cond_5

    iget-object v2, p3, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->isOurOverlay(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    .line 406
    :goto_2
    if-eqz v2, :cond_6

    goto :goto_1

    .line 407
    :cond_6
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p3, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    if-eqz v3, :cond_7

    iget-object v3, p3, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    invoke-virtual {v3}, Landroid/graphics/Region;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    new-instance v3, Landroid/graphics/Region;

    iget-object v4, p3, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    invoke-direct {v3, v4}, Landroid/graphics/Region;-><init>(Landroid/graphics/Region;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v3

    goto :goto_3

    :catch_0
    move-exception v3

    .line 408
    :cond_7
    :goto_3
    if-nez v2, :cond_8

    new-instance v2, Landroid/graphics/Region;

    iget-object p3, p3, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-direct {v2, p3}, Landroid/graphics/Region;-><init>(Landroid/graphics/Rect;)V

    :cond_8
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    goto :goto_1

    .line 410
    :cond_9
    new-instance p1, Lcom/cq/popo/PaneOcclusion;

    invoke-direct {p1, v0, v1}, Lcom/cq/popo/PaneOcclusion;-><init>(Landroid/graphics/Rect;Ljava/util/List;)V

    return-object p1
.end method

.method static openGameDiagnostics()Lcom/cq/popo/GameDiagnosticsArchive$Lease;
    .locals 1

    .line 69
    sget-object v0, Lcom/cq/popo/MultiService;->gameDiagnosticArchive:Lcom/cq/popo/GameDiagnosticsArchive;

    invoke-virtual {v0}, Lcom/cq/popo/GameDiagnosticsArchive;->open()Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    move-result-object v0

    return-object v0
.end method

.method private processScreenshot(JLjava/util/List;Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/cq/popo/PopoService$FrameRequest;",
            ">;",
            "Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;",
            ")V"
        }
    .end annotation

    .line 513
    move-object/from16 v7, p0

    move-wide/from16 v8, p1

    const-string v10, "CQ_Multi"

    const-string v11, "capture"

    invoke-virtual/range {p4 .. p4}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v12

    .line 515
    :try_start_0
    iget-wide v0, v7, Lcom/cq/popo/MultiService;->captureSequence:J

    cmp-long v0, v8, v0

    if-nez v0, :cond_d

    iget-boolean v0, v7, Lcom/cq/popo/MultiService;->destroyed:Z

    if-eqz v0, :cond_0

    move-object/from16 v19, v12

    goto/16 :goto_d

    .line 516
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual/range {p4 .. p4}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getTimestamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 517
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_c

    const-wide/16 v2, 0x708

    cmp-long v2, v0, v2

    if-gez v2, :cond_c

    .line 518
    invoke-virtual/range {p4 .. p4}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v2

    invoke-static {v12, v2}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v14
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 519
    if-eqz v14, :cond_b

    .line 520
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v15, 0x0

    invoke-virtual {v14, v2, v15}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 521
    :try_start_2
    invoke-virtual/range {p4 .. p4}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getTimestamp()J

    move-result-wide v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "screenshot="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "x"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " capturedAt="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " age="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " requests="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/cq/popo/PopoService$FrameRequest;

    .line 523
    invoke-virtual {v6}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, v7, Lcom/cq/popo/MultiService;->destroyed:Z
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    if-eqz v0, :cond_1

    goto :goto_0

    .line 524
    :cond_1
    nop

    .line 526
    :try_start_3
    iget-object v0, v6, Lcom/cq/popo/PopoService$FrameRequest;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {v0}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 527
    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-ltz v1, :cond_5

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-ltz v1, :cond_5

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_5

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_5

    .line 528
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v13

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v5, v1, v2, v13, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 531
    if-ne v1, v5, :cond_2

    :try_start_4
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v5, v0, v15}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 544
    :catchall_0
    move-exception v0

    move-object v13, v1

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    goto/16 :goto_8

    .line 542
    :catch_0
    move-exception v0

    move-wide/from16 v17, v3

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    move-object v14, v6

    goto/16 :goto_5

    .line 532
    :cond_2
    :goto_1
    if-eqz v1, :cond_4

    .line 533
    :try_start_5
    invoke-direct {v7, v6, v1}, Lcom/cq/popo/MultiService;->maskForeignPixels(Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eq v0, v1, :cond_3

    :try_start_6
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_2

    :cond_3
    move-object v0, v1

    .line 534
    :goto_2
    const/4 v1, 0x1

    :try_start_7
    iput-boolean v1, v6, Lcom/cq/popo/PopoService$FrameRequest;->analysisQueued:Z

    .line 535
    iget-object v13, v7, Lcom/cq/popo/MultiService;->frameWorkers:Lcom/cq/popo/PaneFrameWorkers;

    iget-object v1, v6, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v2, v1, Lcom/cq/popo/PopoService;->slot:I

    new-instance v1, Lcom/cq/popo/MultiService$3;
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    move-object/from16 p4, v1

    move v15, v2

    move-object/from16 v2, p0

    move-wide/from16 v17, v3

    move-object v3, v6

    move-object v4, v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    move-object v14, v6

    move-wide/from16 v5, v17

    :try_start_8
    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/MultiService$3;-><init>(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;J)V

    move-object/from16 v0, p4

    invoke-virtual {v13, v15, v0}, Lcom/cq/popo/PaneFrameWorkers;->submit(ILcom/cq/popo/PaneFrameWorkers$Task;)Z
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 544
    goto/16 :goto_6

    :catchall_1
    move-exception v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    goto/16 :goto_7

    .line 532
    :cond_4
    move-wide/from16 v17, v3

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    move-object v14, v6

    :try_start_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "empty pane frame"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 542
    :catch_1
    move-exception v0

    goto :goto_5

    .line 527
    :cond_5
    move-wide/from16 v17, v3

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    move-object v14, v6

    :try_start_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "window outside screenshot"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 544
    :catchall_2
    move-exception v0

    goto :goto_3

    .line 542
    :catch_2
    move-exception v0

    goto :goto_4

    .line 544
    :catchall_3
    move-exception v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    :goto_3
    const/4 v13, 0x0

    goto :goto_8

    .line 542
    :catch_3
    move-exception v0

    move-wide/from16 v17, v3

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    move-object v14, v6

    :goto_4
    const/4 v1, 0x0

    :goto_5
    :try_start_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "slot="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v14, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget v3, v3, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " crop failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "pane capture unavailable"

    invoke-static {v10, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, v7, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;

    invoke-direct {v2, v7, v8, v9, v14}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;-><init>(Lcom/cq/popo/MultiService;JLcom/cq/popo/PopoService$FrameRequest;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 544
    if-eqz v1, :cond_6

    if-eq v1, v12, :cond_6

    :try_start_c
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 546
    :cond_6
    :goto_6
    move-object v5, v12

    move-wide/from16 v3, v17

    move-object/from16 v12, v19

    move-object/from16 v14, v20

    const/4 v15, 0x0

    goto/16 :goto_0

    .line 544
    :catchall_4
    move-exception v0

    :goto_7
    move-object v13, v1

    :goto_8
    if-eqz v13, :cond_7

    if-eq v13, v12, :cond_7

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 545
    :cond_7
    throw v0

    .line 523
    :cond_8
    move-wide/from16 v17, v3

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    move-object/from16 v12, v19

    const/4 v15, 0x0

    goto/16 :goto_0

    .line 547
    :cond_9
    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    iget-object v0, v7, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;

    invoke-direct {v1, v7, v8, v9}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;-><init>(Lcom/cq/popo/MultiService;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 549
    if-eqz v12, :cond_a

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    :cond_a
    if-eqz v20, :cond_f

    goto/16 :goto_11

    :catchall_5
    move-exception v0

    goto :goto_9

    .line 548
    :catch_4
    move-exception v0

    goto :goto_a

    .line 549
    :catchall_6
    move-exception v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    :goto_9
    move-object v13, v12

    goto/16 :goto_12

    .line 548
    :catch_5
    move-exception v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    move-object v12, v5

    :goto_a
    move-object v13, v12

    goto :goto_10

    .line 549
    :catchall_7
    move-exception v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    :goto_b
    const/4 v13, 0x0

    goto/16 :goto_12

    .line 548
    :catch_6
    move-exception v0

    move-object/from16 v19, v12

    move-object/from16 v20, v14

    :goto_c
    const/4 v13, 0x0

    goto :goto_10

    .line 519
    :cond_b
    move-object/from16 v19, v12

    move-object/from16 v20, v14

    :try_start_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "empty screenshot"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_7
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 549
    :catchall_8
    move-exception v0

    goto :goto_b

    .line 548
    :catch_7
    move-exception v0

    goto :goto_c

    .line 517
    :cond_c
    move-object/from16 v19, v12

    :try_start_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stale screenshot"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_8
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 549
    :catchall_9
    move-exception v0

    goto :goto_e

    .line 548
    :catch_8
    move-exception v0

    goto :goto_f

    .line 515
    :cond_d
    move-object/from16 v19, v12

    .line 549
    :goto_d
    invoke-virtual/range {v19 .. v19}, Landroid/hardware/HardwareBuffer;->close()V

    .line 515
    return-void

    .line 549
    :catchall_a
    move-exception v0

    move-object/from16 v19, v12

    :goto_e
    const/4 v13, 0x0

    const/16 v20, 0x0

    goto :goto_12

    .line 548
    :catch_9
    move-exception v0

    move-object/from16 v19, v12

    :goto_f
    const/4 v13, 0x0

    const/16 v20, 0x0

    :goto_10
    :try_start_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "conversion failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "capture conversion unavailable"

    invoke-static {v10, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, v7, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda13;

    move-object/from16 v2, p3

    invoke-direct {v1, v7, v8, v9, v2}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda13;-><init>(Lcom/cq/popo/MultiService;JLjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_b

    .line 549
    if-eqz v13, :cond_e

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    :cond_e
    if-eqz v20, :cond_f

    :goto_11
    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->recycle()V

    :cond_f
    invoke-virtual/range {v19 .. v19}, Landroid/hardware/HardwareBuffer;->close()V

    .line 550
    return-void

    .line 549
    :catchall_b
    move-exception v0

    :goto_12
    if-eqz v13, :cond_10

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    :cond_10
    if-eqz v20, :cond_11

    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->recycle()V

    :cond_11
    invoke-virtual/range {v19 .. v19}, Landroid/hardware/HardwareBuffer;->close()V

    throw v0
.end method

.method private readDisplayClientBounds(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;
    .locals 8

    .line 382
    const-string v0, "display-client"

    :try_start_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 385
    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 386
    new-instance v2, Landroid/graphics/Rect;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Insets;->left:I

    add-int/2addr v3, v4

    iget v4, v1, Landroid/graphics/Rect;->top:I

    iget v5, p1, Landroid/graphics/Insets;->top:I

    add-int/2addr v4, v5

    iget v5, v1, Landroid/graphics/Rect;->right:I

    iget v6, p1, Landroid/graphics/Insets;->right:I

    sub-int/2addr v5, v6

    iget v6, v1, Landroid/graphics/Rect;->bottom:I

    iget v7, p1, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 387
    sget-object v3, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "display="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " visibleInsets="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " client="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, v4, v5, v0, p1}, Lcom/cq/popo/MultiDiagnostics;->state(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 388
    return-object v2

    .line 389
    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unavailable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private readDisplayCutoutBounds(Landroid/view/WindowMetrics;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/WindowMetrics;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 392
    const-string v0, "display-cutouts"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 394
    :try_start_0
    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    .line 395
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getBoundingRects()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 396
    :cond_1
    sget-object p1, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "physicalBounds="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v2, v3, v0, v4}, Lcom/cq/popo/MultiDiagnostics;->state(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 397
    nop

    .line 398
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 397
    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unavailable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private readDisplayGeometry()Lcom/cq/popo/MultiService$DisplayGeometry;
    .locals 4

    .line 372
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-nez v1, :cond_0

    return-object v0

    .line 374
    :cond_0
    iget-object v1, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    .line 375
    invoke-direct {p0, v1}, Lcom/cq/popo/MultiService;->readDisplayClientBounds(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v0

    .line 376
    :cond_1
    invoke-direct {p0, v1}, Lcom/cq/popo/MultiService;->readDisplayCutoutBounds(Landroid/view/WindowMetrics;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    .line 377
    :cond_2
    new-instance v3, Lcom/cq/popo/MultiService$DisplayGeometry;

    invoke-direct {v3, v2, v1}, Lcom/cq/popo/MultiService$DisplayGeometry;-><init>(Landroid/graphics/Rect;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 378
    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unavailable "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "display-geometry"

    invoke-static {v2, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private refreshWindows()V
    .locals 1

    .line 450
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    return-void
.end method

.method private requestIdentityDiscovery(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Key;)V
    .locals 6

    .line 320
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p2, v1, v2}, Lcom/cq/popo/WindowIdentityCache;->begin(Lcom/cq/popo/WindowIdentityCache$Key;J)Lcom/cq/popo/WindowIdentityCache$Job;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 321
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "identity"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p2, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "requested window="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p2, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " type="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p2, Lcom/cq/popo/WindowIdentityCache$Key;->type:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " outer="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p2, Lcom/cq/popo/WindowIdentityCache$Key;->left:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p2, Lcom/cq/popo/WindowIdentityCache$Key;->top:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p2, Lcom/cq/popo/WindowIdentityCache$Key;->right:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p2, Lcom/cq/popo/WindowIdentityCache$Key;->bottom:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    nop

    .line 324
    :try_start_0
    invoke-static {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->obtain(Landroid/view/accessibility/AccessibilityWindowInfo;)Landroid/view/accessibility/AccessibilityWindowInfo;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 325
    :try_start_1
    iget-object v1, p0, Lcom/cq/popo/MultiService;->identityWorkers:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0, p1, v0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda17;-><init>(Lcom/cq/popo/MultiService;Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Job;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 329
    goto :goto_1

    .line 326
    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    const/4 p1, 0x0

    .line 327
    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->recycle()V

    :cond_1
    iget-object p1, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {p1, v0}, Lcom/cq/popo/WindowIdentityCache;->abandon(Lcom/cq/popo/WindowIdentityCache$Job;)Z

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p2, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rejected window="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p2, p2, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    instance-of p1, v1, Ljava/util/concurrent/RejectedExecutionException;

    if-nez p1, :cond_2

    const-string p1, "CQ_Multi"

    const-string p2, "window discovery unavailable"

    invoke-static {p1, p2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 330
    :cond_2
    :goto_1
    return-void
.end method

.method private requestMetadataRefresh(Z)V
    .locals 10

    .line 348
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda18;-><init>(Lcom/cq/popo/MultiService;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 349
    :cond_0
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-nez v0, :cond_1

    goto :goto_0

    .line 350
    :cond_1
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->metadataBusy:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    iput-boolean v1, p0, Lcom/cq/popo/MultiService;->metadataAgain:Z

    :cond_2
    return-void

    .line 351
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    if-nez p1, :cond_4

    iget-wide v2, p0, Lcom/cq/popo/MultiService;->lastMetadataRequest:J

    sub-long v2, v6, v2

    const-wide/16 v4, 0x12c

    cmp-long p1, v2, v4

    if-gez p1, :cond_4

    return-void

    .line 352
    :cond_4
    iput-boolean v1, p0, Lcom/cq/popo/MultiService;->metadataBusy:Z

    iput-wide v6, p0, Lcom/cq/popo/MultiService;->lastMetadataRequest:J

    iget-wide v0, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    iput-wide v4, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    iget-object p1, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {p1}, Lcom/cq/popo/WindowMetadataCache;->epoch()J

    move-result-wide v8

    .line 353
    iget-object p1, p0, Lcom/cq/popo/MultiService;->metadataWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda19;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda19;-><init>(Lcom/cq/popo/MultiService;JJJ)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 365
    return-void

    .line 349
    :cond_5
    :goto_0
    return-void
.end method

.method private scanWindows()Lcom/cq/popo/MultiService$WindowScan;
    .locals 41

    .line 261
    move-object/from16 v1, p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 262
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 263
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 264
    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/MultiService;->readDisplayGeometry()Lcom/cq/popo/MultiService$DisplayGeometry;

    move-result-object v0

    .line 265
    if-nez v0, :cond_0

    new-instance v0, Lcom/cq/popo/MultiService$WindowScan;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-direct {v0, v3, v6, v1}, Lcom/cq/popo/MultiService$WindowScan;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;)V

    return-object v0

    .line 266
    :cond_0
    iget-object v7, v0, Lcom/cq/popo/MultiService$DisplayGeometry;->client:Landroid/graphics/Rect;

    iget-object v8, v0, Lcom/cq/popo/MultiService$DisplayGeometry;->cutouts:Ljava/util/List;

    .line 267
    iget-object v0, v1, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowIdentityCache;->epoch()J

    move-result-wide v10

    .line 269
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/MultiService;->getWindows()Ljava/util/List;

    move-result-object v0

    .line 270
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 271
    if-nez v14, :cond_1

    goto :goto_0

    .line 272
    :cond_1
    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v14, v15}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v15}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4

    if-eqz v0, :cond_2

    goto :goto_0

    .line 273
    :cond_2
    nop

    .line 274
    const/16 v16, 0x0

    :try_start_1
    new-instance v0, Landroid/graphics/Region;

    invoke-direct {v0}, Landroid/graphics/Region;-><init>()V

    invoke-virtual {v14, v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRegionInScreen(Landroid/graphics/Region;)V

    invoke-virtual {v0}, Landroid/graphics/Region;->isEmpty()Z

    move-result v17
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v17, :cond_3

    move-object/from16 v16, v0

    goto :goto_1

    :catch_0
    move-exception v0

    :cond_3
    :goto_1
    move-object/from16 v22, v16

    .line 275
    :try_start_2
    invoke-virtual {v14}, Landroid/view/accessibility/AccessibilityWindowInfo;->getId()I

    move-result v30

    invoke-virtual {v14}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v12

    .line 276
    const-string v16, ""
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_4

    .line 277
    move-object/from16 v32, v13

    const/4 v13, 0x3

    if-ne v12, v13, :cond_5

    :try_start_3
    invoke-virtual {v14}, Landroid/view/accessibility/AccessibilityWindowInfo;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v16
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    :cond_4
    move-object/from16 v20, v16

    goto :goto_2

    :catch_1
    move-exception v0

    .line 278
    :cond_5
    move-object/from16 v20, v16

    :goto_2
    :try_start_4
    new-instance v0, Lcom/cq/popo/MultiService$WindowRecord;

    invoke-virtual {v14}, Landroid/view/accessibility/AccessibilityWindowInfo;->getLayer()I

    move-result v18

    const-string v19, ""

    move-object v13, v15

    move-object v15, v0

    move/from16 v16, v30

    move/from16 v17, v12

    move-object/from16 v21, v13

    invoke-direct/range {v15 .. v22}, Lcom/cq/popo/MultiService$WindowRecord;-><init>(IIILjava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/graphics/Region;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    new-instance v0, Lcom/cq/popo/WindowIdentityCache$Key;

    iget v15, v13, Landroid/graphics/Rect;->left:I
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 v16, v8

    :try_start_5
    iget v8, v13, Landroid/graphics/Rect;->top:I
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_3

    move-object/from16 v17, v9

    :try_start_6
    iget v9, v13, Landroid/graphics/Rect;->right:I

    iget v13, v13, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v23, v0

    move/from16 v24, v30

    move/from16 v25, v12

    move/from16 v26, v15

    move/from16 v27, v8

    move/from16 v28, v9

    move/from16 v29, v13

    invoke-direct/range {v23 .. v29}, Lcom/cq/popo/WindowIdentityCache$Key;-><init>(IIIIII)V

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_2

    .line 280
    move-object/from16 v8, v16

    move-object/from16 v9, v17

    move-object/from16 v13, v32

    goto/16 :goto_0

    .line 281
    :catch_2
    move-exception v0

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_3

    .line 270
    :cond_6
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .line 281
    goto :goto_5

    :catch_4
    move-exception v0

    move-object/from16 v16, v8

    :goto_3
    move-object/from16 v17, v9

    :goto_4
    const-string v8, "CQ_Multi"

    const-string v9, "window metadata unavailable"

    invoke-static {v8, v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-interface {v4}, Ljava/util/List;->clear()V

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    .line 282
    :goto_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 283
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cq/popo/MultiService$WindowRecord;

    iget v12, v9, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    const/4 v13, 0x3

    if-ne v12, v13, :cond_7

    new-instance v12, Lcom/cq/popo/DisplayClientBounds$Bar;

    iget v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    iget-object v15, v9, Lcom/cq/popo/MultiService$WindowRecord;->title:Ljava/lang/String;

    iget-object v9, v9, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-direct {v12, v14, v15, v9}, Lcom/cq/popo/DisplayClientBounds$Bar;-><init>(ILjava/lang/CharSequence;Landroid/graphics/Rect;)V

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 284
    :cond_8
    iget-object v8, v1, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v8, v4, v10, v11}, Lcom/cq/popo/WindowIdentityCache;->reconcile(Ljava/util/List;J)Z

    move-result v4

    if-nez v4, :cond_9

    new-instance v0, Lcom/cq/popo/MultiService$WindowScan;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-direct {v0, v3, v6, v1}, Lcom/cq/popo/MultiService$WindowScan;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;)V

    return-object v0

    .line 285
    :cond_9
    const/4 v4, 0x0

    :goto_7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_14

    .line 286
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cq/popo/MultiService$WindowRecord;

    iget-object v9, v8, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    .line 287
    new-instance v14, Lcom/cq/popo/WindowIdentityCache$Key;

    iget v10, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v11, v8, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    iget v12, v9, Landroid/graphics/Rect;->left:I

    iget v13, v9, Landroid/graphics/Rect;->top:I

    iget v15, v9, Landroid/graphics/Rect;->right:I

    move-object/from16 v26, v3

    iget v3, v9, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v18, v14

    move/from16 v19, v10

    move/from16 v20, v11

    move/from16 v21, v12

    move/from16 v22, v13

    move/from16 v23, v15

    move/from16 v24, v3

    invoke-direct/range {v18 .. v24}, Lcom/cq/popo/WindowIdentityCache$Key;-><init>(IIIIII)V

    .line 288
    iget-object v3, v1, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v3, v14}, Lcom/cq/popo/WindowIdentityCache;->get(Lcom/cq/popo/WindowIdentityCache$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/MultiService$WindowIdentity;

    .line 289
    const/4 v15, 0x1

    if-nez v3, :cond_f

    .line 290
    iget-object v3, v1, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    invoke-virtual {v3, v14, v10, v11}, Lcom/cq/popo/WindowIdentityCache;->refreshing(Lcom/cq/popo/WindowIdentityCache$Key;J)Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/cq/popo/MultiService$WindowIdentity;

    .line 291
    iget v3, v8, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    if-ne v3, v15, :cond_b

    if-eqz v12, :cond_b

    iget-boolean v3, v12, Lcom/cq/popo/MultiService$WindowIdentity;->manual:Z

    if-eqz v3, :cond_b

    .line 292
    iget-object v3, v12, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    invoke-static {v9, v3, v7, v0}, Lcom/cq/popo/DisplayClientBounds;->applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Ljava/util/List;)Landroid/graphics/Rect;

    move-result-object v3

    .line 293
    new-instance v13, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget-object v10, v12, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    iget v11, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v15, v3, Landroid/graphics/Rect;->left:I

    move-object/from16 v36, v6

    iget v6, v3, Landroid/graphics/Rect;->top:I

    move-object/from16 v37, v0

    iget v0, v3, Landroid/graphics/Rect;->right:I

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v38, v7

    iget v7, v8, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    move-object/from16 v39, v2

    iget-object v2, v1, Lcom/cq/popo/MultiService;->approvedPackages:Ljava/util/Set;

    move/from16 v40, v4

    iget-object v4, v12, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v35

    move-object/from16 v27, v13

    move-object/from16 v28, v10

    move/from16 v29, v11

    move/from16 v30, v15

    move/from16 v31, v6

    move/from16 v32, v0

    move/from16 v33, v3

    move/from16 v34, v7

    invoke-direct/range {v27 .. v35}, Lcom/cq/popo/GameWindowPolicy$Candidate;-><init>(Ljava/lang/String;IIIIIIZ)V

    .line 294
    invoke-virtual {v13}, Lcom/cq/popo/GameWindowPolicy$Candidate;->valid()Z

    move-result v0

    if-eqz v0, :cond_a

    iget v0, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcom/cq/popo/MultiService$WindowRefresh;

    iget-object v3, v1, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v3, v14}, Lcom/cq/popo/WindowIdentityCache;->refreshDeadline(Lcom/cq/popo/WindowIdentityCache$Key;)J

    move-result-wide v3

    move-object v10, v2

    move-object v11, v14

    move-object v6, v14

    const/4 v7, 0x1

    move-wide v14, v3

    invoke-direct/range {v10 .. v15}, Lcom/cq/popo/MultiService$WindowRefresh;-><init>(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/MultiService$WindowIdentity;Lcom/cq/popo/GameWindowPolicy$Candidate;J)V

    move-object/from16 v10, v17

    invoke-interface {v10, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_a
    move-object v6, v14

    move-object/from16 v10, v17

    const/4 v7, 0x1

    goto :goto_8

    .line 291
    :cond_b
    move-object/from16 v37, v0

    move-object/from16 v39, v2

    move/from16 v40, v4

    move-object/from16 v36, v6

    move-object/from16 v38, v7

    move-object v6, v14

    move v7, v15

    move-object/from16 v10, v17

    .line 296
    :goto_8
    iget v0, v8, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    if-eq v0, v7, :cond_c

    iget v0, v8, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_d

    iget v0, v1, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-gez v0, :cond_d

    .line 297
    :cond_c
    iget v0, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityWindowInfo;

    invoke-direct {v1, v0, v6}, Lcom/cq/popo/MultiService;->requestIdentityDiscovery(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Key;)V

    .line 300
    :cond_d
    iget-object v0, v1, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v0, v6}, Lcom/cq/popo/WindowIdentityCache;->get(Lcom/cq/popo/WindowIdentityCache$Key;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/cq/popo/MultiService$WindowIdentity;

    .line 301
    if-nez v3, :cond_e

    move-object/from16 v27, v5

    move-object/from16 v5, v26

    move-object/from16 v3, v36

    move-object/from16 v11, v37

    move-object/from16 v6, v38

    move-object/from16 v2, v39

    move/from16 v4, v40

    goto/16 :goto_a

    .line 302
    :cond_e
    iget v0, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 289
    :cond_f
    move-object/from16 v37, v0

    move-object/from16 v39, v2

    move/from16 v40, v4

    move-object/from16 v36, v6

    move-object/from16 v38, v7

    move v7, v15

    move-object/from16 v10, v17

    .line 304
    :goto_9
    new-instance v0, Lcom/cq/popo/MultiService$WindowRecord;

    iget v2, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v4, v8, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    iget v6, v8, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    iget-object v11, v3, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    iget-object v12, v8, Lcom/cq/popo/MultiService$WindowRecord;->title:Ljava/lang/String;

    iget-object v13, v8, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    move-object/from16 v18, v0

    move/from16 v19, v2

    move/from16 v20, v4

    move/from16 v21, v6

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move-object/from16 v24, v9

    move-object/from16 v25, v13

    invoke-direct/range {v18 .. v25}, Lcom/cq/popo/MultiService$WindowRecord;-><init>(IIILjava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/graphics/Region;)V

    move-object/from16 v2, v39

    move/from16 v4, v40

    invoke-interface {v2, v4, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 305
    iget v0, v8, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    if-ne v0, v7, :cond_13

    iget-boolean v0, v3, Lcom/cq/popo/MultiService$WindowIdentity;->manual:Z

    if-eqz v0, :cond_13

    .line 306
    iget-object v0, v3, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    move-object/from16 v11, v37

    move-object/from16 v6, v38

    invoke-static {v9, v0, v6, v11}, Lcom/cq/popo/DisplayClientBounds;->applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Ljava/util/List;)Landroid/graphics/Rect;

    move-result-object v0

    .line 307
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v9

    const/4 v12, 0x2

    if-lt v9, v12, :cond_12

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v9

    if-ge v9, v7, :cond_10

    move-object/from16 v27, v5

    move-object/from16 v5, v26

    move-object/from16 v3, v36

    goto :goto_a

    .line 308
    :cond_10
    new-instance v7, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget-object v9, v3, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    iget v12, v8, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v13, v0, Landroid/graphics/Rect;->left:I

    iget v14, v0, Landroid/graphics/Rect;->top:I

    iget v15, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v8, v8, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    move-object/from16 v27, v5

    iget-object v5, v1, Lcom/cq/popo/MultiService;->approvedPackages:Ljava/util/Set;

    iget-object v3, v3, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    invoke-interface {v5, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v25

    move-object/from16 v17, v7

    move-object/from16 v18, v9

    move/from16 v19, v12

    move/from16 v20, v13

    move/from16 v21, v14

    move/from16 v22, v15

    move/from16 v23, v0

    move/from16 v24, v8

    invoke-direct/range {v17 .. v25}, Lcom/cq/popo/GameWindowPolicy$Candidate;-><init>(Ljava/lang/String;IIIIIIZ)V

    .line 309
    move-object/from16 v3, v36

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Lcom/cq/popo/GameWindowPolicy$Candidate;->valid()Z

    move-result v0

    if-eqz v0, :cond_11

    move-object/from16 v5, v26

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_11
    move-object/from16 v5, v26

    goto :goto_a

    .line 307
    :cond_12
    move-object/from16 v27, v5

    move-object/from16 v5, v26

    move-object/from16 v3, v36

    goto :goto_a

    .line 305
    :cond_13
    move-object/from16 v27, v5

    move-object/from16 v5, v26

    move-object/from16 v3, v36

    move-object/from16 v11, v37

    move-object/from16 v6, v38

    .line 285
    :goto_a
    add-int/lit8 v4, v4, 0x1

    move-object v7, v6

    move-object/from16 v17, v10

    move-object v0, v11

    move-object v6, v3

    move-object v3, v5

    move-object/from16 v5, v27

    goto/16 :goto_7

    .line 312
    :cond_14
    move-object v5, v3

    move-object v3, v6

    move-object/from16 v10, v17

    invoke-static {v5}, Lcom/cq/popo/GameWindowPolicy;->candidates(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 313
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/GameWindowPolicy$Candidate;

    move-object/from16 v6, v16

    invoke-direct {v1, v4, v2, v6}, Lcom/cq/popo/MultiService;->unobscured(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_15

    iget v4, v4, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_15
    move-object/from16 v16, v6

    goto :goto_b

    .line 314
    :cond_16
    move-object/from16 v6, v16

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v9, v4, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v1, v4, v2, v6}, Lcom/cq/popo/MultiService;->occlusion(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Lcom/cq/popo/PaneOcclusion;

    move-result-object v4

    invoke-interface {v8, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 315
    :cond_17
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiService$WindowRefresh;

    iget-object v9, v4, Lcom/cq/popo/MultiService$WindowRefresh;->candidate:Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v9, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v4, v4, Lcom/cq/popo/MultiService$WindowRefresh;->candidate:Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-direct {v1, v4, v2, v6}, Lcom/cq/popo/MultiService;->occlusion(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Lcom/cq/popo/PaneOcclusion;

    move-result-object v4

    invoke-interface {v8, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 316
    :cond_18
    invoke-direct {v1, v2, v5, v7, v6}, Lcom/cq/popo/MultiService;->traceWindows(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Ljava/util/List;)V

    .line 317
    new-instance v0, Lcom/cq/popo/MultiService$WindowScan;

    move-object v4, v0

    move-object v6, v3

    move-object v9, v10

    invoke-direct/range {v4 .. v9}, Lcom/cq/popo/MultiService$WindowScan;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method

.method private screenUnlocked()Z
    .locals 2

    .line 180
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/cq/popo/MultiService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 181
    const-string v1, "keyguard"

    invoke-virtual {p0, v1}, Lcom/cq/popo/MultiService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 182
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

.method private setCollapsed(Z)V
    .locals 7

    .line 672
    iput-boolean p1, p0, Lcom/cq/popo/MultiService;->collapsed:Z

    iget-object v0, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 673
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0xdc

    invoke-direct {p0, v3}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 674
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panelHandle:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_2

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    if-eqz p1, :cond_3

    const/4 v5, 0x0

    goto :goto_2

    :cond_3
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_2
    const/4 v6, -0x2

    invoke-direct {v3, v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 675
    iget-object v0, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    array-length v3, v0

    move v4, v2

    :goto_3
    if-ge v4, v3, :cond_5

    aget-object v5, v0, v4

    if-eqz p1, :cond_4

    move v6, v2

    goto :goto_4

    :cond_4
    move v6, v1

    :goto_4
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setVisibility(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 676
    :cond_5
    iget-object v0, p0, Lcom/cq/popo/MultiService;->collapseButton:Landroid/widget/Button;

    if-eqz p1, :cond_6

    const-string p1, "\uff0b"

    goto :goto_5

    :cond_6
    const-string p1, "\u2212"

    :goto_5
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 677
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->clampPanel()V

    .line 678
    iget-object p1, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 679
    :cond_7
    iget-object p1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_8
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    .line 680
    return-void

    .line 672
    :cond_9
    :goto_6
    return-void
.end method

.method private showPanel()V
    .locals 15

    .line 639
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 640
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->collapsed:Z

    .line 641
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v3

    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    const v3, -0xfe2dfd0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 642
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 643
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/cq/popo/MultiService;->panelHandle:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/cq/popo/MultiService;->panelHandle:Landroid/widget/TextView;

    const-string v5, "\u2637"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x2

    invoke-direct {p0, v7}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v10

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v11

    invoke-virtual {v4, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v8, "\ud06c\ud018 \uba40\ud2f0 \ud328\ub110 \uc774\ub3d9 \uc190\uc7a1\uc774"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v3

    const/4 v9, -0x2

    invoke-direct {v8, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    new-array v3, v7, [Landroid/widget/Button;

    iput-object v3, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    .line 645
    const/4 v3, 0x0

    move v8, v3

    :goto_0
    if-ge v8, v7, :cond_1

    .line 646
    add-int/lit8 v9, v8, 0x1

    iget-object v10, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u25a0"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda2;

    invoke-direct {v12, p0, v9}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda2;-><init>(Lcom/cq/popo/MultiService;I)V

    invoke-direct {p0, v11, v12}, Lcom/cq/popo/MultiService;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v11

    aput-object v11, v10, v8

    iget-object v10, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    aget-object v8, v10, v8

    invoke-direct {p0, v1, v8, v3}, Lcom/cq/popo/MultiService;->addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V

    .line 645
    move v8, v9

    goto :goto_0

    .line 648
    :cond_1
    new-instance v8, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda3;-><init>(Lcom/cq/popo/MultiService;)V

    const-string v9, "\uff0b"

    invoke-direct {p0, v9, v8}, Lcom/cq/popo/MultiService;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v8

    iput-object v8, p0, Lcom/cq/popo/MultiService;->collapseButton:Landroid/widget/Button;

    iget-object v8, p0, Lcom/cq/popo/MultiService;->collapseButton:Landroid/widget/Button;

    const-string v9, "\ud328\ub110 \ud3bc\uce58\uae30 \ub610\ub294 \uc811\uae30"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->collapseButton:Landroid/widget/Button;

    const/16 v9, 0x30

    invoke-direct {p0, v1, v8, v9}, Lcom/cq/popo/MultiService;->addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V

    .line 649
    new-instance v8, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda4;

    invoke-direct {v8, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda4;-><init>(Lcom/cq/popo/MultiService;)V

    const-string v9, "\u00d7"

    invoke-direct {p0, v9, v8}, Lcom/cq/popo/MultiService;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v8

    const-string v9, "\ub450 \uac8c\uc784 \uc815\uc9c0 \ud6c4 \ud328\ub110 \ub2eb\uae30"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v9, 0x18

    invoke-direct {p0, v1, v8, v9}, Lcom/cq/popo/MultiService;->addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 650
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 651
    new-array v0, v7, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    new-array v0, v7, [Landroid/widget/Button;

    iput-object v0, p0, Lcom/cq/popo/MultiService;->runButtons:[Landroid/widget/Button;

    new-array v0, v7, [Landroid/widget/Button;

    iput-object v0, p0, Lcom/cq/popo/MultiService;->duelButtons:[Landroid/widget/Button;

    .line 652
    move v0, v3

    :goto_1
    if-ge v0, v7, :cond_2

    .line 653
    add-int/lit8 v1, v0, 0x1

    iget-object v8, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aput-object v9, v8, v0

    iget-object v8, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v8, v8, v0

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v8, v8, v0

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v8, v8, v0

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v8, v8, v0

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v8, v8, v0

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v10

    invoke-virtual {v8, v3, v9, v3, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v8, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v9, v9, v0

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 654
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v9, p0, Lcom/cq/popo/MultiService;->runButtons:[Landroid/widget/Button;

    new-instance v10, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda5;

    invoke-direct {v10, p0, v1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda5;-><init>(Lcom/cq/popo/MultiService;I)V

    const-string v11, "\uc2dc\uc791"

    invoke-direct {p0, v11, v10}, Lcom/cq/popo/MultiService;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    aput-object v10, v9, v0

    .line 655
    iget-object v9, p0, Lcom/cq/popo/MultiService;->duelButtons:[Landroid/widget/Button;

    new-instance v10, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda6;

    invoke-direct {v10, p0, v1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda6;-><init>(Lcom/cq/popo/MultiService;I)V

    const-string v11, "\uacb0\ud22c OFF"

    invoke-direct {p0, v11, v10}, Lcom/cq/popo/MultiService;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    aput-object v10, v9, v0

    .line 656
    iget-object v9, p0, Lcom/cq/popo/MultiService;->runButtons:[Landroid/widget/Button;

    aget-object v9, v9, v0

    invoke-direct {p0, v8, v9, v3}, Lcom/cq/popo/MultiService;->addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V

    iget-object v9, p0, Lcom/cq/popo/MultiService;->duelButtons:[Landroid/widget/Button;

    aget-object v0, v9, v0

    invoke-direct {p0, v8, v0, v3}, Lcom/cq/popo/MultiService;->addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V

    new-instance v0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, v1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda7;-><init>(Lcom/cq/popo/MultiService;I)V

    const-string v9, "\ucc3d \uc5f0\uacb0"

    invoke-direct {p0, v9, v0}, Lcom/cq/popo/MultiService;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v0

    invoke-direct {p0, v8, v0, v3}, Lcom/cq/popo/MultiService;->addPanelButton(Landroid/widget/LinearLayout;Landroid/widget/Button;I)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 652
    move v0, v1

    goto/16 :goto_1

    .line 658
    :cond_2
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0xdc

    invoke-direct {p0, v1}, Lcom/cq/popo/MultiService;->dp(I)I

    move-result v10

    const/16 v13, 0x108

    const/4 v14, -0x3

    const/4 v11, -0x2

    const/16 v12, 0x7f0

    move-object v9, v0

    invoke-direct/range {v9 .. v14}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    .line 660
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 661
    const-string v0, "multi-panel"

    invoke-virtual {p0, v0, v3}, Lcom/cq/popo/MultiService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 662
    iget-object v1, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    const-string v2, "x"

    const/16 v3, 0xa

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    const-string v2, "y"

    const/16 v3, 0x37

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 663
    new-instance v0, Lcom/cq/popo/MultiService$4;

    invoke-direct {v0, p0}, Lcom/cq/popo/MultiService$4;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 669
    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    .line 670
    return-void

    .line 639
    :cond_3
    :goto_2
    return-void
.end method

.method private togglePane(I)V
    .locals 1

    .line 621
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 622
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 623
    :cond_1
    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->stopRun()V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->startRun()V

    .line 624
    :goto_0
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    .line 625
    return-void
.end method

.method static trace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 717
    sget-object v0, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p0, p1}, Lcom/cq/popo/MultiDiagnostics;->record(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static traceState(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 718
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-object v2, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-virtual {v2, v0, v1, p0, p1}, Lcom/cq/popo/MultiDiagnostics;->state(JLjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-virtual {v2, v0, v1, p0, p1}, Lcom/cq/popo/MultiDiagnostics;->record(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private traceWindows(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Ljava/util/List;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiService$WindowRecord;",
            ">;",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    .line 720
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 721
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/16 v7, 0x3b

    const/16 v8, 0x2f

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cq/popo/MultiService$WindowRecord;

    iget v9, v6, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v6, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v6, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v6, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v6, Lcom/cq/popo/MultiService$WindowRecord;->title:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v6, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v6, v6, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 722
    :cond_0
    const-string v5, "panel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " clear="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " cutouts="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 723
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cq/popo/GameWindowPolicy$Candidate;

    const-string v10, " game="

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0x2c

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v12, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v12, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v9, v9, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 724
    :cond_1
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/cq/popo/MultiService;->lastWindowTrace:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-void

    :cond_2
    iput-object v4, v0, Lcom/cq/popo/MultiService;->lastWindowTrace:Ljava/lang/String;

    .line 725
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "snapshot panel="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v8, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " overlay="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v8, v0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " windows="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "windows"

    invoke-static {v5, v4}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 726
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v8, " region="

    const-string v9, " outer="

    const-string v10, " layer="

    const-string v11, " type="

    const-string v12, " pkg="

    const-string v13, "id="

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiService$WindowRecord;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "window"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v15, v5, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget v15, v5, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v5, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v5, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v5, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " title="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v5, Lcom/cq/popo/MultiService$WindowRecord;->title:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v5, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v5, v5, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 727
    :cond_3
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/GameWindowPolicy$Candidate;

    .line 728
    new-instance v14, Lcom/cq/popo/PaneGeometry;

    new-instance v15, Landroid/graphics/Rect;

    iget v7, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    move-object/from16 p2, v4

    iget v4, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    move-object/from16 v16, v8

    iget v8, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    move-object/from16 v17, v9

    iget v9, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v15, v7, v4, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v14, v15}, Lcom/cq/popo/PaneGeometry;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v14}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 729
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "candidate"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " application="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ","

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v14, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v14, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " content="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " visible="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-direct {v0, v5, v1, v3}, Lcom/cq/popo/MultiService;->occlusion(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Lcom/cq/popo/PaneOcclusion;

    move-result-object v9

    invoke-virtual {v9}, Lcom/cq/popo/PaneOcclusion;->hasVisibleContent()Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " mask="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-direct {v0, v5, v1, v3}, Lcom/cq/popo/MultiService;->occlusion(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Lcom/cq/popo/PaneOcclusion;

    move-result-object v9

    invoke-virtual {v9}, Lcom/cq/popo/PaneOcclusion;->mask()Landroid/graphics/Region;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 730
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 731
    iget v8, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cq/popo/MultiService$WindowRecord;

    .line 732
    iget v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    const/4 v15, 0x4

    if-ne v14, v15, :cond_6

    iget v14, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-ltz v14, :cond_4

    iget v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v15, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-eq v14, v15, :cond_5

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/MultiService;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v9, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_5

    iget v14, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-gez v14, :cond_6

    iget-object v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-direct {v0, v14}, Lcom/cq/popo/MultiService;->isOurOverlay(Landroid/graphics/Rect;)Z

    move-result v14

    if-eqz v14, :cond_6

    :cond_5
    const/4 v14, 0x1

    goto :goto_5

    :cond_6
    const/4 v14, 0x0

    .line 733
    :goto_5
    iget v15, v9, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v0, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-eq v15, v0, :cond_7

    iget v0, v9, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    iget v15, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->layer:I

    if-le v0, v15, :cond_7

    if-nez v14, :cond_7

    iget-object v0, v9, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    iget-object v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-static {v0, v14, v4}, Lcom/cq/popo/WindowRegionPolicy;->intersects(Landroid/graphics/Region;Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v14, v9, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v14, v17

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v15, v9, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v15, v16

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v9, v9, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v9, 0x3b

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_7
    move-object/from16 v15, v16

    move-object/from16 v14, v17

    const/16 v9, 0x3b

    .line 734
    :goto_6
    move-object/from16 v0, p0

    move-object/from16 v17, v14

    move-object/from16 v16, v15

    goto/16 :goto_4

    .line 731
    :cond_8
    move-object/from16 v15, v16

    move-object/from16 v14, v17

    const/16 v9, 0x3b

    .line 735
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "eligibility"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "game="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v5, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " blockers="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/cq/popo/MultiService;->traceState(Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    move-object/from16 v0, p0

    move-object/from16 v4, p2

    move v7, v9

    move-object v9, v14

    move-object v8, v15

    goto/16 :goto_3

    .line 737
    :cond_9
    return-void
.end method

.method private unobscured(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;Ljava/util/List;)Z
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiService$WindowRecord;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)Z"
        }
    .end annotation

    .line 435
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lcom/cq/popo/PaneGeometry;

    new-instance v3, Landroid/graphics/Rect;

    iget v4, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v5, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v6, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget v7, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v2, v3}, Lcom/cq/popo/PaneGeometry;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v2}, Lcom/cq/popo/PaneGeometry;->contentBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 436
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Rect;

    invoke-static {v2, v4}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_0

    return v5

    .line 437
    :cond_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 438
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiService$WindowRecord;

    .line 439
    iget-object v7, v4, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    iget-object v8, v4, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-static {v7, v8, v2}, Lcom/cq/popo/WindowRegionPolicy;->intersects(Landroid/graphics/Region;Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_0

    .line 440
    :cond_2
    iget v7, v4, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    const/4 v8, 0x4

    if-ne v7, v8, :cond_5

    iget v7, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-ltz v7, :cond_3

    iget v7, v4, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v8, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-eq v7, v8, :cond_4

    .line 441
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/cq/popo/MultiService;->getPackageName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v4, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    iget v7, v0, Lcom/cq/popo/MultiService;->panelWindowId:I

    if-gez v7, :cond_5

    iget-object v7, v4, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    invoke-direct {v0, v7}, Lcom/cq/popo/MultiService;->isOurOverlay(Landroid/graphics/Rect;)Z

    move-result v7

    if-eqz v7, :cond_5

    :cond_4
    const/4 v7, 0x1

    move v15, v7

    goto :goto_1

    :cond_5
    move v15, v5

    .line 442
    :goto_1
    new-instance v7, Lcom/cq/popo/GameWindowPolicy$Cover;

    iget v9, v4, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iget v10, v4, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    iget-object v8, v4, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    iget v11, v8, Landroid/graphics/Rect;->left:I

    iget-object v8, v4, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    iget v12, v8, Landroid/graphics/Rect;->top:I

    iget-object v8, v4, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    iget v13, v8, Landroid/graphics/Rect;->right:I

    iget-object v4, v4, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    iget v14, v4, Landroid/graphics/Rect;->bottom:I

    move-object v8, v7

    invoke-direct/range {v8 .. v15}, Lcom/cq/popo/GameWindowPolicy$Cover;-><init>(IIIIIIZ)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 443
    goto :goto_0

    .line 444
    :cond_6
    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget v4, v2, Landroid/graphics/Rect;->top:I

    iget v5, v2, Landroid/graphics/Rect;->right:I

    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, p1

    move v1, v3

    move v2, v4

    move v3, v5

    move v4, v7

    move-object v5, v6

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/GameWindowPolicy;->unobscured(Lcom/cq/popo/GameWindowPolicy$Candidate;IIIILjava/util/List;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public bind(II)V
    .locals 11

    .line 481
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-nez v0, :cond_0

    return-void

    .line 482
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " requested="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bind"

    invoke-static {v1, v0}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->bindingCandidates()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v2, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-ne v2, p2, :cond_1

    .line 484
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    const/4 v2, 0x2

    goto :goto_0

    :cond_2
    move v2, v0

    :goto_0
    invoke-virtual {p0, v2}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object v2

    .line 485
    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v2

    if-ne v2, p2, :cond_3

    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    const-string p2, "\ub2e4\ub978 \uc2ac\ub86f\uc5d0 \uc5f0\uacb0\ub41c \ucc3d\uc785\ub2c8\ub2e4"

    invoke-virtual {p1, p2}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void

    .line 486
    :cond_3
    iget-object p2, p0, Lcom/cq/popo/MultiService;->approvedPackages:Ljava/util/Set;

    iget-object v2, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {p2}, Lcom/cq/popo/WindowMetadataCache;->invalidate()V

    .line 487
    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    new-instance p2, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget-object v3, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    iget v4, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    iget v5, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v6, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v7, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget v8, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    iget v9, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->layer:I

    const/4 v10, 0x1

    move-object v2, p2

    invoke-direct/range {v2 .. v10}, Lcom/cq/popo/GameWindowPolicy$Candidate;-><init>(Ljava/lang/String;IIIIIIZ)V

    invoke-virtual {p1, p2}, Lcom/cq/popo/PopoService;->bind(Lcom/cq/popo/GameWindowPolicy$Candidate;)V

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    return-void

    .line 489
    :cond_4
    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    const-string p2, "\uac8c\uc784 \ucc3d\uc774 \uc0ac\ub77c\uc84c\uc2b5\ub2c8\ub2e4 \u00b7 \ub2e4\uc2dc \uc120\ud0dd\ud558\uc138\uc694"

    invoke-virtual {p1, p2}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    .line 490
    return-void
.end method

.method public bindingCandidates()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;"
        }
    .end annotation

    .line 479
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/WindowMetadataCache;->fresh(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiService$WindowScan;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/cq/popo/MultiService$WindowScan;->manual:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method broker()Lcom/cq/popo/MultiGestureBroker;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    return-object v0
.end method

.method public closePanel()V
    .locals 6

    .line 631
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->stopAll()V

    .line 632
    iget-object v0, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    iput-object v1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->bindingDialogOpen:Z

    .line 633
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x15e

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/cq/popo/MultiService;->inputBlockedUntil:J

    .line 634
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 635
    :cond_1
    :goto_0
    iput-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->expandedContent:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->panelHandle:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->collapseButton:Landroid/widget/Button;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    .line 636
    iput-object v1, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->runButtons:[Landroid/widget/Button;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->duelButtons:[Landroid/widget/Button;

    iput-object v1, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    const/4 v0, -0x1

    iput v0, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    .line 637
    return-void
.end method

.method public dispatchPhysicalCleanupGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z
    .locals 0

    .line 177
    invoke-super {p0, p1, p2, p3}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "cleanup accepted="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "gesture"

    invoke-static {p3, p2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    return p1
.end method

.method public dispatchPhysicalGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z
    .locals 1

    .line 172
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/cq/popo/MultiService;->screenUnlocked()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 173
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "dispatch accepted="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " strokes="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription;->getStrokeCount()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "gesture"

    invoke-static {p3, p1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    return p2

    .line 172
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method frameMaskCurrent(Lcom/cq/popo/PopoService;Lcom/cq/popo/PaneOcclusion;)Z
    .locals 1

    .line 418
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->liveOcclusion(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PaneOcclusion;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cq/popo/PaneOcclusion;->hasVisibleContent()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lcom/cq/popo/PaneOcclusion;->sameMask(Lcom/cq/popo/PaneOcclusion;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public gameCandidates()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;"
        }
    .end annotation

    .line 478
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/WindowMetadataCache;->fresh(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiService$WindowScan;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/cq/popo/MultiService$WindowScan;->games:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method synthetic lambda$analyzeFrame$13$com-cq-popo-MultiService(Lcom/cq/popo/PopoService$FrameRequest;Lcom/cq/popo/core/Observation;)V
    .locals 1

    .line 562
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/PopoService;->frameReady(Lcom/cq/popo/PopoService$FrameRequest;Lcom/cq/popo/core/Observation;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$analyzeFrame$14$com-cq-popo-MultiService(Lcom/cq/popo/PopoService$FrameRequest;)V
    .locals 2

    .line 566
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    const-string v0, "\ud654\uba74 \ud310\ub3c5 \uc7ac\ud655\uc778 \uc911"

    const/16 v1, 0x1c2

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$captureIfDue$9$com-cq-popo-MultiService(JLjava/util/List;)V
    .locals 1

    .line 505
    const-string v0, "\ud654\uba74 \ucea1\ucc98 \uc751\ub2f5 \ub300\uae30 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/cq/popo/MultiService;->finishCaptureFailure(JLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$discoverIdentity$5$com-cq-popo-MultiService()V
    .locals 1

    .line 345
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$com-cq-popo-MultiService()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$onServiceConnected$1$com-cq-popo-MultiService([Lcom/cq/popo/PopoService;Ljava/util/Map;[Lcom/cq/popo/ShopViewportAdapter;)V
    .locals 3

    .line 129
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eq v0, p1, :cond_0

    goto :goto_1

    .line 130
    :cond_0
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    aget-object v1, p1, v0

    aget-object v2, p3, v0

    invoke-virtual {v1, p2, v2}, Lcom/cq/popo/PopoService;->templates(Ljava/util/Map;Lcom/cq/popo/ShopViewportAdapter;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->wakeCapture()V

    .line 131
    return-void

    .line 129
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$onServiceConnected$2$com-cq-popo-MultiService([Lcom/cq/popo/PopoService;)V
    .locals 4

    .line 133
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eq v0, p1, :cond_0

    goto :goto_1

    .line 134
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    const-string v3, "\uc778\uc2dd \uc790\ub8cc \uc624\ub958 \u00b7 \ub2e4\uc2dc \uc5f0\uacb0\ud558\uc138\uc694"

    invoke-virtual {v2, v3}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 135
    :cond_1
    return-void

    .line 133
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$onServiceConnected$3$com-cq-popo-MultiService([Lcom/cq/popo/PopoService;)V
    .locals 7

    .line 125
    :try_start_0
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->loadTemplates()Ljava/util/Map;

    move-result-object v0

    .line 126
    const/4 v1, 0x2

    new-array v2, v1, [Lcom/cq/popo/ShopViewportAdapter;

    new-instance v3, Lcom/cq/popo/ShopViewportAdapter;

    invoke-direct {v3, v0}, Lcom/cq/popo/ShopViewportAdapter;-><init>(Ljava/util/Map;)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Lcom/cq/popo/ShopViewportAdapter;

    invoke-direct {v3, v0}, Lcom/cq/popo/ShopViewportAdapter;-><init>(Ljava/util/Map;)V

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 127
    nop

    :goto_0
    if-ge v4, v1, :cond_2

    aget-object v3, v2, v4

    iget-boolean v5, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eq v5, p1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v5, 0x300

    const/16 v6, 0x163

    invoke-virtual {v3, v5, v6}, Lcom/cq/popo/ShopViewportAdapter;->warmup(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void

    .line 128
    :cond_2
    iget-object v1, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v3, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, p1, v0, v2}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;-><init>(Lcom/cq/popo/MultiService;[Lcom/cq/popo/PopoService;Ljava/util/Map;[Lcom/cq/popo/ShopViewportAdapter;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    goto :goto_2

    .line 132
    :catch_0
    move-exception v0

    const-string v1, "CQ_Multi"

    const-string v2, "templates unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda10;-><init>(Lcom/cq/popo/MultiService;[Lcom/cq/popo/PopoService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    :goto_2
    return-void
.end method

.method synthetic lambda$processScreenshot$10$com-cq-popo-MultiService(JLcom/cq/popo/PopoService$FrameRequest;)V
    .locals 2

    .line 542
    iget-wide v0, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_0

    invoke-virtual {p3}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p3, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    const-string p2, "\uac8c\uc784 \ud654\uba74 \ucea1\ucc98 \uc7ac\ud655\uc778 \uc911"

    const/16 p3, 0x1c2

    invoke-virtual {p1, p2, p3}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$processScreenshot$11$com-cq-popo-MultiService(J)V
    .locals 0

    .line 547
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/MultiService;->finishCapture(J)V

    return-void
.end method

.method synthetic lambda$processScreenshot$12$com-cq-popo-MultiService(JLjava/util/List;)V
    .locals 1

    .line 548
    const-string v0, "\ud654\uba74 \ucea1\ucc98 \uc7ac\uc2dc\ub3c4 \uc911"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/cq/popo/MultiService;->finishCaptureFailure(JLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$requestIdentityDiscovery$4$com-cq-popo-MultiService(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Job;)V
    .locals 0

    .line 325
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/MultiService;->discoverIdentity(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Job;)V

    return-void
.end method

.method synthetic lambda$requestMetadataRefresh$6$com-cq-popo-MultiService(Z)V
    .locals 0

    .line 348
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    return-void
.end method

.method synthetic lambda$requestMetadataRefresh$7$com-cq-popo-MultiService(JLcom/cq/popo/MultiService$WindowScan;JJ)V
    .locals 6

    .line 356
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_5

    iget-wide v0, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 357
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/MultiService;->metadataBusy:Z

    .line 358
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    move-object v1, p3

    move-wide v2, p4

    move-wide v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/cq/popo/WindowMetadataCache;->publish(Ljava/lang/Object;JJ)Z

    move-result p2

    .line 359
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p4

    .line 360
    if-eqz p2, :cond_1

    const-wide/16 p4, 0x3e8

    cmp-long p4, v0, p4

    if-lez p4, :cond_2

    :cond_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "published="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " age="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " requestEpoch="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " currentEpoch="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p5, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {p5}, Lcom/cq/popo/WindowMetadataCache;->epoch()J

    move-result-wide p5

    invoke-virtual {p4, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string p5, "metadata"

    invoke-static {p5, p4}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    :cond_2
    if-eqz p2, :cond_3

    invoke-direct {p0, p3}, Lcom/cq/popo/MultiService;->applyWindows(Lcom/cq/popo/MultiService$WindowScan;)V

    .line 362
    :cond_3
    iget-boolean p2, p0, Lcom/cq/popo/MultiService;->metadataAgain:Z

    iput-boolean p1, p0, Lcom/cq/popo/MultiService;->metadataAgain:Z

    if-eqz p2, :cond_4

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    .line 363
    :cond_4
    return-void

    .line 356
    :cond_5
    :goto_0
    return-void
.end method

.method synthetic lambda$requestMetadataRefresh$8$com-cq-popo-MultiService(JJJ)V
    .locals 11

    .line 354
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->scanWindows()Lcom/cq/popo/MultiService$WindowScan;

    move-result-object v4

    .line 355
    move-object v1, p0

    iget-object v9, v1, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v10, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;

    move-object v0, v10

    move-wide v2, p1

    move-wide v5, p3

    move-wide/from16 v7, p5

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/MultiService;JLcom/cq/popo/MultiService$WindowScan;JJ)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 364
    return-void
.end method

.method synthetic lambda$showBinding$22$com-cq-popo-MultiService(ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 696
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget p2, p2, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/MultiService;->bind(II)V

    return-void
.end method

.method synthetic lambda$showBinding$23$com-cq-popo-MultiService(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 2

    .line 698
    iget-object p2, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/MultiService;->bindingDialogOpen:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x15e

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/cq/popo/MultiService;->inputBlockedUntil:J

    :cond_0
    return-void
.end method

.method synthetic lambda$showPanel$17$com-cq-popo-MultiService(I)V
    .locals 0

    .line 646
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->togglePane(I)V

    return-void
.end method

.method synthetic lambda$showPanel$18$com-cq-popo-MultiService()V
    .locals 1

    .line 648
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->collapsed:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->setCollapsed(Z)V

    return-void
.end method

.method synthetic lambda$showPanel$19$com-cq-popo-MultiService(I)V
    .locals 0

    .line 654
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->togglePane(I)V

    return-void
.end method

.method synthetic lambda$showPanel$20$com-cq-popo-MultiService(I)V
    .locals 3

    .line 655
    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-static {p1}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "state"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "duel_during_timer"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    return-void
.end method

.method synthetic lambda$showPanel$21$com-cq-popo-MultiService(I)V
    .locals 0

    .line 656
    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->showBinding(I)V

    return-void
.end method

.method mainHandler()Landroid/os/Handler;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    return-object v0
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 7

    .line 140
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-nez v0, :cond_0

    return-void

    .line 141
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/high16 v1, 0x400000

    const/16 v2, 0x20

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    if-ne v0, v2, :cond_9

    .line 142
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " window="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getWindowId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " changes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getWindowChanges()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "event"

    invoke-static {v1, v0}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowMetadataCache;->invalidate()V

    .line 144
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, 0x1

    if-eq v0, v2, :cond_3

    .line 145
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getWindowChanges()I

    move-result v0

    and-int/lit8 v0, v0, 0xb

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v3

    .line 146
    :goto_1
    if-eqz v0, :cond_7

    .line 149
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getWindowId()I

    move-result v0

    .line 150
    iget-object v4, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v4, v0}, Lcom/cq/popo/WindowIdentityCache;->known(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiService$WindowIdentity;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v5

    .line 151
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v6

    if-ne v6, v2, :cond_4

    if-eqz v4, :cond_4

    if-eqz v5, :cond_4

    iget-object v2, v4, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v2, v3

    goto :goto_2

    :cond_4
    move v2, v1

    .line 152
    :goto_2
    if-gez v0, :cond_5

    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowIdentityCache;->invalidate()V

    goto :goto_3

    .line 153
    :cond_5
    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v0, v4, v5}, Lcom/cq/popo/WindowIdentityCache;->refreshWindow(IJ)V

    goto :goto_3

    .line 154
    :cond_6
    iget-object v2, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v2, v0}, Lcom/cq/popo/WindowIdentityCache;->invalidateWindow(I)V

    .line 156
    :cond_7
    :goto_3
    invoke-direct {p0, v3}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    array-length v2, v0

    :goto_4
    if-ge v1, v2, :cond_8

    aget-object v3, v0, v1

    invoke-virtual {v3, p1}, Lcom/cq/popo/PopoService;->onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_8
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->wakeCapture()V

    .line 158
    :cond_9
    return-void
.end method

.method public onDestroy()V
    .locals 5

    .line 161
    const-string v0, "service"

    const-string v1, "destroyed"

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowMetadataCache;->invalidate()V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowIdentityCache;->invalidate()V

    iget-wide v0, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    iget-object v0, p0, Lcom/cq/popo/MultiService;->metadataWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/cq/popo/MultiService;->identityWorkers:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    iput-object v1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->stopAll()V

    .line 162
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/cq/popo/PopoService;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/cq/popo/MultiService;->frameWorkers:Lcom/cq/popo/PaneFrameWorkers;

    invoke-virtual {v0}, Lcom/cq/popo/PaneFrameWorkers;->close()V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 163
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 164
    :cond_2
    :goto_1
    iput-object v1, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    const/4 v0, -0x1

    iput v0, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    sget-object v0, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-ne v0, p0, :cond_3

    sput-object v1, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    :cond_3
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    .line 165
    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .line 159
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->stopAll()V

    return-void
.end method

.method protected onServiceConnected()V
    .locals 6

    .line 112
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 113
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowMetadataCache;->invalidate()V

    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowIdentities:Lcom/cq/popo/WindowIdentityCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowIdentityCache;->invalidate()V

    iget-wide v0, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/MultiService;->metadataWorkId:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->metadataBusy:Z

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->metadataAgain:Z

    const-wide/16 v4, -0x3e8

    iput-wide v4, p0, Lcom/cq/popo/MultiService;->lastMetadataRequest:J

    .line 114
    iget-object v1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    iput-object v4, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->bindingDialogOpen:Z

    .line 115
    :cond_0
    iget-object v1, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    iget-object v5, p0, Lcom/cq/popo/MultiService;->pulse:Ljava/lang/Runnable;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    iget-object v5, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    iput-object v4, p0, Lcom/cq/popo/MultiService;->captureTimeout:Ljava/lang/Runnable;

    iget-wide v4, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/cq/popo/MultiService;->captureSequence:J

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->captureBusy:Z

    .line 116
    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4}, Lcom/cq/popo/PopoService;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    invoke-virtual {v1}, Lcom/cq/popo/MultiGestureBroker;->stopAll()V

    .line 117
    :cond_3
    const-string v1, "service"

    const-string v2, "connected v1.2.1"

    invoke-static {v1, v2}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/cq/popo/MultiService;->gameDiagnosticArchive:Lcom/cq/popo/GameDiagnosticsArchive;

    invoke-virtual {v1}, Lcom/cq/popo/GameDiagnosticsArchive;->reset()V

    const-string v1, ""

    iput-object v1, p0, Lcom/cq/popo/MultiService;->lastWindowTrace:Ljava/lang/String;

    .line 118
    sput-object p0, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->wasAnyRunning:Z

    new-instance v1, Lcom/cq/popo/MultiGestureBroker;

    iget-object v2, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    invoke-direct {v1, p0, v2}, Lcom/cq/popo/MultiGestureBroker;-><init>(Lcom/cq/popo/MultiService;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    .line 119
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v1

    .line 120
    if-eqz v1, :cond_4

    iget v2, v1, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v2, v2, 0x40

    iput v2, v1, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    invoke-virtual {p0, v1}, Lcom/cq/popo/MultiService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 121
    :cond_4
    const/4 v1, 0x2

    new-array v2, v1, [Lcom/cq/popo/PopoService;

    new-instance v3, Lcom/cq/popo/PopoService;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Lcom/cq/popo/PopoService;-><init>(Lcom/cq/popo/MultiService;I)V

    aput-object v3, v2, v0

    new-instance v0, Lcom/cq/popo/PopoService;

    invoke-direct {v0, p0, v1}, Lcom/cq/popo/PopoService;-><init>(Lcom/cq/popo/MultiService;I)V

    aput-object v0, v2, v4

    iput-object v2, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    .line 122
    const/4 v0, -0x1

    iput v0, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/cq/popo/MultiService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    invoke-direct {p0}, Lcom/cq/popo/MultiService;->showPanel()V

    invoke-direct {p0, v4}, Lcom/cq/popo/MultiService;->setCollapsed(Z)V

    invoke-direct {p0}, Lcom/cq/popo/MultiService;->refreshWindows()V

    .line 123
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    .line 124
    iget-object v1, p0, Lcom/cq/popo/MultiService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda8;-><init>(Lcom/cq/popo/MultiService;[Lcom/cq/popo/PopoService;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 137
    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->pulse:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 138
    return-void
.end method

.method public openPanel()V
    .locals 1

    .line 627
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/MultiService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->showPanel()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->setCollapsed(Z)V

    .line 628
    return-void

    .line 627
    :cond_1
    :goto_0
    return-void
.end method

.method public overlayBounds()Landroid/graphics/Rect;
    .locals 8

    .line 205
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 207
    :cond_1
    nop

    .line 208
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->createAccessibilityNodeInfo()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getWindowId()I

    move-result v2

    iput v2, p0, Lcom/cq/popo/MultiService;->panelWindowId:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    :cond_2
    if-eqz v1, :cond_4

    goto :goto_0

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :cond_3
    throw v0

    :catch_0
    move-exception v2

    if-eqz v1, :cond_4

    :goto_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 210
    :cond_4
    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 211
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    aget v4, v1, v3

    add-int/lit8 v4, v4, -0x3

    const/4 v5, 0x1

    aget v6, v1, v5

    add-int/lit8 v6, v6, -0x3

    aget v3, v1, v3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v7

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, 0x3

    aget v1, v1, v5

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x3

    invoke-direct {v2, v4, v6, v3, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0

    .line 206
    :cond_5
    :goto_1
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiService;->overlaySnapshot:Landroid/graphics/Rect;

    const/4 v0, -0x1

    iput v0, p0, Lcom/cq/popo/MultiService;->panelWindowId:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0
.end method

.method public pane(I)Lcom/cq/popo/PopoService;
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/4 v1, 0x2

    if-le p1, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    sub-int/2addr p1, v0

    aget-object p1, v1, p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method pathAvoidsOcclusion(Lcom/cq/popo/PopoService;Landroid/graphics/Path;)Z
    .locals 1

    .line 419
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiService;->liveOcclusion(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PaneOcclusion;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cq/popo/PaneOcclusion;->hasVisibleContent()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lcom/cq/popo/PaneOcclusion;->allows(Landroid/graphics/Path;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method pathAvoidsOverlay(Landroid/graphics/Path;)Z
    .locals 11

    .line 214
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->overlayBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 215
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 217
    const/high16 v3, -0x40800000    # -1.0f

    invoke-virtual {v1, v3, v3}, Landroid/graphics/RectF;->inset(FF)V

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v1, v3}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v3

    if-nez v3, :cond_1

    return v2

    .line 218
    :cond_1
    new-instance v3, Landroid/graphics/PathMeasure;

    const/4 v4, 0x0

    invoke-direct {v3, p1, v4}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    const/4 p1, 0x2

    new-array v5, p1, [F

    .line 220
    :cond_2
    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v6

    .line 221
    const/4 v7, 0x0

    cmpl-float v7, v6, v7

    if-nez v7, :cond_3

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    float-to-int v6, v6

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v0, v6, v7}, Landroid/graphics/Rect;->contains(II)Z

    move-result v6

    if-eqz v6, :cond_5

    return v4

    .line 222
    :cond_3
    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v6, v7

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-static {p1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 223
    move v8, v4

    :goto_0
    if-gt v8, v7, :cond_5

    int-to-float v9, v8

    mul-float/2addr v9, v6

    int-to-float v10, v7

    div-float/2addr v9, v10

    const/4 v10, 0x0

    invoke-virtual {v3, v9, v5, v10}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    move-result v9

    if-eqz v9, :cond_4

    aget v9, v5, v4

    float-to-int v9, v9

    aget v10, v5, v2

    float-to-int v10, v10

    invoke-virtual {v0, v9, v10}, Landroid/graphics/Rect;->contains(II)Z

    move-result v9

    if-eqz v9, :cond_4

    return v4

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 224
    :cond_5
    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->nextContour()Z

    move-result v6

    if-nez v6, :cond_2

    .line 225
    return v2
.end method

.method refreshPanel()V
    .locals 9

    .line 702
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda23;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 703
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-nez v0, :cond_1

    goto/16 :goto_a

    .line 704
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v2

    .line 705
    :goto_1
    if-eqz v0, :cond_4

    iget-boolean v3, p0, Lcom/cq/popo/MultiService;->wasAnyRunning:Z

    if-nez v3, :cond_4

    move v3, v2

    goto :goto_2

    :cond_4
    move v3, v1

    :goto_2
    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->wasAnyRunning:Z

    .line 706
    if-eqz v3, :cond_5

    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->collapsed:Z

    if-nez v0, :cond_5

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiService;->setCollapsed(Z)V

    return-void

    .line 707
    :cond_5
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panelHandle:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/cq/popo/MultiService;->collapsed:Z

    if-eqz v2, :cond_6

    const-string v2, "\u2637"

    goto :goto_3

    :cond_6
    const-string v2, "\u2637 \ud06c\ud018 \uba40\ud2f0 \u00b7 \uc774\ub3d9"

    :goto_3
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 708
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->clampPanel()V

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->overlayBounds()Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->gameCandidates()Ljava/util/List;

    move-result-object v0

    .line 709
    nop

    :goto_4
    const/4 v2, 0x2

    if-ge v1, v2, :cond_c

    .line 710
    iget-object v2, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v4

    invoke-static {v0, v3, v4}, Lcom/cq/popo/GameWindowPolicy;->selected(Ljava/util/List;Ljava/lang/String;I)Lcom/cq/popo/GameWindowPolicy$Candidate;

    move-result-object v3

    .line 711
    iget-object v4, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    aget-object v4, v4, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->running()Z

    move-result v7

    if-eqz v7, :cond_7

    const-string v7, " \u25b6"

    goto :goto_5

    :cond_7
    const-string v7, " \u25a0"

    :goto_5
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 712
    iget-object v4, p0, Lcom/cq/popo/MultiService;->compactRunButtons:[Landroid/widget/Button;

    aget-object v4, v4, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\ubc88 \ucc3d "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->running()Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v7, "\uc2e4\ud589 \uc911 \u00b7 \ub204\ub974\uba74 \uc815\uc9c0"

    goto :goto_6

    :cond_8
    const-string v7, "\uc815\uc9c0 \uc0c1\ud0dc \u00b7 \ub204\ub974\uba74 \uc7ac\uac1c"

    :goto_6
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 713
    iget-object v4, p0, Lcom/cq/popo/MultiService;->labels:[Landroid/widget/TextView;

    aget-object v4, v4, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3, v0}, Lcom/cq/popo/GameWindowPolicy;->position(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u00b7 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->running()Z

    move-result v7

    const-string v8, "\uc815\uc9c0"

    if-eqz v7, :cond_9

    const-string v7, "\uc2e4\ud589"

    goto :goto_7

    :cond_9
    move-object v7, v8

    :goto_7
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->cycles()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\ud68c / \ud2f0\ucf13 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->tickets()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " / \uc5f4\uc1e0 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->keys()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->statusText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    iget-object v3, p0, Lcom/cq/popo/MultiService;->runButtons:[Landroid/widget/Button;

    aget-object v3, v3, v1

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->running()Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_8

    :cond_a
    const-string v8, "\uc2dc\uc791"

    :goto_8
    invoke-virtual {v3, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/cq/popo/MultiService;->duelButtons:[Landroid/widget/Button;

    aget-object v1, v3, v1

    invoke-static {v2}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v2, "\uacb0\ud22c ON"

    goto :goto_9

    :cond_b
    const-string v2, "\uacb0\ud22c OFF"

    :goto_9
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 709
    move v1, v6

    goto/16 :goto_4

    .line 716
    :cond_c
    return-void

    .line 703
    :cond_d
    :goto_a
    return-void
.end method

.method public showBinding(I)V
    .locals 7

    .line 692
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->bindingCandidates()Ljava/util/List;

    move-result-object v0

    .line 693
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    const-string v0, "\ud45c\uc2dc \uc911\uc778 \ud06c\ud018 \ucc3d\uc774 \uc5c6\uc2b5\ub2c8\ub2e4"

    invoke-virtual {p1, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void

    .line 694
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/GameWindowPolicy$Candidate;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v0}, Lcom/cq/popo/GameWindowPolicy;->position(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u00b7 \ucc3d "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v4, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v4, v4, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 695
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 696
    :cond_2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\uc2ac\ub86f "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \uac8c\uc784 \ucc3d \ud655\uc778 \ud6c4 \uc120\ud0dd"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, p1, v0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda24;-><init>(Lcom/cq/popo/MultiService;ILjava/util/List;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\ub2eb\uae30"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 697
    iput-object p1, p0, Lcom/cq/popo/MultiService;->bindingDialog:Landroid/app/AlertDialog;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/MultiService;->bindingDialogOpen:Z

    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/cq/popo/MultiService;->inputBlockedUntil:J

    .line 698
    new-instance v0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0, p1}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda25;-><init>(Lcom/cq/popo/MultiService;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 699
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    :cond_3
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 700
    return-void
.end method

.method slotAllowed(Lcom/cq/popo/PopoService;)Z
    .locals 8

    .line 186
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "service destroyed"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 187
    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/MultiService;->screenUnlocked()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "screen locked or off"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 188
    :cond_1
    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->geometry()Lcom/cq/popo/PaneGeometry;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "geometry missing"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 189
    :cond_2
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->bindingDialogOpen:Z

    if-eqz v0, :cond_3

    const-string v0, "window selection dialog open"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 190
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 191
    iget-wide v4, p0, Lcom/cq/popo/MultiService;->inputBlockedUntil:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_4

    const-string v0, "panel interaction hold"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 192
    :cond_4
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/cq/popo/WindowMetadataCache;->fresh(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiService$WindowScan;

    if-nez v0, :cond_5

    const-string v0, "window metadata missing, revoked or older than 1200ms"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 193
    :cond_5
    iget-object v2, v0, Lcom/cq/popo/MultiService$WindowScan;->byId:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->windowId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/GameWindowPolicy$Candidate;

    .line 194
    if-nez v2, :cond_6

    const-string v0, "selected window missing"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 195
    :cond_6
    iget-object v3, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->selectedPackage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v0, "selected package changed"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 196
    :cond_7
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v5, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v6, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iget v7, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 197
    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->geometry()Lcom/cq/popo/PaneGeometry;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cq/popo/PaneGeometry;->windowBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v0, "window geometry changed"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1

    .line 198
    :cond_8
    iget-object v1, v0, Lcom/cq/popo/MultiService$WindowScan;->visible:Ljava/util/Set;

    iget v3, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    iget-object v0, v0, Lcom/cq/popo/MultiService$WindowScan;->visible:Ljava/util/Set;

    iget v2, v2, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "visible portion allowed"

    goto :goto_0

    :cond_9
    const-string v0, "window content fully covered"

    :goto_0
    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/MultiService;->gateDecision(Lcom/cq/popo/PopoService;ZLjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public stopAll()V
    .locals 4

    .line 167
    iget-object v0, p0, Lcom/cq/popo/MultiService;->windowCache:Lcom/cq/popo/WindowMetadataCache;

    invoke-virtual {v0}, Lcom/cq/popo/WindowMetadataCache;->invalidate()V

    .line 168
    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->panes:[Lcom/cq/popo/PopoService;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/cq/popo/PopoService;->stopRun()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/MultiService;->gestureBroker:Lcom/cq/popo/MultiGestureBroker;

    invoke-virtual {v0}, Lcom/cq/popo/MultiGestureBroker;->stopAll()V

    :cond_1
    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiService;->requestMetadataRefresh(Z)V

    .line 170
    :cond_2
    return-void
.end method

.method wakeCapture()V
    .locals 2

    .line 491
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;-><init>(Lcom/cq/popo/MultiService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method wakeCaptureAt(J)V
    .locals 4

    .line 494
    iget-boolean v0, p0, Lcom/cq/popo/MultiService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 495
    :cond_0
    iget-wide v0, p0, Lcom/cq/popo/MultiService;->lastCapture:J

    const-wide/16 v2, 0x15e

    add-long/2addr v0, v2

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long/2addr p1, v0

    .line 496
    iget-object v0, p0, Lcom/cq/popo/MultiService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;-><init>(Lcom/cq/popo/MultiService;)V

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 497
    return-void
.end method
