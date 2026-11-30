.class public final Lcom/cq/duel/TouchController;
.super Ljava/lang/Object;
.source "TouchController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/TouchController$Guard;,
        Lcom/cq/duel/TouchController$Monitor;,
        Lcom/cq/duel/TouchController$Entropy;
    }
.end annotation


# static fields
.field private static final CANCEL_RETRY_MS:J = 0x14L

.field private static final PRESS_MS:J = 0x23L

.field private static final REPEAT_WATCHDOG_MS:J = 0xa28L

.field private static final WATCHDOG_MS:J = 0x5dcL


# instance fields
.field private final actionGuard:Lcom/cq/duel/TouchController$Guard;

.field private actionSerial:J

.field private ax:I

.field private ay:I

.field private busy:Z

.field private bx:I

.field private by:I

.field private combat:Z

.field private final combatGuard:Lcom/cq/duel/TouchController$Guard;

.field private final entropy:Lcom/cq/duel/TouchController$Entropy;

.field private epoch:I

.field private final handler:Landroid/os/Handler;

.field private height:I

.field private intervalMs:I

.field private final loop:Ljava/lang/Runnable;

.field private final monitor:Lcom/cq/duel/TouchController$Monitor;

.field private nextCombatAt:J

.field private pendingAction:Ljava/lang/Runnable;

.field private pendingActionAt:J

.field private pendingDuringCombat:Z

.field private pendingGuard:Lcom/cq/duel/TouchController$Guard;

.field private requestId:J

.field private final service:Lcom/cq/popo/PopoService;

.field private watchdog:Ljava/lang/Runnable;

.field private width:I


# direct methods
.method public constructor <init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;)V
    .locals 6

    .line 31
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/TouchController;-><init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Monitor;)V

    return-void
.end method

.method public constructor <init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;)V
    .locals 6

    .line 32
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/TouchController;-><init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Monitor;)V

    return-void
.end method

.method public constructor <init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Monitor;)V
    .locals 8

    .line 33
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    new-instance v7, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda1;-><init>(Ljava/util/Random;)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/cq/duel/TouchController;-><init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Monitor;Lcom/cq/duel/TouchController$Entropy;)V

    return-void
.end method

