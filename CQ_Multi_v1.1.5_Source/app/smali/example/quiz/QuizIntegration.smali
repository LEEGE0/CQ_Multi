.class public final Lexample/quiz/QuizIntegration;
.super Ljava/lang/Object;
.source "QuizIntegration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lexample/quiz/QuizIntegration$Host;,
        Lexample/quiz/QuizIntegration$Coordinates;,
        Lexample/quiz/QuizIntegration$Guard;,
        Lexample/quiz/QuizIntegration$Completion;
    }
.end annotation


# static fields
.field private static final INPUT_MAX_FRAME_AGE_MS:J = 0x258L


# instance fields
.field private activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

.field private activeRequest:J

.field private activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

.field private answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

.field private final evidence:Lexample/quiz/QuizEvidence;

.field private final externalRecognitionReset:Ljava/lang/Runnable;

.field private final gate:Lkr/cq/common/quiz/QuizGate;

.field private generation:J

.field private final host:Lexample/quiz/QuizIntegration$Host;

.field private inFlight:Z

.field private latest:Lkr/cq/common/quiz/QuizVision$Observation;

.field private latestAt:J

.field private requestSequence:J

.field private status:Ljava/lang/String;

.field private final vision:Lkr/cq/common/quiz/QuizVision;


# direct methods
.method public constructor <init>(Lexample/quiz/QuizIntegration$Host;)V
    .locals 1

    .line 52
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lexample/quiz/QuizIntegration;-><init>(Lexample/quiz/QuizIntegration$Host;Ljava/lang/Runnable;)V

    .line 53
    return-void
.end method

