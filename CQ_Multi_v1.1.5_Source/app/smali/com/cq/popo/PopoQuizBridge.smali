.class public final Lcom/cq/popo/PopoQuizBridge;
.super Ljava/lang/Object;
.source "PopoQuizBridge.java"

# interfaces
.implements Lexample/quiz/QuizIntegration$Host;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/PopoQuizBridge$PendingTap;,
        Lcom/cq/popo/PopoQuizBridge$Entropy;
    }
.end annotation


# static fields
.field static final FRESH_FRAME_POLL_MS:J = 0x28L

.field static final FRESH_FRAME_WAIT_MS:J = 0x384L

.field static final QUIZ_CAPTURE_DELAY_MS:I = 0x64

.field static final TAP_DELAY_MIN_MS:I = 0x3c

.field static final TAP_DELAY_SPAN_MS:I = 0x79


# instance fields
.field private activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

.field private final entropy:Lcom/cq/popo/PopoQuizBridge$Entropy;

.field private epoch:J

.field private gestureInFlight:Z

.field private latest:Lcom/cq/popo/QuizSnapshot;

.field private final quiz:Lexample/quiz/QuizIntegration;

.field private quizOwnsInput:Z

.field private final service:Lcom/cq/popo/PopoService;

.field private token:I


# direct methods
.method public constructor <init>(Lcom/cq/popo/PopoService;)V
    .locals 1

    .line 38
    new-instance v0, Lcom/cq/popo/PopoQuizBridge$1;

    invoke-direct {v0}, Lcom/cq/popo/PopoQuizBridge$1;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/cq/popo/PopoQuizBridge;-><init>(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoQuizBridge$Entropy;)V

    .line 42
    return-void
.end method

.method constructor <init>(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoQuizBridge$Entropy;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    .line 45
    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    .line 46
    iput-object p2, p0, Lcom/cq/popo/PopoQuizBridge;->entropy:Lcom/cq/popo/PopoQuizBridge$Entropy;

    .line 47
    new-instance p2, Lexample/quiz/QuizIntegration;

    new-instance v0, Lcom/cq/popo/PopoQuizBridge$2;

    invoke-direct {v0, p0, p1}, Lcom/cq/popo/PopoQuizBridge$2;-><init>(Lcom/cq/popo/PopoQuizBridge;Lcom/cq/popo/PopoService;)V

    invoke-direct {p2, p0, v0}, Lexample/quiz/QuizIntegration;-><init>(Lexample/quiz/QuizIntegration$Host;Ljava/lang/Runnable;)V

    iput-object p2, p0, Lcom/cq/popo/PopoQuizBridge;->quiz:Lexample/quiz/QuizIntegration;

    .line 50
    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/PopoQuizBridge;)J
    .locals 2

    .line 16
    iget-wide v0, p0, Lcom/cq/popo/PopoQuizBridge;->epoch:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/cq/popo/PopoQuizBridge;)Z
    .locals 0

    .line 16
    iget-boolean p0, p0, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    return p0
.end method