.method public constructor <init>(Lcom/cq/popo/PopoService;Landroid/os/Handler;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Monitor;Lcom/cq/duel/TouchController$Entropy;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Lcom/cq/duel/TouchController$1;

    invoke-direct {v0, p0}, Lcom/cq/duel/TouchController$1;-><init>(Lcom/cq/duel/TouchController;)V

    iput-object v0, p0, Lcom/cq/duel/TouchController;->loop:Ljava/lang/Runnable;

    .line 34
    iput-object p1, p0, Lcom/cq/duel/TouchController;->service:Lcom/cq/popo/PopoService;

    iput-object p2, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/cq/duel/TouchController;->actionGuard:Lcom/cq/duel/TouchController$Guard;

    iput-object p4, p0, Lcom/cq/duel/TouchController;->combatGuard:Lcom/cq/duel/TouchController$Guard;

    iput-object p5, p0, Lcom/cq/duel/TouchController;->monitor:Lcom/cq/duel/TouchController$Monitor;

    iput-object p6, p0, Lcom/cq/duel/TouchController;->entropy:Lcom/cq/duel/TouchController$Entropy;

    return-void
.end method

.method static synthetic access$000(Lcom/cq/duel/TouchController;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/cq/duel/TouchController;->combat:Z

    return p0
.end method

.method static synthetic access$100(Lcom/cq/duel/TouchController;)Lcom/cq/duel/TouchController$Guard;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/cq/duel/TouchController;->combatGuard:Lcom/cq/duel/TouchController$Guard;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->bx:I

    return p0
.end method

.method static synthetic access$1100(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->by:I

    return p0
.end method

.method static synthetic access$1200(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->intervalMs:I

    return p0
.end method

.method static synthetic access$1300(Lcom/cq/duel/TouchController;[Lcom/cq/duel/core/Coordinates$Point;ZLjava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 0

    .line 12
    invoke-direct/range {p0 .. p5}, Lcom/cq/duel/TouchController;->send([Lcom/cq/duel/core/Coordinates$Point;ZLjava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/cq/duel/TouchController;)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    return-wide v0
.end method

.method static synthetic access$1500(Lcom/cq/duel/TouchController;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->clearWatchdog()V

    return-void
.end method

.method static synthetic access$1600(Lcom/cq/duel/TouchController;Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->epoch:I

    return p0
.end method

.method static synthetic access$1800(Lcom/cq/duel/TouchController;)Ljava/lang/Runnable;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/cq/duel/TouchController;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/cq/duel/TouchController;->pendingDuringCombat:Z

    return p0
.end method

.method static synthetic access$200(Lcom/cq/duel/TouchController;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->stopLocked()V

    return-void
.end method

.method static synthetic access$2000(Lcom/cq/duel/TouchController;)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lcom/cq/duel/TouchController;->pendingActionAt:J

    return-wide v0
.end method

.method static synthetic access$2100(Lcom/cq/duel/TouchController;)Landroid/os/Handler;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/cq/duel/TouchController;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/cq/duel/TouchController;->busy:Z

    return p0
.end method

.method static synthetic access$302(Lcom/cq/duel/TouchController;Z)Z
    .locals 0

    .line 12
    iput-boolean p1, p0, Lcom/cq/duel/TouchController;->busy:Z

    return p1
.end method

.method static synthetic access$400(Lcom/cq/duel/TouchController;)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lcom/cq/duel/TouchController;->nextCombatAt:J

    return-wide v0
.end method

.method static synthetic access$402(Lcom/cq/duel/TouchController;J)J
    .locals 0

    .line 12
    iput-wide p1, p0, Lcom/cq/duel/TouchController;->nextCombatAt:J

    return-wide p1
.end method

.method static synthetic access$500(Lcom/cq/duel/TouchController;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->scheduleCombat()V

    return-void
.end method

.method static synthetic access$600(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->width:I

    return p0
.end method

.method static synthetic access$700(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->height:I

    return p0
.end method

.method static synthetic access$800(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->ax:I

    return p0
.end method

.method static synthetic access$900(Lcom/cq/duel/TouchController;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/cq/duel/TouchController;->ay:I

    return p0
.end method

.method private clearPending()V
    .locals 4

    .line 55
    iget-wide v0, p0, Lcom/cq/duel/TouchController;->actionSerial:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/TouchController;->actionSerial:J

    iget-object v0, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    :cond_0
    iput-object v1, p0, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    return-void
.end method

.method private clearWatchdog()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/cq/duel/TouchController;->watchdog:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/duel/TouchController;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/duel/TouchController;->watchdog:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private static finite(F)Z
    .locals 1

    .line 134
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$absolute$3()Z
    .locals 1

    .line 98
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$menu$1()Z
    .locals 1

    .line 75
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$menu$2()Z
    .locals 1

    .line 77
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$queueAction$4(Lcom/cq/duel/TouchController$Guard;Ljava/lang/Runnable;)V
    .locals 0

    .line 123
    invoke-interface {p0}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private queueAction(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Z)V
    .locals 16

    .line 104
    move-object/from16 v11, p0

    move-object/from16 v0, p1

    move/from16 v12, p6

    iget-object v1, v11, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    iget-object v1, v11, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    if-eqz v1, :cond_0

    iget-object v1, v11, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    invoke-interface {v1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/cq/duel/TouchController;->clearPending()V

    .line 105
    :cond_0
    if-eqz v0, :cond_5

    iget v1, v11, Lcom/cq/duel/TouchController;->width:I

    iget v2, v11, Lcom/cq/duel/TouchController;->height:I

    invoke-virtual {v0, v1, v2}, Lcom/cq/duel/core/TapTarget;->inside(II)Z

    move-result v1

    if-eqz v1, :cond_5

    if-nez v12, :cond_1

    iget-boolean v1, v11, Lcom/cq/duel/TouchController;->combat:Z

    if-nez v1, :cond_5

    iget-boolean v1, v11, Lcom/cq/duel/TouchController;->busy:Z

    if-nez v1, :cond_5

    :cond_1
    if-eqz v12, :cond_2

    iget-boolean v1, v11, Lcom/cq/duel/TouchController;->combat:Z

    if-eqz v1, :cond_5

    :cond_2
    iget-object v1, v11, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    if-nez v1, :cond_5

    iget-object v1, v11, Lcom/cq/duel/TouchController;->actionGuard:Lcom/cq/duel/TouchController$Guard;

    invoke-interface {v1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface/range {p4 .. p4}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_1

    .line 106
    :cond_3
    iget v4, v11, Lcom/cq/duel/TouchController;->epoch:I

    .line 107
    iget-wide v1, v11, Lcom/cq/duel/TouchController;->actionSerial:J

    const-wide/16 v5, 0x1

    add-long v2, v1, v5

    iput-wide v2, v11, Lcom/cq/duel/TouchController;->actionSerial:J

    .line 108
    iget-object v1, v11, Lcom/cq/duel/TouchController;->entropy:Lcom/cq/duel/TouchController$Entropy;

    const/16 v5, 0x259

    invoke-interface {v1, v5}, Lcom/cq/duel/TouchController$Entropy;->nextInt(I)I

    move-result v1

    add-int/lit16 v13, v1, 0xc8

    .line 109
    invoke-virtual/range {p1 .. p1}, Lcom/cq/duel/core/TapTarget;->isPoint()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Lcom/cq/duel/core/Coordinates$Point;

    iget v5, v0, Lcom/cq/duel/core/TapTarget;->left:F

    iget v0, v0, Lcom/cq/duel/core/TapTarget;->top:F

    invoke-direct {v1, v5, v0}, Lcom/cq/duel/core/Coordinates$Point;-><init>(FF)V

    move-object v14, v1

    goto :goto_0

    .line 110
    :cond_4
    new-instance v1, Lcom/cq/duel/core/Coordinates$Point;

    iget v5, v0, Lcom/cq/duel/core/TapTarget;->left:F

    iget v6, v0, Lcom/cq/duel/core/TapTarget;->right:F

    invoke-direct {v11, v5, v6}, Lcom/cq/duel/TouchController;->sampleCoordinate(FF)F

    move-result v5

    iget v6, v0, Lcom/cq/duel/core/TapTarget;->top:F

    iget v0, v0, Lcom/cq/duel/core/TapTarget;->bottom:F

    invoke-direct {v11, v6, v0}, Lcom/cq/duel/TouchController;->sampleCoordinate(FF)F

    move-result v0

    invoke-direct {v1, v5, v0}, Lcom/cq/duel/core/Coordinates$Point;-><init>(FF)V

    move-object v14, v1

    .line 111
    :goto_0
    new-instance v15, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    move/from16 v6, p6

    move-object v7, v14

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;-><init>(Lcom/cq/duel/TouchController;JILcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/Coordinates$Point;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    iput-object v15, v11, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    .line 126
    move-object/from16 v0, p4

    iput-object v0, v11, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    iput-boolean v12, v11, Lcom/cq/duel/TouchController;->pendingDuringCombat:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    int-to-long v2, v13

    add-long/2addr v0, v2

    iput-wide v0, v11, Lcom/cq/duel/TouchController;->pendingActionAt:J

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "action queued delay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/cq/duel/core/Coordinates$Point;->x:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/cq/duel/core/Coordinates$Point;->y:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v0}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    .line 128
    iget-object v0, v11, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object v1, v11, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    return-void

    .line 105
    :cond_5
    :goto_1
    return-void
.end method

.method private sampleCoordinate(FF)F
    .locals 3

    .line 131
    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    float-to-double v1, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    .line 132
    if-le v1, v0, :cond_0

    iget-object p1, p0, Lcom/cq/duel/TouchController;->entropy:Lcom/cq/duel/TouchController$Entropy;

    sub-int/2addr v1, v0

    invoke-interface {p1, v1}, Lcom/cq/duel/TouchController$Entropy;->nextInt(I)I

    move-result p1

    add-int/2addr v0, p1

    int-to-float p1, v0

    goto :goto_0

    :cond_0
    add-float v0, p1, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const-wide/high16 v1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    invoke-static {p2, v1, v2}, Ljava/lang/Math;->nextAfter(FD)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :goto_0
    return p1
.end method

.method private scheduleCombat()V
    .locals 6

    .line 58
    iget-object v0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/duel/TouchController;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 59
    iget-boolean v0, p0, Lcom/cq/duel/TouchController;->combat:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/duel/TouchController;->busy:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/duel/TouchController;->loop:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/cq/duel/TouchController;->nextCombatAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 60
    :cond_0
    return-void
.end method

.method private send([Lcom/cq/duel/core/Coordinates$Point;ZLjava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 17

    .line 136
    move-object/from16 v8, p0

    move-object/from16 v0, p1

    if-eqz p2, :cond_0

    iget-object v1, v8, Lcom/cq/duel/TouchController;->combatGuard:Lcom/cq/duel/TouchController$Guard;

    goto :goto_0

    :cond_0
    iget-object v1, v8, Lcom/cq/duel/TouchController;->actionGuard:Lcom/cq/duel/TouchController$Guard;

    :goto_0
    invoke-interface {v1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p2, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/cq/duel/TouchController;->stopLocked()V

    :cond_1
    return-void

    .line 137
    :cond_2
    new-instance v9, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v9}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 138
    const/4 v10, 0x0

    move v1, v10

    :goto_1
    array-length v2, v0

    if-ge v1, v2, :cond_4

    .line 139
    aget-object v2, v0, v1

    new-instance v12, Landroid/graphics/Path;

    invoke-direct {v12}, Landroid/graphics/Path;-><init>()V

    iget v3, v2, Lcom/cq/duel/core/Coordinates$Point;->x:F

    iget v2, v2, Lcom/cq/duel/core/Coordinates$Point;->y:F

    invoke-virtual {v12, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 142
    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-eqz p2, :cond_3

    iget v3, v8, Lcom/cq/duel/TouchController;->intervalMs:I

    div-int/lit8 v3, v3, 0x2

    const/16 v4, 0x3c

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/2addr v3, v1

    int-to-long v3, v3

    goto :goto_2

    :cond_3
    const-wide/16 v3, 0x0

    :goto_2
    move-wide v13, v3

    const-wide/16 v15, 0x23

    move-object v11, v2

    invoke-direct/range {v11 .. v16}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v9, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 138
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 144
    :cond_4
    const/4 v0, 0x1

    iput-boolean v0, v8, Lcom/cq/duel/TouchController;->busy:Z

    iget-wide v0, v8, Lcom/cq/duel/TouchController;->requestId:J

    const-wide/16 v2, 0x1

    add-long v11, v0, v2

    iput-wide v11, v8, Lcom/cq/duel/TouchController;->requestId:J

    iget v0, v8, Lcom/cq/duel/TouchController;->epoch:I

    .line 145
    new-instance v13, Lcom/cq/duel/TouchController$2;

    move-object v1, v13

    move-object/from16 v2, p0

    move-wide v3, v11

    move v5, v0

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/cq/duel/TouchController$2;-><init>(Lcom/cq/duel/TouchController;JILjava/lang/Runnable;)V

    .line 163
    new-instance v14, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;

    move-object v1, v14

    move v3, v0

    move-wide v4, v11

    move-object/from16 v6, p5

    move/from16 v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;-><init>(Lcom/cq/duel/TouchController;IJLcom/cq/duel/TouchController$Guard;Z)V

    .line 167
    new-instance v15, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;

    move-object v1, v15

    move/from16 v6, p2

    move-object/from16 v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;-><init>(Lcom/cq/duel/TouchController;IJZLjava/lang/Runnable;)V

    .line 185
    nop

    .line 186
    :try_start_0
    iget-object v0, v8, Lcom/cq/duel/TouchController;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v9}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v1

    iget-object v3, v8, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    move-object v2, v13

    move-object v4, v15

    move-object v5, v14

    move/from16 v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/cq/popo/PopoService;->submitGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    goto :goto_3

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dispatch-exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    move v0, v10

    .line 188
    :goto_3
    if-nez v0, :cond_5

    iget-wide v0, v8, Lcom/cq/duel/TouchController;->requestId:J

    cmp-long v0, v11, v0

    if-nez v0, :cond_5

    iput-boolean v10, v8, Lcom/cq/duel/TouchController;->busy:Z

    invoke-direct/range {p0 .. p0}, Lcom/cq/duel/TouchController;->clearWatchdog()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rejected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    .line 189
    :cond_5
    return-void
.end method

.method private stopLocked()V
    .locals 4

    .line 53
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/duel/TouchController;->combat:Z

    iput-boolean v0, p0, Lcom/cq/duel/TouchController;->busy:Z

    iget v0, p0, Lcom/cq/duel/TouchController;->epoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cq/duel/TouchController;->epoch:I

    iget-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    iget-object v0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/duel/TouchController;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/cq/duel/TouchController;->clearPending()V

    invoke-direct {p0}, Lcom/cq/duel/TouchController;->clearWatchdog()V

    const-string v0, "combat-stop"

    invoke-direct {p0, v0}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    .line 54
    return-void
.end method

.method private trace(Ljava/lang/String;)V
    .locals 4

    .line 191
    iget-object v0, p0, Lcom/cq/duel/TouchController;->monitor:Lcom/cq/duel/TouchController$Monitor;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/cq/duel/TouchController;->monitor:Lcom/cq/duel/TouchController$Monitor;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/cq/duel/TouchController$Monitor;->event(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public absolute(FF)V
    .locals 1

    .line 98
    new-instance v0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lcom/cq/duel/TouchController;->absolute(FFLcom/cq/duel/TouchController$Guard;)V

    return-void
.end method

.method public absolute(FFLcom/cq/duel/TouchController$Guard;)V
    .locals 1

    .line 100
    invoke-static {p1}, Lcom/cq/duel/TouchController;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Lcom/cq/duel/TouchController;->finite(F)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Lcom/cq/duel/core/TapTarget;->point(FF)Lcom/cq/duel/core/TapTarget;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/cq/duel/TouchController;->absolute(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;)V

    .line 101
    return-void

    .line 100
    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized absolute(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;)V
    .locals 7

    monitor-enter p0

    .line 102
    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p2

    :try_start_0
    invoke-direct/range {v0 .. v6}, Lcom/cq/duel/TouchController;->queueAction(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 102
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized combat(Z)V
    .locals 2

    monitor-enter p0

    .line 42
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/TouchController;->combat:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    monitor-exit p0

    return-void

    .line 43
    :cond_0
    if-nez p1, :cond_1

    :try_start_1
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->stopLocked()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    .line 44
    :cond_1
    :try_start_2
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->clearPending()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/duel/TouchController;->combat:Z

    iget v0, p0, Lcom/cq/duel/TouchController;->epoch:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cq/duel/TouchController;->epoch:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/duel/TouchController;->nextCombatAt:J

    const-string p1, "combat-start"

    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/cq/duel/TouchController;->scheduleCombat()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 45
    monitor-exit p0

    return-void

    .line 41
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized configure(Lcom/cq/duel/Config;II)V
    .locals 3

    monitor-enter p0

    .line 36
    :try_start_0
    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lcom/cq/duel/TouchController;->height:I

    if-eq v0, p3, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->stopLocked()V

    .line 37
    :cond_1
    iget v0, p0, Lcom/cq/duel/TouchController;->ax:I

    iget v1, p1, Lcom/cq/duel/Config;->ax:I

    const/16 v2, 0x50

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/cq/duel/TouchController;->ay:I

    iget v1, p1, Lcom/cq/duel/Config;->ay:I

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/cq/duel/TouchController;->bx:I

    iget v1, p1, Lcom/cq/duel/Config;->bx:I

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/cq/duel/TouchController;->by:I

    iget v1, p1, Lcom/cq/duel/Config;->by:I

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/cq/duel/TouchController;->intervalMs:I

    iget v1, p1, Lcom/cq/duel/Config;->intervalMs:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    if-ne v0, p2, :cond_3

    iget v0, p0, Lcom/cq/duel/TouchController;->height:I

    if-eq v0, p3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    .line 38
    :goto_1
    iget v1, p1, Lcom/cq/duel/Config;->ax:I

    iput v1, p0, Lcom/cq/duel/TouchController;->ax:I

    iget v1, p1, Lcom/cq/duel/Config;->ay:I

    iput v1, p0, Lcom/cq/duel/TouchController;->ay:I

    iget v1, p1, Lcom/cq/duel/Config;->bx:I

    iput v1, p0, Lcom/cq/duel/TouchController;->bx:I

    iget v1, p1, Lcom/cq/duel/Config;->by:I

    iput v1, p0, Lcom/cq/duel/TouchController;->by:I

    iget p1, p1, Lcom/cq/duel/Config;->intervalMs:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/cq/duel/TouchController;->intervalMs:I

    iput p2, p0, Lcom/cq/duel/TouchController;->width:I

    iput p3, p0, Lcom/cq/duel/TouchController;->height:I

    .line 39
    if-eqz v0, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "geometry="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "x"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " A="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/cq/duel/TouchController;->ax:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/cq/duel/TouchController;->ay:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " B="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/cq/duel/TouchController;->bx:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/cq/duel/TouchController;->by:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " interval="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/cq/duel/TouchController;->intervalMs:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    :cond_4
    monitor-exit p0

    return-void

    .line 35
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method synthetic lambda$queueAction$5$com-cq-duel-TouchController(JILcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/Coordinates$Point;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 6

    .line 111
    monitor-enter p0

    .line 112
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/TouchController;->actionSerial:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 113
    :cond_0
    iget p1, p0, Lcom/cq/duel/TouchController;->epoch:I

    const/4 p2, 0x0

    if-ne p3, p1, :cond_8

    iget-object p1, p0, Lcom/cq/duel/TouchController;->actionGuard:Lcom/cq/duel/TouchController$Guard;

    invoke-interface {p1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {p4}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result p1

    if-eqz p1, :cond_8

    if-eqz p5, :cond_1

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->combat:Z

    if-eqz p1, :cond_8

    :cond_1
    if-nez p5, :cond_2

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->combat:Z

    if-nez p1, :cond_8

    :cond_2
    iget p1, p6, Lcom/cq/duel/core/Coordinates$Point;->x:F

    const/4 p3, 0x0

    cmpg-float p1, p1, p3

    if-ltz p1, :cond_8

    iget p1, p6, Lcom/cq/duel/core/Coordinates$Point;->x:F

    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-gez p1, :cond_8

    iget p1, p6, Lcom/cq/duel/core/Coordinates$Point;->y:F

    cmpg-float p1, p1, p3

    if-ltz p1, :cond_8

    iget p1, p6, Lcom/cq/duel/core/Coordinates$Point;->y:F

    iget p3, p0, Lcom/cq/duel/TouchController;->height:I

    int-to-float p3, p3

    cmpl-float p1, p1, p3

    if-ltz p1, :cond_3

    goto :goto_3

    .line 117
    :cond_3
    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->busy:Z

    if-eqz p1, :cond_5

    .line 118
    if-eqz p5, :cond_4

    iget-object p1, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    const-wide/16 p3, 0x14

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 119
    :cond_4
    iput-object p2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    .line 120
    :goto_0
    monitor-exit p0

    return-void

    .line 122
    :cond_5
    iput-object p2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    .line 123
    const/4 p1, 0x1

    new-array v1, p1, [Lcom/cq/duel/core/Coordinates$Point;

    const/4 p1, 0x0

    aput-object p6, v1, p1

    if-nez p8, :cond_6

    :goto_1
    move-object v4, p2

    goto :goto_2

    :cond_6
    new-instance p2, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda8;

    invoke-direct {p2, p9, p8}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda8;-><init>(Lcom/cq/duel/TouchController$Guard;Ljava/lang/Runnable;)V

    goto :goto_1

    :goto_2
    const/4 v2, 0x0

    move-object v0, p0

    move-object v3, p7

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/TouchController;->send([Lcom/cq/duel/core/Coordinates$Point;ZLjava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    .line 124
    if-eqz p5, :cond_7

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->combat:Z

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->busy:Z

    if-nez p1, :cond_7

    invoke-direct {p0}, Lcom/cq/duel/TouchController;->scheduleCombat()V

    .line 125
    :cond_7
    monitor-exit p0

    return-void

    .line 114
    :cond_8
    :goto_3
    iput-object p2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/cq/duel/TouchController;->pendingGuard:Lcom/cq/duel/TouchController$Guard;

    monitor-exit p0

    return-void

    .line 112
    :cond_9
    :goto_4
    monitor-exit p0

    return-void

    .line 125
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$refreshCombat$0$com-cq-duel-TouchController(Ljava/lang/Runnable;)V
    .locals 1

    .line 48
    monitor-enter p0

    .line 49
    :try_start_0
    iget-object v0, p0, Lcom/cq/duel/TouchController;->combatGuard:Lcom/cq/duel/TouchController$Guard;

    invoke-interface {v0}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/cq/duel/TouchController;->combat(Z)V

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 50
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$send$6$com-cq-duel-TouchController(IJLcom/cq/duel/TouchController$Guard;Z)Z
    .locals 2

    .line 163
    monitor-enter p0

    .line 164
    :try_start_0
    iget v0, p0, Lcom/cq/duel/TouchController;->epoch:I

    if-ne p1, v0, :cond_1

    iget-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    cmp-long p1, p2, v0

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->busy:Z

    if-eqz p1, :cond_1

    invoke-interface {p4}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->combat:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/cq/duel/TouchController;->combatGuard:Lcom/cq/duel/TouchController$Guard;

    .line 165
    invoke-interface {p1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/cq/duel/TouchController;->actionGuard:Lcom/cq/duel/TouchController$Guard;

    invoke-interface {p1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    monitor-exit p0

    .line 164
    return p1

    .line 166
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$send$7$com-cq-duel-TouchController(J)V
    .locals 4

    .line 171
    monitor-enter p0

    .line 172
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/cq/duel/TouchController;->busy:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 173
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/duel/TouchController;->busy:Z

    iget-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/duel/TouchController;->watchdog:Ljava/lang/Runnable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callback-timeout "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    .line 174
    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->combat:Z

    if-eqz p1, :cond_2

    .line 175
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/cq/duel/TouchController;->nextCombatAt:J

    .line 176
    iget-object p1, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->pendingDuringCombat:Z

    if-eqz p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/cq/duel/TouchController;->pendingActionAt:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_1

    .line 177
    iget-object p1, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/cq/duel/TouchController;->pendingAction:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    :cond_1
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->scheduleCombat()V

    .line 181
    :cond_2
    monitor-exit p0

    return-void

    .line 172
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    .line 181
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$send$8$com-cq-duel-TouchController(IJZLjava/lang/Runnable;)V
    .locals 4

    .line 167
    monitor-enter p0

    .line 168
    :try_start_0
    iget v0, p0, Lcom/cq/duel/TouchController;->epoch:I

    if-ne p1, v0, :cond_5

    iget-wide v0, p0, Lcom/cq/duel/TouchController;->requestId:J

    cmp-long p1, p2, v0

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/cq/duel/TouchController;->busy:Z

    if-nez p1, :cond_0

    goto :goto_2

    .line 169
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p4, :cond_1

    const-string v0, "pair "

    goto :goto_0

    :cond_1
    const-string v0, "menu "

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " accepted"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController;->trace(Ljava/lang/String;)V

    .line 170
    if-eqz p4, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget p1, p0, Lcom/cq/duel/TouchController;->intervalMs:I

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/TouchController;->nextCombatAt:J

    .line 171
    :cond_2
    new-instance p1, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0, p2, p3}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;-><init>(Lcom/cq/duel/TouchController;J)V

    iput-object p1, p0, Lcom/cq/duel/TouchController;->watchdog:Ljava/lang/Runnable;

    .line 182
    iget-object p1, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/cq/duel/TouchController;->watchdog:Ljava/lang/Runnable;

    if-eqz p4, :cond_3

    const-wide/16 p3, 0xa28

    goto :goto_1

    :cond_3
    const-wide/16 p3, 0x5dc

    :goto_1
    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 183
    if-eqz p5, :cond_4

    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    .line 184
    :cond_4
    monitor-exit p0

    return-void

    .line 168
    :cond_5
    :goto_2
    monitor-exit p0

    return-void

    .line 184
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public menu(FF)V
    .locals 2

    .line 75
    new-instance v0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda5;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/cq/duel/TouchController;->menu(FFLjava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    return-void
.end method

.method public menu(FFLjava/lang/Runnable;)V
    .locals 1

    .line 77
    new-instance v0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/cq/duel/TouchController;->menu(FFLjava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    return-void
.end method

.method public menu(FFLjava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 1

    .line 79
    invoke-static {p1}, Lcom/cq/duel/TouchController;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Lcom/cq/duel/TouchController;->finite(F)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Lcom/cq/duel/core/TapTarget;->point(FF)Lcom/cq/duel/core/TapTarget;

    move-result-object p1

    invoke-virtual {p0, p1, p3, p4}, Lcom/cq/duel/TouchController;->menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    .line 80
    return-void

    .line 79
    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 1

    monitor-enter p0

    .line 82
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/cq/duel/TouchController;->menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    monitor-exit p0

    return-void

    .line 81
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 6

    monitor-enter p0

    .line 86
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p4

    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/cq/duel/TouchController;->menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    monitor-exit p0

    return-void

    .line 85
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized menu(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;)V
    .locals 9

    monitor-enter p0

    .line 90
    if-eqz p1, :cond_1

    :try_start_0
    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/cq/duel/TouchController;->height:I

    if-lez v0, :cond_1

    const/16 v0, 0x492

    const/16 v1, 0x21c

    invoke-virtual {p1, v0, v1}, Lcom/cq/duel/core/TapTarget;->inside(II)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 91
    :cond_0
    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    int-to-float v0, v0

    const v1, 0x44924000    # 1170.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/cq/duel/TouchController;->height:I

    int-to-float v1, v1

    const/high16 v2, 0x44070000    # 540.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Lcom/cq/duel/core/TapTarget;->scale(FF)Lcom/cq/duel/core/TapTarget;

    move-result-object v3

    const/4 v8, 0x0

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v8}, Lcom/cq/duel/TouchController;->queueAction(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    monitor-exit p0

    return-void

    .line 89
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 90
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized menuDuringCombat(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;)V
    .locals 9

    monitor-enter p0

    .line 95
    if-eqz p1, :cond_1

    :try_start_0
    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/cq/duel/TouchController;->height:I

    if-lez v0, :cond_1

    const/16 v0, 0x492

    const/16 v1, 0x21c

    invoke-virtual {p1, v0, v1}, Lcom/cq/duel/core/TapTarget;->inside(II)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    iget v0, p0, Lcom/cq/duel/TouchController;->width:I

    int-to-float v0, v0

    const v1, 0x44924000    # 1170.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/cq/duel/TouchController;->height:I

    int-to-float v1, v1

    const/high16 v2, 0x44070000    # 540.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Lcom/cq/duel/core/TapTarget;->scale(FF)Lcom/cq/duel/core/TapTarget;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v8, 0x1

    move-object v2, p0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/cq/duel/TouchController;->queueAction(Lcom/cq/duel/core/TapTarget;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/TouchController$Guard;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    monitor-exit p0

    return-void

    .line 94
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 95
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public refreshCombat()V
    .locals 1

    .line 47
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/cq/duel/TouchController;->refreshCombat(Ljava/lang/Runnable;)V

    return-void
.end method

.method public refreshCombat(Ljava/lang/Runnable;)V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/cq/duel/TouchController;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;-><init>(Lcom/cq/duel/TouchController;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 50
    return-void
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 51
    :try_start_0
    invoke-direct {p0}, Lcom/cq/duel/TouchController;->stopLocked()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 51
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