.method public constructor <init>(Lexample/quiz/QuizIntegration$Host;Ljava/lang/Runnable;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Lkr/cq/common/quiz/QuizVision;

    invoke-direct {v0}, Lkr/cq/common/quiz/QuizVision;-><init>()V

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->vision:Lkr/cq/common/quiz/QuizVision;

    .line 38
    new-instance v0, Lkr/cq/common/quiz/QuizGate;

    invoke-direct {v0}, Lkr/cq/common/quiz/QuizGate;-><init>()V

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    .line 39
    new-instance v0, Lexample/quiz/QuizEvidence;

    invoke-direct {v0}, Lexample/quiz/QuizEvidence;-><init>()V

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    .line 41
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lexample/quiz/QuizIntegration;->latestAt:J

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->status:Ljava/lang/String;

    .line 57
    if-eqz p1, :cond_0

    .line 58
    iput-object p1, p0, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    .line 59
    iput-object p2, p0, Lexample/quiz/QuizIntegration;->externalRecognitionReset:Ljava/lang/Runnable;

    .line 60
    return-void

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "host required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lexample/quiz/QuizIntegration;)Lexample/quiz/QuizIntegration$Host;
    .locals 0

    .line 12
    iget-object p0, p0, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    return-object p0
.end method

.method static synthetic access$100(Lexample/quiz/QuizIntegration;)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lexample/quiz/QuizIntegration;->generation:J

    return-wide v0
.end method

.method static synthetic access$200(Lexample/quiz/QuizIntegration;)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lexample/quiz/QuizIntegration;->activeRequest:J

    return-wide v0
.end method

.method static synthetic access$300(Lexample/quiz/QuizIntegration;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lexample/quiz/QuizIntegration;->inFlight:Z

    return p0
.end method

.method static synthetic access$400(Lexample/quiz/QuizIntegration;)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lexample/quiz/QuizIntegration;->latestAt:J

    return-wide v0
.end method

.method static synthetic access$500(Lexample/quiz/QuizIntegration;)Lkr/cq/common/quiz/QuizGate;
    .locals 0

    .line 12
    iget-object p0, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    return-object p0
.end method

.method static synthetic access$600(Lexample/quiz/QuizIntegration;)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 0

    .line 12
    iget-object p0, p0, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    return-object p0
.end method

.method static synthetic access$700(Lkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z
    .locals 0

    .line 12
    invoke-static {p0, p1, p2}, Lexample/quiz/QuizIntegration;->relevant(Lkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lexample/quiz/QuizIntegration;JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Z)V
    .locals 0

    .line 12
    invoke-direct/range {p0 .. p7}, Lexample/quiz/QuizIntegration;->finish(JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Z)V

    return-void
.end method

.method private finish(JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Z)V
    .locals 2

    .line 146
    iget-wide v0, p0, Lexample/quiz/QuizIntegration;->generation:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_6

    iget-wide p1, p0, Lexample/quiz/QuizIntegration;->activeRequest:J

    cmp-long p1, p3, p1

    if-nez p1, :cond_6

    iget-boolean p1, p0, Lexample/quiz/QuizIntegration;->inFlight:Z

    if-nez p1, :cond_0

    goto :goto_2

    .line 147
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lexample/quiz/QuizIntegration;->inFlight:Z

    const/4 p2, 0x0

    iput-object p2, p0, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object p2, p0, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 148
    if-eqz p7, :cond_2

    iget-object p3, p0, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {p3}, Lexample/quiz/QuizIntegration$Host;->gameActive()Z

    move-result p3

    if-eqz p3, :cond_2

    iget p3, p5, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    if-eqz p3, :cond_1

    iget-object p3, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    iget p4, p5, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    .line 149
    invoke-virtual {p3, p4}, Lkr/cq/common/quiz/QuizGate;->answerPending(I)Z

    move-result p3

    if-eqz p3, :cond_2

    iget-object p3, p0, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 150
    invoke-static {p5, p6, p3}, Lexample/quiz/QuizIntegration;->relevant(Lkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z

    move-result p3

    if-eqz p3, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    nop

    .line 151
    :goto_0
    iget-boolean p3, p5, Lkr/cq/common/quiz/QuizGate$Decision;->confirm:Z

    if-eqz p3, :cond_3

    iget-object p2, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    iget-object p3, p0, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {p3}, Lexample/quiz/QuizIntegration$Host;->nowMillis()J

    move-result-wide p3

    invoke-virtual {p2, p1, p3, p4}, Lkr/cq/common/quiz/QuizGate;->confirmSent(ZJ)V

    goto :goto_1

    .line 152
    :cond_3
    iget-boolean p3, p5, Lkr/cq/common/quiz/QuizGate$Decision;->replay:Z

    if-eqz p3, :cond_4

    iget-object p2, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {p2, p1}, Lkr/cq/common/quiz/QuizGate;->replaySent(Z)V

    invoke-direct {p0}, Lexample/quiz/QuizIntegration;->resetRecognition()V

    goto :goto_1

    .line 153
    :cond_4
    iget-object p3, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {p3, p1}, Lkr/cq/common/quiz/QuizGate;->answerSent(Z)V

    if-eqz p1, :cond_5

    iput-object p2, p0, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 154
    :cond_5
    :goto_1
    return-void

    .line 146
    :cond_6
    :goto_2
    return-void
.end method

.method private static relevant(Lkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z
    .locals 7

    .line 187
    const/4 v0, 0x0

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    iget-boolean v1, p2, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-nez v1, :cond_0

    goto :goto_1

    .line 188
    :cond_0
    iget-boolean v1, p0, Lkr/cq/common/quiz/QuizGate$Decision;->confirm:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-boolean p0, p2, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-eqz p0, :cond_1

    iget-boolean p0, p2, Lkr/cq/common/quiz/QuizVision$Observation;->confirm:Z

    if-eqz p0, :cond_1

    move v0, v2

    :cond_1
    return v0

    .line 189
    :cond_2
    iget-boolean v1, p2, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-eqz v1, :cond_3

    return v0

    .line 190
    :cond_3
    iget v1, p0, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    if-lez v1, :cond_5

    iget p0, p0, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    const/4 v1, 0x4

    if-gt p0, v1, :cond_4

    invoke-static {p1, p2}, Lexample/quiz/QuizEvidence;->sameQuestion(Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z

    move-result p0

    if-eqz p0, :cond_4

    move v0, v2

    :cond_4
    return v0

    .line 191
    :cond_5
    iget-wide v3, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_8

    iget-wide v3, p2, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_6

    goto :goto_0

    .line 193
    :cond_6
    iget-boolean p0, p0, Lkr/cq/common/quiz/QuizGate$Decision;->replay:Z

    if-eqz p0, :cond_7

    iget-wide p0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iget-wide v3, p2, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    xor-long/2addr p0, v3

    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    const/16 p1, 0x16

    if-gt p0, p1, :cond_7

    move v0, v2

    :cond_7
    return v0

    .line 192
    :cond_8
    :goto_0
    iget-boolean p0, p0, Lkr/cq/common/quiz/QuizGate$Decision;->replay:Z

    if-eqz p0, :cond_9

    iget-wide p0, p1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iget-wide v3, p2, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    cmp-long p0, p0, v3

    if-nez p0, :cond_9

    move v0, v2

    :cond_9
    return v0

    .line 187
    :cond_a
    :goto_1
    return v0
.end method

.method private resetRecognition()V
    .locals 1

    .line 63
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->vision:Lkr/cq/common/quiz/QuizVision;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizVision;->reset()V

    .line 64
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->externalRecognitionReset:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lexample/quiz/QuizIntegration;->externalRecognitionReset:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 65
    :cond_0
    return-void
.end method


# virtual methods
.method public onFrame(Lkr/cq/common/quiz/Frame;JLexample/quiz/QuizIntegration$Coordinates;)Z
    .locals 1

    .line 69
    if-eqz p1, :cond_1

    iget-boolean v0, p1, Lkr/cq/common/quiz/Frame;->landscape:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->vision:Lkr/cq/common/quiz/QuizVision;

    invoke-virtual {v0, p1}, Lkr/cq/common/quiz/QuizVision;->inspect(Lkr/cq/common/quiz/Frame;)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1

    goto :goto_1

    .line 69
    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lexample/quiz/QuizIntegration;->onObservation(Lkr/cq/common/quiz/QuizVision$Observation;JLexample/quiz/QuizIntegration$Coordinates;)Z

    move-result p1

    return p1
.end method

.method public onObservation(Lkr/cq/common/quiz/QuizVision$Observation;JLexample/quiz/QuizIntegration$Coordinates;)Z
    .locals 22

    .line 76
    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move-object/from16 v7, p4

    iget-object v1, v9, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v1}, Lexample/quiz/QuizIntegration$Host;->nowMillis()J

    move-result-wide v4

    .line 77
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v1}, Lexample/quiz/QuizIntegration$Host;->gameActive()Z

    move-result v1

    .line 78
    const-wide/16 v10, 0x0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    iget-boolean v6, v0, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v6, :cond_0

    iget-boolean v6, v0, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-nez v6, :cond_0

    cmp-long v6, v2, v10

    if-ltz v6, :cond_0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_0

    sub-long v12, v4, v2

    const-wide/16 v14, 0x2328

    cmp-long v6, v12, v14

    if-gtz v6, :cond_0

    .line 80
    iget-object v6, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v6, v2, v3}, Lkr/cq/common/quiz/QuizGate;->onDetected(J)V

    .line 82
    :cond_0
    const/4 v12, 0x1

    if-eqz v1, :cond_c

    if-eqz v0, :cond_c

    cmp-long v1, v2, v4

    if-gtz v1, :cond_c

    sub-long v13, v4, v2

    const-wide/16 v15, 0x4b0

    cmp-long v1, v13, v15

    if-lez v1, :cond_1

    goto/16 :goto_2

    .line 88
    :cond_1
    iget-wide v13, v9, Lexample/quiz/QuizIntegration;->latestAt:J

    cmp-long v1, v13, v10

    if-ltz v1, :cond_2

    iget-wide v13, v9, Lexample/quiz/QuizIntegration;->latestAt:J

    cmp-long v1, v2, v13

    if-gtz v1, :cond_2

    return v12

    .line 89
    :cond_2
    iput-wide v2, v9, Lexample/quiz/QuizIntegration;->latestAt:J

    .line 90
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v1, v0, v2, v3}, Lexample/quiz/QuizEvidence;->filter(Lkr/cq/common/quiz/QuizVision$Observation;J)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v1

    iput-object v1, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 91
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-boolean v1, v1, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v1, :cond_3

    .line 92
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v1}, Lkr/cq/common/quiz/QuizGate;->onDetected()V

    .line 93
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v1}, Lexample/quiz/QuizIntegration$Host;->releaseNormalGesture()V

    .line 95
    :cond_3
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    const/4 v8, 0x0

    const-wide/16 v13, 0x1

    if-eqz v1, :cond_4

    iget-object v1, v9, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-object v15, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    invoke-static {v1, v15}, Lexample/quiz/QuizEvidence;->sameQuestion(Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 96
    iget-wide v6, v9, Lexample/quiz/QuizIntegration;->generation:J

    add-long/2addr v6, v13

    iput-wide v6, v9, Lexample/quiz/QuizIntegration;->generation:J

    iput-wide v10, v9, Lexample/quiz/QuizIntegration;->activeRequest:J

    iput-boolean v8, v9, Lexample/quiz/QuizIntegration;->inFlight:Z

    const/4 v1, 0x0

    iput-object v1, v9, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object v1, v9, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    iput-object v1, v9, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 97
    iget-object v6, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v6}, Lkr/cq/common/quiz/QuizGate;->deferAction()V

    iget-object v6, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v6}, Lkr/cq/common/quiz/QuizGate;->suspend()V

    iget-object v6, v9, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v6}, Lexample/quiz/QuizEvidence;->reset()V

    .line 98
    iget-object v6, v9, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v6, v0, v2, v3}, Lexample/quiz/QuizEvidence;->filter(Lkr/cq/common/quiz/QuizVision$Observation;J)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v6

    iput-object v6, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 100
    :cond_4
    iget-boolean v6, v9, Lexample/quiz/QuizIntegration;->inFlight:Z

    if-eqz v6, :cond_5

    iget-object v6, v9, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iget-object v7, v9, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-object v15, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    invoke-static {v6, v7, v15}, Lexample/quiz/QuizIntegration;->relevant(Lkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 101
    iget-wide v6, v9, Lexample/quiz/QuizIntegration;->generation:J

    add-long/2addr v6, v13

    iput-wide v6, v9, Lexample/quiz/QuizIntegration;->generation:J

    iput-wide v10, v9, Lexample/quiz/QuizIntegration;->activeRequest:J

    iput-boolean v8, v9, Lexample/quiz/QuizIntegration;->inFlight:Z

    const/4 v1, 0x0

    iput-object v1, v9, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object v1, v9, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 102
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v1}, Lkr/cq/common/quiz/QuizGate;->deferAction()V

    iget-object v1, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v1}, Lkr/cq/common/quiz/QuizGate;->suspend()V

    iget-object v1, v9, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v1}, Lexample/quiz/QuizEvidence;->reset()V

    .line 103
    iget-object v1, v9, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v1, v0, v2, v3}, Lexample/quiz/QuizEvidence;->filter(Lkr/cq/common/quiz/QuizVision$Observation;J)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v0

    iput-object v0, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 105
    :cond_5
    iget-boolean v0, v9, Lexample/quiz/QuizIntegration;->inFlight:Z

    if-eqz v0, :cond_6

    return v12

    .line 106
    :cond_6
    iget-object v10, v9, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 107
    iget-object v0, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    const/4 v6, 0x1

    move-object v1, v10

    move-wide/from16 v2, p2

    invoke-virtual/range {v0 .. v6}, Lkr/cq/common/quiz/QuizGate;->step(Lkr/cq/common/quiz/QuizVision$Observation;JJZ)Lkr/cq/common/quiz/QuizGate$Decision;

    move-result-object v11

    .line 108
    iget-object v0, v11, Lkr/cq/common/quiz/QuizGate$Decision;->status:Ljava/lang/String;

    iput-object v0, v9, Lexample/quiz/QuizIntegration;->status:Ljava/lang/String;

    .line 109
    iget-boolean v0, v11, Lkr/cq/common/quiz/QuizGate$Decision;->blockNormal:Z

    if-nez v0, :cond_7

    return v8

    .line 110
    :cond_7
    iget-object v0, v9, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v0}, Lexample/quiz/QuizIntegration$Host;->releaseNormalGesture()V

    .line 111
    iget v0, v11, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    if-nez v0, :cond_8

    iget-boolean v0, v11, Lkr/cq/common/quiz/QuizGate$Decision;->replay:Z

    if-nez v0, :cond_8

    iget-boolean v0, v11, Lkr/cq/common/quiz/QuizGate$Decision;->confirm:Z

    if-nez v0, :cond_8

    return v12

    .line 112
    :cond_8
    iget v0, v11, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    if-lez v0, :cond_9

    iput-object v10, v9, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 113
    :cond_9
    move-object/from16 v0, p4

    if-eqz v0, :cond_b

    iget-object v1, v9, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v1}, Lexample/quiz/QuizIntegration$Host;->touchBusy()Z

    move-result v1

    if-eqz v1, :cond_a

    goto/16 :goto_1

    .line 117
    :cond_a
    iget-wide v7, v9, Lexample/quiz/QuizIntegration;->generation:J

    .line 118
    iget-wide v1, v9, Lexample/quiz/QuizIntegration;->requestSequence:J

    add-long/2addr v13, v1

    iput-wide v13, v9, Lexample/quiz/QuizIntegration;->requestSequence:J

    .line 119
    iput-wide v13, v9, Lexample/quiz/QuizIntegration;->activeRequest:J

    .line 120
    iput-object v11, v9, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object v10, v9, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 121
    iput-boolean v12, v9, Lexample/quiz/QuizIntegration;->inFlight:Z

    .line 123
    :try_start_0
    iget-object v15, v9, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    iget v1, v11, Lkr/cq/common/quiz/QuizGate$Decision;->x:I

    invoke-interface {v0, v1}, Lexample/quiz/QuizIntegration$Coordinates;->screenX(I)F

    move-result v16

    iget v1, v11, Lkr/cq/common/quiz/QuizGate$Decision;->y:I

    invoke-interface {v0, v1}, Lexample/quiz/QuizIntegration$Coordinates;->screenY(I)F

    move-result v17

    new-instance v18, Lexample/quiz/QuizIntegration$1;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v1, v18

    move-object/from16 v2, p0

    move-wide v3, v7

    move-wide v5, v13

    move-wide/from16 v19, v7

    move-object v7, v11

    move-object v8, v10

    :try_start_1
    invoke-direct/range {v1 .. v8}, Lexample/quiz/QuizIntegration$1;-><init>(Lexample/quiz/QuizIntegration;JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;)V

    new-instance v21, Lexample/quiz/QuizIntegration$2;

    move-object/from16 v1, v21

    move-object/from16 v2, p0

    move-wide/from16 v3, v19

    move-wide v5, v13

    move-object v7, v11

    move-object v8, v10

    invoke-direct/range {v1 .. v8}, Lexample/quiz/QuizIntegration$2;-><init>(Lexample/quiz/QuizIntegration;JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;)V

    const-wide/16 v3, 0x2d

    move-object v0, v15

    move/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v21

    invoke-interface/range {v0 .. v6}, Lexample/quiz/QuizIntegration$Host;->tap(FFJLexample/quiz/QuizIntegration$Guard;Lexample/quiz/QuizIntegration$Completion;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 140
    nop

    .line 141
    return v12

    .line 137
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-wide/from16 v19, v7

    .line 138
    :goto_0
    const/4 v8, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v2, v19

    move-wide v4, v13

    move-object v6, v11

    move-object v7, v10

    invoke-direct/range {v1 .. v8}, Lexample/quiz/QuizIntegration;->finish(JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Z)V

    .line 139
    throw v0

    .line 114
    :cond_b
    :goto_1
    iget-object v0, v9, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizGate;->deferAction()V

    .line 115
    return v12

    .line 84
    :cond_c
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lexample/quiz/QuizIntegration;->suspend()V

    .line 85
    const-string v0, "\ucd5c\uc2e0 \uac8c\uc784 \ud654\uba74 \ub300\uae30"

    iput-object v0, v9, Lexample/quiz/QuizIntegration;->status:Ljava/lang/String;

    .line 86
    return v12
.end method

.method public reset()V
    .locals 4

    .line 158
    iget-wide v0, p0, Lexample/quiz/QuizIntegration;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lexample/quiz/QuizIntegration;->generation:J

    .line 159
    const/4 v0, 0x0

    iput-boolean v0, p0, Lexample/quiz/QuizIntegration;->inFlight:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 160
    iput-object v0, p0, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 161
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lexample/quiz/QuizIntegration;->latestAt:J

    .line 162
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizGate;->reset()V

    .line 163
    invoke-direct {p0}, Lexample/quiz/QuizIntegration;->resetRecognition()V

    .line 164
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v0}, Lexample/quiz/QuizEvidence;->reset()V

    .line 165
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v0}, Lexample/quiz/QuizIntegration$Host;->releaseNormalGesture()V

    .line 166
    const-string v0, ""

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->status:Ljava/lang/String;

    .line 167
    return-void
