.class final Lexample/quiz/QuizEvidence;
.super Ljava/lang/Object;
.source "QuizEvidence.java"


# instance fields
.field private candidate:I

.field private centers:[D

.field private lastAt:J

.field private lastHash:J

.field private streak:I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    return-void
.end method

.method private static pending(Lkr/cq/common/quiz/QuizVision$Observation;Ljava/lang/String;)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 10

    .line 50
    new-instance v9, Lkr/cq/common/quiz/QuizVision$Observation;

    iget-object v3, p0, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    iget-object v4, p0, Lkr/cq/common/quiz/QuizVision$Observation;->centers:[D

    iget-wide v5, p0, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iget-boolean v8, p0, Lkr/cq/common/quiz/QuizVision$Observation;->questionConflict:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    move-object v0, v9

    move-object v7, p1

    invoke-direct/range {v0 .. v8}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;Z)V

    return-object v9
.end method

.method static sameQuestion(Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z
    .locals 7

    .line 37
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    iget-boolean v1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-nez v1, :cond_4

    iget-boolean v1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->questionConflict:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    iget-wide v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-wide v5, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_2

    .line 39
    iget-wide v3, p0, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iget-wide p0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    xor-long/2addr p0, v3

    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    const/16 p1, 0xa

    if-gt p0, p1, :cond_1

    move v0, v2

    :cond_1
    return v0

    .line 40
    :cond_2
    iget-wide v5, p0, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    cmp-long v1, v5, v3

    if-nez v1, :cond_3

    iget-wide v5, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    cmp-long v1, v5, v3

    if-nez v1, :cond_3

    iget v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    if-lez v1, :cond_3

    iget p1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    iget p0, p0, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    if-ne p1, p0, :cond_3

    move v0, v2

    :cond_3
    return v0

    .line 37
    :cond_4
    :goto_0
    return v0
.end method

.method private static stableCenters([D[D)Z
    .locals 7

    .line 44
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    array-length v1, p0

    const/4 v2, 0x4

    if-ne v1, v2, :cond_4

    array-length v1, p1

    if-eq v1, v2, :cond_0

    goto :goto_2

    .line 45
    :cond_0
    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_3

    aget-wide v3, p1, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_2

    aget-wide v3, p0, v1

    aget-wide v5, p1, v1

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x4014000000000000L    # 5.0

    cmpl-double v3, v3, v5

    if-lez v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    .line 46
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 44
    :cond_4
    :goto_2
    return v0
.end method


# virtual methods
.method filter(Lkr/cq/common/quiz/QuizVision$Observation;J)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 10

    .line 14
    iget-boolean v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v0, :cond_d

    iget-boolean v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 15
    :cond_0
    iget-boolean v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->questionConflict:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lexample/quiz/QuizEvidence;->reset()V

    iget-object p2, p1, Lkr/cq/common/quiz/QuizVision$Observation;->reason:Ljava/lang/String;

    invoke-static {p1, p2}, Lexample/quiz/QuizEvidence;->pending(Lkr/cq/common/quiz/QuizVision$Observation;Ljava/lang/String;)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1

    return-object p1

    .line 16
    :cond_1
    iget v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lexample/quiz/QuizEvidence;->reset()V

    return-object p1

    .line 17
    :cond_2
    iget v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    const/4 v1, 0x4

    rsub-int/lit8 v0, v0, 0x4

    .line 18
    iget-object v2, p1, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    array-length v2, v2

    if-ne v2, v1, :cond_3

    iget-object v2, p1, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    aget-wide v2, v2, v0

    goto :goto_0

    :cond_3
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 19
    :goto_0
    iget-object v4, p1, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    array-length v4, v4

    const/4 v5, 0x0

    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    if-ne v4, v1, :cond_5

    move v4, v5

    :goto_1
    if-ge v4, v1, :cond_5

    if-eq v4, v0, :cond_4

    iget-object v8, p1, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    aget-wide v8, v8, v4

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 20
    :cond_5
    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {v6, v7}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_c

    const-wide v0, 0x3fe28f5c28f5c28fL    # 0.58

    cmpg-double v0, v2, v0

    if-ltz v0, :cond_c

    sub-double v0, v2, v6

    const-wide v6, 0x3fb999999999999aL    # 0.1

    cmpg-double v4, v0, v6

    if-gez v4, :cond_6

    goto/16 :goto_4

    .line 23
    :cond_6
    const-wide v6, 0x3feae147ae147ae1L    # 0.84

    cmpl-double v2, v2, v6

    if-ltz v2, :cond_7

    const-wide v2, 0x3fc47ae147ae147bL    # 0.16

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_7

    invoke-virtual {p0}, Lexample/quiz/QuizEvidence;->reset()V

    return-object p1

    .line 24
    :cond_7
    iget v0, p0, Lexample/quiz/QuizEvidence;->candidate:I

    iget v1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_8

    iget-wide v0, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-ltz v0, :cond_8

    iget-wide v0, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    sub-long v0, p2, v0

    cmp-long v0, v0, v3

    if-ltz v0, :cond_8

    iget-wide v0, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    sub-long v0, p2, v0

    const-wide/16 v6, 0x5dc

    cmp-long v0, v0, v6

    if-gtz v0, :cond_8

    iget-wide v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    cmp-long v0, v0, v3

    if-eqz v0, :cond_8

    iget-wide v0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iget-wide v3, p0, Lexample/quiz/QuizEvidence;->lastHash:J

    xor-long/2addr v0, v3

    .line 25
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    move-result v0

    const/16 v1, 0xa

    if-gt v0, v1, :cond_8

    iget-object v0, p0, Lexample/quiz/QuizEvidence;->centers:[D

    iget-object v1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->centers:[D

    .line 26
    invoke-static {v0, v1}, Lexample/quiz/QuizEvidence;->stableCenters([D[D)Z

    move-result v0

    if-eqz v0, :cond_8

    move v5, v2

    goto :goto_2

    :cond_8
    nop

    .line 30
    :goto_2
    const-string v0, "\uc6a9\uc0ac \ud6c4\ubcf4 \u00b7 \uc5f0\uc18d \ud654\uba74 \ud655\uc778 \uc911"

    if-eqz v5, :cond_9

    iget-wide v3, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    sub-long v3, p2, v3

    const-wide/16 v6, 0x50

    cmp-long v1, v3, v6

    if-gez v1, :cond_9

    invoke-static {p1, v0}, Lexample/quiz/QuizEvidence;->pending(Lkr/cq/common/quiz/QuizVision$Observation;Ljava/lang/String;)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1

    return-object p1

    .line 31
    :cond_9
    if-eqz v5, :cond_a

    iget v1, p0, Lexample/quiz/QuizEvidence;->streak:I

    add-int/2addr v2, v1

    :cond_a
    iput v2, p0, Lexample/quiz/QuizEvidence;->streak:I

    iget v1, p1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    iput v1, p0, Lexample/quiz/QuizEvidence;->candidate:I

    iput-wide p2, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    iget-wide p2, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iput-wide p2, p0, Lexample/quiz/QuizEvidence;->lastHash:J

    .line 32
    iget-object p2, p1, Lkr/cq/common/quiz/QuizVision$Observation;->centers:[D

    invoke-virtual {p2}, [D->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [D

    iput-object p2, p0, Lexample/quiz/QuizEvidence;->centers:[D

    .line 33
    iget p2, p0, Lexample/quiz/QuizEvidence;->streak:I

    const/4 p3, 0x2

    if-lt p2, p3, :cond_b

    goto :goto_3

    :cond_b
    invoke-static {p1, v0}, Lexample/quiz/QuizEvidence;->pending(Lkr/cq/common/quiz/QuizVision$Observation;Ljava/lang/String;)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1

    :goto_3
    return-object p1

    .line 21
    :cond_c
    :goto_4
    invoke-virtual {p0}, Lexample/quiz/QuizEvidence;->reset()V

    const-string p2, "\uc6a9\uc0ac \ucc28\uc774 \uc7ac\ud655\uc778 \uc911"

    invoke-static {p1, p2}, Lexample/quiz/QuizEvidence;->pending(Lkr/cq/common/quiz/QuizVision$Observation;Ljava/lang/String;)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1

    return-object p1

    .line 14
    :cond_d
    :goto_5
    invoke-virtual {p0}, Lexample/quiz/QuizEvidence;->reset()V

    return-object p1
.end method

.method reset()V
    .locals 2

    .line 11
    const/4 v0, 0x0

    iput v0, p0, Lexample/quiz/QuizEvidence;->candidate:I

    iput v0, p0, Lexample/quiz/QuizEvidence;->streak:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lexample/quiz/QuizEvidence;->lastAt:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lexample/quiz/QuizEvidence;->lastHash:J

    const/4 v0, 0x0

    iput-object v0, p0, Lexample/quiz/QuizEvidence;->centers:[D

    return-void
.end method