.method static synthetic access$200(Lcom/cq/popo/PopoQuizBridge;)Z
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/cq/popo/PopoQuizBridge;->freshFrame()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/cq/popo/PopoQuizBridge;FF)Z
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/PopoQuizBridge;->safePoint(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoQuizBridge$PendingTap;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    return-object p0
.end method

.method static synthetic access$402(Lcom/cq/popo/PopoQuizBridge;Lcom/cq/popo/PopoQuizBridge$PendingTap;)Lcom/cq/popo/PopoQuizBridge$PendingTap;
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    return-object p1
.end method

.method static synthetic access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    return-object p0
.end method

.method static synthetic access$602(Lcom/cq/popo/PopoQuizBridge;Z)Z
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/cq/popo/PopoQuizBridge;->gestureInFlight:Z

    return p1
.end method

.method static synthetic access$700(Lcom/cq/popo/PopoQuizBridge;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    return p0
.end method

.method private discardQueuedTap()V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    .line 161
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cq/popo/PopoQuizBridge;->gestureInFlight:Z

    .line 162
    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    .line 163
    :cond_0
    return-void
.end method

.method private freshFrame()Z
    .locals 6

    .line 142
    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge;->nowMillis()J

    move-result-wide v0

    .line 143
    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget-wide v2, v2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget-wide v2, v2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_0

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget-wide v2, v2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x258

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private randomButtonPoint(FF)[F
    .locals 8

    .line 149
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    .line 150
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    .line 151
    const/4 v4, 0x5

    if-ne v3, v4, :cond_0

    const/16 v5, 0x15e

    goto :goto_1

    :cond_0
    const/16 v5, 0x170

    .line 152
    :goto_1
    iget-object v6, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    aget v7, v1, v3

    invoke-virtual {v6, v7}, Lcom/cq/popo/QuizSnapshot;->screenX(I)F

    move-result v6

    sub-float v6, p1, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v6, v6, v7

    if-gtz v6, :cond_2

    iget-object v6, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    invoke-virtual {v6, v5}, Lcom/cq/popo/QuizSnapshot;->screenY(I)F

    move-result v6

    sub-float v6, p2, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v7

    if-lez v6, :cond_1

    goto :goto_2

    .line 153
    :cond_1
    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge;->entropy:Lcom/cq/popo/PopoQuizBridge$Entropy;

    invoke-interface {p1, v4}, Lcom/cq/popo/PopoQuizBridge$Entropy;->nextInt(I)I

    move-result p1

    const/4 p2, 0x2

    sub-int/2addr p1, p2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->entropy:Lcom/cq/popo/PopoQuizBridge$Entropy;

    invoke-interface {v0, v4}, Lcom/cq/popo/PopoQuizBridge$Entropy;->nextInt(I)I

    move-result v0

    sub-int/2addr v0, p2

    .line 154
    iget-object v4, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    aget v1, v1, v3

    add-int/2addr v1, p1

    invoke-virtual {v4, v1}, Lcom/cq/popo/QuizSnapshot;->screenX(I)F

    move-result p1

    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    add-int/2addr v5, v0

    invoke-virtual {v1, v5}, Lcom/cq/popo/QuizSnapshot;->screenY(I)F

    move-result v0

    new-array p2, p2, [F

    aput p1, p2, v2

    const/4 p1, 0x1

    aput v0, p2, p1

    return-object p2

    .line 150
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 156
    :cond_3
    const/4 p1, 0x0

    return-object p1

    nop

    :array_0
    .array-data 4
        0xa2
        0x104
        0x165
        0x1c7
        0x24e
        0x180
    .end array-data
.end method

.method private safePoint(FF)Z
    .locals 7

    .line 115
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_4

    .line 116
    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget-object v0, v0, Lcom/cq/popo/QuizSnapshot;->viewport:Landroid/graphics/Rect;

    .line 118
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_3

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-gez v2, :cond_3

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    cmpg-float v2, p2, v2

    if-ltz v2, :cond_3

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1

    goto :goto_0

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$2(Lcom/cq/popo/PopoService;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 120
    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2

    .line 121
    const/4 v3, 0x2

    new-array v4, v3, [I

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 122
    aget v5, v4, v1

    sub-int/2addr v5, v3

    int-to-float v5, v5

    cmpl-float v5, p1, v5

    if-ltz v5, :cond_2

    aget v5, v4, v1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v6

    add-int/2addr v5, v6

    add-int/2addr v5, v3

    int-to-float v5, v5

    cmpg-float p1, p1, v5

    if-gez p1, :cond_2

    aget p1, v4, v2

    sub-int/2addr p1, v3

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_2

    aget p1, v4, v2

    .line 123
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    add-int/2addr p1, v0

    add-int/2addr p1, v3

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_2

    return v1

    .line 125
    :cond_2
    return v2

    .line 118
    :cond_3
    :goto_0
    return v1

    .line 116
    :cond_4
    :goto_1
    return v1
.end method


# virtual methods
.method public gameActive()Z
    .locals 4

    .line 99
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    const-string v2, "power"

    invoke-virtual {v0, v2}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 101
    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    const-string v3, "keyguard"

    invoke-virtual {v2, v3}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/KeyguardManager;

    .line 102
    if-eqz v0, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 103
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget v2, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    invoke-virtual {v0, v2}, Lcom/cq/popo/QuizSnapshot;->current(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget-object v0, v0, Lcom/cq/popo/QuizSnapshot;->viewport:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->quizCurrentBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 102
    :cond_3
    :goto_0
    return v1
.end method

.method public nowMillis()J
    .locals 2

    .line 96
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    .locals 7

    .line 54
    iget-object p2, p2, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    .line 55
    iget v0, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    if-ne v0, p1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    iget-object v0, v0, Lcom/cq/popo/QuizSnapshot;->viewport:Landroid/graphics/Rect;

    invoke-virtual {v0, p3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 56
    :cond_1
    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    .line 58
    :cond_2
    iput p1, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    .line 59
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    invoke-virtual {p2, p1}, Lcom/cq/popo/QuizSnapshot;->current(I)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p2, Lcom/cq/popo/QuizSnapshot;->viewport:Landroid/graphics/Rect;

    invoke-virtual {p1, p3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    :cond_3
    move-object p2, v0

    .line 60
    :cond_4
    iput-object p2, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    .line 61
    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge;->nowMillis()J

    move-result-wide v1

    .line 62
    if-eqz p2, :cond_5

    iget-object p1, p2, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-boolean p1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz p1, :cond_5

    iget-wide v3, p2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-ltz p1, :cond_5

    iget-wide v3, p2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    cmp-long p1, v3, v1

    if-gtz p1, :cond_5

    iget-wide v3, p2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x4b0

    cmp-long p1, v1, v3

    if-gtz p1, :cond_5

    .line 64
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    .line 65
    :cond_5
    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge;->quiz:Lexample/quiz/QuizIntegration;

    if-nez p2, :cond_6

    goto :goto_0

    :cond_6
    iget-object v0, p2, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 66
    :goto_0
    if-nez p2, :cond_7

    const-wide/16 v1, -0x1

    goto :goto_1

    :cond_7
    iget-wide v1, p2, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    .line 65
    :goto_1
    invoke-virtual {p1, v0, v1, v2, p2}, Lexample/quiz/QuizIntegration;->onObservation(Lkr/cq/common/quiz/QuizVision$Observation;JLexample/quiz/QuizIntegration$Coordinates;)Z

    move-result p1

    .line 67
    const/4 p2, 0x0

    if-nez p1, :cond_8

    iput-boolean p2, p0, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    .line 70
    :cond_8
    iget-object p3, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    if-eqz p3, :cond_9

    iget-object p3, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    iget-boolean p3, p3, Lcom/cq/popo/PopoQuizBridge$PendingTap;->dispatched:Z

    if-nez p3, :cond_9

    iget-object p3, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    invoke-virtual {p3}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->eligible()Z

    move-result p3

    if-nez p3, :cond_9

    iget-object p3, p0, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    invoke-virtual {p3, p2}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    .line 71
    :cond_9
    if-eqz p1, :cond_b

    .line 72
    iget-object p2, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {p2}, Lcom/cq/popo/PopoService;->access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object p2

    invoke-virtual {p2}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    .line 73
    iget-object p2, p0, Lcom/cq/popo/PopoQuizBridge;->quiz:Lexample/quiz/QuizIntegration;

    invoke-virtual {p2}, Lexample/quiz/QuizIntegration;->status()Ljava/lang/String;

    move-result-object p2

    .line 74
    iget-object p3, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p2, "\ud034\uc988 \ucc98\ub9ac \uc911"

    :cond_a
    invoke-static {p3, p2}, Lcom/cq/popo/PopoService;->access$10(Lcom/cq/popo/PopoService;Ljava/lang/String;)V

    .line 75
    iget-object p2, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    const/16 p3, 0x64

    invoke-virtual {p2, p3}, Lcom/cq/popo/PopoService;->scheduleQuizCapture(I)V

    .line 77
    :cond_b
    return p1
.end method

.method public ownsInput()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    return v0
.end method

.method public releaseNormalGesture()V
    .locals 1

    .line 111
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->duelPauseForQuiz()V

    .line 112
    :cond_0
    return-void
.end method

.method public reset()V
    .locals 4

    .line 81
    iget-wide v0, p0, Lcom/cq/popo/PopoQuizBridge;->epoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoQuizBridge;->epoch:J

    .line 82
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/cq/popo/PopoQuizBridge;->token:I

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    .line 84
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->quiz:Lexample/quiz/QuizIntegration;

    invoke-virtual {v0}, Lexample/quiz/QuizIntegration;->reset()V

    .line 85
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    .line 86
    invoke-direct {p0}, Lcom/cq/popo/PopoQuizBridge;->discardQueuedTap()V

    .line 87
    return-void
.end method

.method public suspend()V
    .locals 4

    .line 90
    iget-wide v0, p0, Lcom/cq/popo/PopoQuizBridge;->epoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoQuizBridge;->epoch:J

    .line 91
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->latest:Lcom/cq/popo/QuizSnapshot;

    .line 92
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge;->quiz:Lexample/quiz/QuizIntegration;

    invoke-virtual {v0}, Lexample/quiz/QuizIntegration;->suspend()V

    .line 93
    invoke-direct {p0}, Lcom/cq/popo/PopoQuizBridge;->discardQueuedTap()V

    .line 94
    return-void
.end method

.method public tap(FFJLexample/quiz/QuizIntegration$Guard;Lexample/quiz/QuizIntegration$Completion;)V
    .locals 10

    .line 130
    move-object v8, p0

    move-object/from16 v7, p6

    iget-boolean v0, v8, Lcom/cq/popo/PopoQuizBridge;->gestureInFlight:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, v8, Lcom/cq/popo/PopoQuizBridge;->quizOwnsInput:Z

    if-eqz v0, :cond_3

    invoke-interface {p5}, Lexample/quiz/QuizIntegration$Guard;->allowed()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge;->gameActive()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/cq/popo/PopoQuizBridge;->freshFrame()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1, p2}, Lcom/cq/popo/PopoQuizBridge;->safePoint(FF)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 134
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/PopoQuizBridge;->randomButtonPoint(FF)[F

    move-result-object v0

    .line 135
    if-eqz v0, :cond_2

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    invoke-direct {p0, v2, v4}, Lcom/cq/popo/PopoQuizBridge;->safePoint(FF)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 136
    :cond_1
    iput-boolean v3, v8, Lcom/cq/popo/PopoQuizBridge;->gestureInFlight:Z

    .line 137
    new-instance v9, Lcom/cq/popo/PopoQuizBridge$PendingTap;

    aget v2, v0, v1

    aget v3, v0, v3

    move-object v0, v9

    move-object v1, p0

    move-wide v4, p3

    move-object v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/PopoQuizBridge$PendingTap;-><init>(Lcom/cq/popo/PopoQuizBridge;FFJLexample/quiz/QuizIntegration$Guard;Lexample/quiz/QuizIntegration$Completion;)V

    iput-object v9, v8, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    .line 138
    iget-object v0, v8, Lcom/cq/popo/PopoQuizBridge;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, v8, Lcom/cq/popo/PopoQuizBridge;->activeTap:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    iget-object v2, v8, Lcom/cq/popo/PopoQuizBridge;->entropy:Lcom/cq/popo/PopoQuizBridge$Entropy;

    const/16 v3, 0x79

    invoke-interface {v2, v3}, Lcom/cq/popo/PopoQuizBridge$Entropy;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x3c

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 139
    return-void

    .line 135
    :cond_2
    :goto_0
    invoke-interface {v7, v1}, Lexample/quiz/QuizIntegration$Completion;->completed(Z)V

    return-void

    .line 131
    :cond_3
    :goto_1
    invoke-interface {v7, v1}, Lexample/quiz/QuizIntegration$Completion;->completed(Z)V

    .line 132
    return-void
.end method

.method public touchBusy()Z
    .locals 1

    .line 106
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge;->gestureInFlight:Z

    return v0
.end method
