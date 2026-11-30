.class final Lkr/cq/common/quiz/QuizFrameCache;
.super Ljava/lang/Object;
.source "QuizFrameCache.java"


# instance fields
.field private key:J

.field private result:Lkr/cq/common/quiz/QuizVision$Observation;

.field private storedAt:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fingerprint(Lkr/cq/common/quiz/Frame;)J
    .locals 10

    .line 17
    nop

    .line 18
    const-wide v0, -0x340d631b7bdddcdbL    # -7.302176725335867E57

    const/16 v2, 0x71

    :goto_0
    const/16 v3, 0xcc

    const-wide v4, 0x100000001b3L

    const-wide v6, 0xffffffffL

    if-ge v2, v3, :cond_1

    const/16 v3, 0x65

    :goto_1
    const/16 v8, 0x294

    if-ge v3, v8, :cond_0

    .line 19
    iget-object v8, p0, Lkr/cq/common/quiz/Frame;->pixels:[I

    mul-int/lit16 v9, v2, 0x300

    add-int/2addr v9, v3

    aget v8, v8, v9

    int-to-long v8, v8

    and-long/2addr v8, v6

    xor-long/2addr v0, v8

    mul-long/2addr v0, v4

    .line 18
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 21
    :cond_1
    const/16 v2, 0xfa

    :goto_2
    const/16 v3, 0x159

    if-ge v2, v3, :cond_3

    const/16 v3, 0x100

    :goto_3
    const/16 v8, 0x15e

    if-ge v3, v8, :cond_2

    .line 22
    iget-object v8, p0, Lkr/cq/common/quiz/Frame;->pixels:[I

    mul-int/lit16 v9, v2, 0x300

    add-int/2addr v9, v3

    aget v8, v8, v9

    int-to-long v8, v8

    and-long/2addr v8, v6

    xor-long/2addr v0, v8

    mul-long/2addr v0, v4

    .line 21
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 23
    :cond_3
    return-wide v0
.end method


# virtual methods
.method clear()V
    .locals 2

    .line 15
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/cq/common/quiz/QuizFrameCache;->result:Lkr/cq/common/quiz/QuizVision$Observation;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizFrameCache;->key:J

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizFrameCache;->storedAt:J

    return-void
.end method

.method get(Lkr/cq/common/quiz/Frame;J)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 4

    .line 8
    iget-object v0, p0, Lkr/cq/common/quiz/QuizFrameCache;->result:Lkr/cq/common/quiz/QuizVision$Observation;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    iget-boolean v0, p1, Lkr/cq/common/quiz/Frame;->landscape:Z

    if-eqz v0, :cond_2

    iget-wide v2, p0, Lkr/cq/common/quiz/QuizFrameCache;->storedAt:J

    cmp-long v0, p2, v2

    if-ltz v0, :cond_2

    iget-wide v2, p0, Lkr/cq/common/quiz/QuizFrameCache;->storedAt:J

    sub-long/2addr p2, v2

    const-wide/32 v2, 0x3b9aca00

    cmp-long p2, p2, v2

    if-lez p2, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    invoke-static {p1}, Lkr/cq/common/quiz/QuizFrameCache;->fingerprint(Lkr/cq/common/quiz/Frame;)J

    move-result-wide p1

    iget-wide v2, p0, Lkr/cq/common/quiz/QuizFrameCache;->key:J

    cmp-long p1, p1, v2

    if-nez p1, :cond_1

    iget-object v1, p0, Lkr/cq/common/quiz/QuizFrameCache;->result:Lkr/cq/common/quiz/QuizVision$Observation;

    :cond_1
    return-object v1

    .line 8
    :cond_2
    :goto_0
    return-object v1
.end method

.method put(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/QuizVision$Observation;J)V
    .locals 2

    .line 12
    if-eqz p2, :cond_1

    iget-boolean v0, p2, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p2, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 13
    :cond_0
    invoke-static {p1}, Lkr/cq/common/quiz/QuizFrameCache;->fingerprint(Lkr/cq/common/quiz/Frame;)J

    move-result-wide v0

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizFrameCache;->key:J

    iput-wide p3, p0, Lkr/cq/common/quiz/QuizFrameCache;->storedAt:J

    iput-object p2, p0, Lkr/cq/common/quiz/QuizFrameCache;->result:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 14
    return-void

    .line 12
    :cond_1
    :goto_0
    return-void
.end method