.end method

.method public status()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->status:Ljava/lang/String;

    return-object v0
.end method

.method public suspend()V
    .locals 4

    .line 171
    iget-wide v0, p0, Lexample/quiz/QuizIntegration;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lexample/quiz/QuizIntegration;->generation:J

    .line 172
    const/4 v0, 0x0

    iput-boolean v0, p0, Lexample/quiz/QuizIntegration;->inFlight:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->activeDecision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->activeSource:Lkr/cq/common/quiz/QuizVision$Observation;

    iput-object v0, p0, Lexample/quiz/QuizIntegration;->answerSource:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 173
    iput-object v0, p0, Lexample/quiz/QuizIntegration;->latest:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 174
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lexample/quiz/QuizIntegration;->latestAt:J

    .line 175
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizGate;->deferAction()V

    .line 176
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->gate:Lkr/cq/common/quiz/QuizGate;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizGate;->suspend()V

    .line 177
    invoke-direct {p0}, Lexample/quiz/QuizIntegration;->resetRecognition()V

    .line 178
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->evidence:Lexample/quiz/QuizEvidence;

    invoke-virtual {v0}, Lexample/quiz/QuizEvidence;->reset()V

    .line 179
    iget-object v0, p0, Lexample/quiz/QuizIntegration;->host:Lexample/quiz/QuizIntegration$Host;

    invoke-interface {v0}, Lexample/quiz/QuizIntegration$Host;->releaseNormalGesture()V

    .line 180
    return-void
.end method
