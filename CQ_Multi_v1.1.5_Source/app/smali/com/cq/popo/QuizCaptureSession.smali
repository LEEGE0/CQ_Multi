.class public final Lcom/cq/popo/QuizCaptureSession;
.super Ljava/lang/Object;
.source "QuizCaptureSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/QuizCaptureSession$Token;
    }
.end annotation


# instance fields
.field private appliedGeneration:J

.field private appliedGeometry:[I

.field private appliedSession:I

.field private appliedSource:[I

.field private final generation:Ljava/util/concurrent/atomic/AtomicLong;

.field private final vision:Lkr/cq/common/quiz/QuizVision;


# direct methods
.method public constructor <init>(Lkr/cq/common/quiz/QuizVision;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    .line 21
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedGeneration:J

    .line 26
    if-eqz p1, :cond_0

    .line 27
    iput-object p1, p0, Lcom/cq/popo/QuizCaptureSession;->vision:Lkr/cq/common/quiz/QuizVision;

    .line 28
    return-void

    .line 26
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "vision required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static stale()Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 9

    .line 54
    new-instance v8, Lkr/cq/common/quiz/QuizVision$Observation;

    const/4 v0, 0x0

    new-array v3, v0, [D

    new-array v4, v0, [D

    const-wide/16 v5, 0x0

    const-string v7, "\uc774\uc804 \ucea1\ucc98 \ubb34\ud6a8\ud654"

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;)V

    return-object v8
.end method


# virtual methods
.method public capture(I[I)Lcom/cq/popo/QuizCaptureSession$Token;
    .locals 8

    .line 31
    if-eqz p2, :cond_0

    .line 32
    new-instance v7, Lcom/cq/popo/QuizCaptureSession$Token;

    iget-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/QuizCaptureSession$Token;-><init>(Lcom/cq/popo/QuizCaptureSession;JI[ILcom/cq/popo/QuizCaptureSession$1;)V

    return-object v7

    .line 31
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "source required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public current(Lcom/cq/popo/QuizCaptureSession$Token;I)Z
    .locals 4

    .line 37
    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/cq/popo/QuizCaptureSession$Token;->access$100(Lcom/cq/popo/QuizCaptureSession$Token;)Lcom/cq/popo/QuizCaptureSession;

    move-result-object v0

    if-ne v0, p0, :cond_0

    invoke-static {p1}, Lcom/cq/popo/QuizCaptureSession$Token;->access$200(Lcom/cq/popo/QuizCaptureSession$Token;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/cq/popo/QuizCaptureSession;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget p1, p1, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public declared-synchronized inspect(Lcom/cq/popo/QuizCaptureSession$Token;Lkr/cq/common/quiz/Frame;J[I)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 4

    monitor-enter p0

    .line 41
    if-eqz p1, :cond_6

    :try_start_0
    iget v0, p1, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/QuizCaptureSession;->current(Lcom/cq/popo/QuizCaptureSession$Token;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 42
    :cond_0
    if-eqz p5, :cond_5

    .line 43
    iget-wide v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedGeneration:J

    invoke-static {p1}, Lcom/cq/popo/QuizCaptureSession$Token;->access$200(Lcom/cq/popo/QuizCaptureSession$Token;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedSession:I

    iget v1, p1, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedSource:[I

    .line 44
    invoke-static {p1}, Lcom/cq/popo/QuizCaptureSession$Token;->access$300(Lcom/cq/popo/QuizCaptureSession$Token;)[I

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedGeometry:[I

    invoke-static {v0, p5}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 45
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->vision:Lkr/cq/common/quiz/QuizVision;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizVision;->reset()V

    .line 46
    invoke-static {p1}, Lcom/cq/popo/QuizCaptureSession$Token;->access$200(Lcom/cq/popo/QuizCaptureSession$Token;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedGeneration:J

    iget v0, p1, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    iput v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedSession:I

    .line 47
    invoke-static {p1}, Lcom/cq/popo/QuizCaptureSession$Token;->access$300(Lcom/cq/popo/QuizCaptureSession$Token;)[I

    move-result-object v0

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->appliedSource:[I

    invoke-virtual {p5}, [I->clone()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, [I

    iput-object p5, p0, Lcom/cq/popo/QuizCaptureSession;->appliedGeometry:[I

    .line 49
    :cond_2
    iget p5, p1, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    invoke-virtual {p0, p1, p5}, Lcom/cq/popo/QuizCaptureSession;->current(Lcom/cq/popo/QuizCaptureSession$Token;I)Z

    move-result p5

    if-nez p5, :cond_3

    invoke-static {}, Lcom/cq/popo/QuizCaptureSession;->stale()Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 50
    :cond_3
    :try_start_1
    iget-object p5, p0, Lcom/cq/popo/QuizCaptureSession;->vision:Lkr/cq/common/quiz/QuizVision;

    invoke-virtual {p5, p2, p3, p4}, Lkr/cq/common/quiz/QuizVision;->inspect(Lkr/cq/common/quiz/Frame;J)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p2

    .line 51
    iget p3, p1, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    invoke-virtual {p0, p1, p3}, Lcom/cq/popo/QuizCaptureSession;->current(Lcom/cq/popo/QuizCaptureSession$Token;I)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/cq/popo/QuizCaptureSession;->stale()Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p2

    .line 42
    :cond_5
    :try_start_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "geometry required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 41
    :cond_6
    :goto_1
    invoke-static {}, Lcom/cq/popo/QuizCaptureSession;->stale()Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 40
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public reset()V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    iget-object v0, p0, Lcom/cq/popo/QuizCaptureSession;->vision:Lkr/cq/common/quiz/QuizVision;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizVision;->reset()V

    return-void
.end method
