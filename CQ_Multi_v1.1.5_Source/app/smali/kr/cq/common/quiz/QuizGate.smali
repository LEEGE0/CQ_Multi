.class public final Lkr/cq/common/quiz/QuizGate;
.super Ljava/lang/Object;
.source "QuizGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/cq/common/quiz/QuizGate$Decision;
    }
.end annotation


# static fields
.field public static final CONFIRM_RETRY_MS:J = 0x708L

.field public static final DECISION_BUDGET_MS:J = 0x2328L

.field public static final MAX_FRAME_AGE_MS:J = 0x4b0L

.field public static final MAX_VOTE_GAP_MS:J = 0xfa0L


# instance fields
.field private blocking:Z

.field private candidate:I

.field private confirmDelivered:Z

.field private confirmPending:Z

.field private confirmRequested:J

.field private confirmVotes:I

.field private firstConfirm:J

.field private firstVote:J

.field private lastConfirm:J

.field private lastConfirmVote:J

.field private lastFrame:J

.field private lastReplay:J

.field private lastVote:J

.field private missing:I

.field private missingSince:J

.field private pending:Z

.field private questionSince:J

.field private replayCount:J

.field private replayPending:Z

.field private replayRequested:J

.field private resultSeen:Z

.field private sent:Z

.field private targetHash:J

.field private votes:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->firstConfirm:J

    .line 22
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastConfirmVote:J

    .line 23
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmRequested:J

    .line 24
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastConfirm:J

    .line 25
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    .line 26
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastReplay:J

    .line 27
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->replayRequested:J

    .line 28
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    .line 29
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastVote:J

    .line 30
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->firstVote:J

    .line 31
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    return-void
.end method

.method private clearConfirmVotes()V
    .locals 2

    .line 176
    const/4 v0, 0x0

    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmVotes:I

    .line 177
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->firstConfirm:J

    .line 178
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastConfirmVote:J

    .line 179
    return-void
.end method

.method private clearVotes()V
    .locals 2

    .line 169
    const/4 v0, 0x0

    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->candidate:I

    .line 170
    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->votes:I

    .line 171
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastVote:J

    .line 172
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->firstVote:J

    .line 173
    return-void
.end method

.method private waiting(JLjava/lang/String;)Lkr/cq/common/quiz/QuizGate$Decision;
    .locals 17

    .line 159
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-wide v3, v0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    iget-wide v5, v0, Lkr/cq/common/quiz/QuizGate;->lastReplay:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 160
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_0

    sub-long v3, v1, v3

    const-wide/16 v5, 0x2328

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    .line 161
    const/4 v3, 0x1

    iput-boolean v3, v0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    .line 162
    iput-wide v1, v0, Lkr/cq/common/quiz/QuizGate;->replayRequested:J

    .line 163
    new-instance v1, Lkr/cq/common/quiz/QuizGate$Decision;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud034\uc988 \u00b7 \ub2e4\uc2dc \ubcf4\uae30 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v0, Lkr/cq/common/quiz/QuizGate;->replayCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;ZLkr/cq/common/quiz/QuizGate$1;)V

    return-object v1

    .line 165
    :cond_0
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object v11, v0

    move-object/from16 v15, p3

    invoke-direct/range {v11 .. v16}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0
.end method


# virtual methods
.method public answerPending(I)Z
    .locals 1

    .line 82
    iget-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lkr/cq/common/quiz/QuizGate;->votes:I

    if-lez v0, :cond_0

    iget v0, p0, Lkr/cq/common/quiz/QuizGate;->candidate:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public answerSent(Z)V
    .locals 1

    .line 144
    iget-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    if-eqz v0, :cond_1

    .line 145
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget p1, p0, Lkr/cq/common/quiz/QuizGate;->votes:I

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iput-boolean p1, p0, Lkr/cq/common/quiz/QuizGate;->sent:Z

    .line 146
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    .line 148
    :cond_1
    return-void
.end method

.method public confirmSent(ZJ)V
    .locals 2

    .line 135
    iget-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    if-eqz v0, :cond_0

    .line 136
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    .line 137
    iput-boolean p1, p0, Lkr/cq/common/quiz/QuizGate;->confirmDelivered:Z

    .line 138
    iget-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmRequested:J

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lkr/cq/common/quiz/QuizGate;->lastConfirm:J

    .line 139
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 141
    :cond_0
    return-void
.end method

.method public deferAction()V
    .locals 1

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    .line 87
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    .line 88
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    .line 89
    return-void
.end method

.method public isBlocking()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->blocking:Z

    return v0
.end method

.method public onDetected()V
    .locals 1

    .line 92
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->blocking:Z

    .line 93
    return-void
.end method

.method public onDetected(J)V
    .locals 4

    .line 97
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->blocking:Z

    .line 98
    iget-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    cmp-long v0, p1, v2

    if-ltz v0, :cond_0

    iput-wide p1, p0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    .line 99
    :cond_0
    return-void
.end method

.method public replaySent(Z)V
    .locals 4

    .line 151
    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    if-eqz p1, :cond_0

    .line 152
    iget-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->replayCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->replayCount:J

    .line 154
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    .line 155
    iget-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->replayRequested:J

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastReplay:J

    .line 156
    return-void
.end method

.method public reset()V
    .locals 5

    .line 102
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->resultSeen:Z

    .line 103
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    .line 104
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->confirmDelivered:Z

    .line 105
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 106
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->confirmRequested:J

    .line 107
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->lastConfirm:J

    .line 108
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    .line 109
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lkr/cq/common/quiz/QuizGate;->replayCount:J

    .line 110
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    .line 111
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->lastReplay:J

    .line 112
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->replayRequested:J

    .line 113
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->blocking:Z

    .line 114
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->sent:Z

    .line 115
    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    .line 116
    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->candidate:I

    .line 117
    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->votes:I

    .line 118
    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->missing:I

    .line 119
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    .line 120
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->lastVote:J

    .line 121
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->firstVote:J

    .line 122
    iput-wide v1, p0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    .line 123
    iput-wide v3, p0, Lkr/cq/common/quiz/QuizGate;->targetHash:J

    .line 124
    return-void
.end method

.method public step(Lkr/cq/common/quiz/QuizVision$Observation;JJZ)Lkr/cq/common/quiz/QuizGate$Decision;
    .locals 14

    .line 182
    move-object v0, p0

    move-object v1, p1

    move-wide/from16 v2, p2

    if-nez p6, :cond_0

    .line 183
    invoke-virtual {p0}, Lkr/cq/common/quiz/QuizGate;->suspend()V

    .line 184
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\uc77c\uc2dc\uc815\uc9c0 \u00b7 \uac8c\uc784 \ud654\uba74 \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 186
    :cond_0
    if-eqz v1, :cond_1a

    cmp-long v4, v2, p4

    if-gtz v4, :cond_1a

    sub-long v4, p4, v2

    const-wide/16 v6, 0x4b0

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    goto/16 :goto_4

    .line 191
    :cond_1
    iget-wide v4, v0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    cmp-long v4, v2, v4

    if-gtz v4, :cond_2

    .line 192
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\uc0c8 \ud654\uba74 \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 194
    :cond_2
    iget-wide v4, v0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const-wide/16 v8, -0x1

    const/4 v5, 0x0

    if-ltz v4, :cond_3

    iget-wide v10, v0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    sub-long v10, v2, v10

    const-wide/16 v12, 0xfa0

    cmp-long v4, v10, v12

    if-lez v4, :cond_3

    .line 195
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearVotes()V

    .line 196
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 197
    iput v5, v0, Lkr/cq/common/quiz/QuizGate;->missing:I

    .line 198
    iput-wide v8, v0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    .line 200
    :cond_3
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    .line 201
    iget-boolean v4, v1, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    if-eqz v4, :cond_16

    .line 202
    const/4 v4, 0x1

    iput-boolean v4, v0, Lkr/cq/common/quiz/QuizGate;->blocking:Z

    .line 203
    iput v5, v0, Lkr/cq/common/quiz/QuizGate;->missing:I

    .line 204
    iput-wide v8, v0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    .line 205
    iget-wide v8, v0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    cmp-long v5, v8, v6

    if-gez v5, :cond_4

    .line 206
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->questionSince:J

    .line 208
    :cond_4
    iget-boolean v5, v1, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-eqz v5, :cond_5

    .line 209
    iput-boolean v4, v0, Lkr/cq/common/quiz/QuizGate;->resultSeen:Z

    .line 211
    :cond_5
    iget-boolean v5, v0, Lkr/cq/common/quiz/QuizGate;->resultSeen:Z

    if-eqz v5, :cond_10

    .line 212
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearVotes()V

    .line 213
    iget-boolean v5, v1, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    if-eqz v5, :cond_f

    iget-boolean v1, v1, Lkr/cq/common/quiz/QuizVision$Observation;->confirm:Z

    if-nez v1, :cond_6

    goto/16 :goto_2

    .line 217
    :cond_6
    iget-wide v8, v0, Lkr/cq/common/quiz/QuizGate;->lastConfirmVote:J

    cmp-long v1, v8, v6

    const-wide/16 v8, 0xb4

    if-ltz v1, :cond_7

    iget-wide v10, v0, Lkr/cq/common/quiz/QuizGate;->lastConfirmVote:J

    sub-long v10, v2, v10

    cmp-long v1, v10, v8

    if-ltz v1, :cond_9

    .line 218
    :cond_7
    iget v1, v0, Lkr/cq/common/quiz/QuizGate;->confirmVotes:I

    if-nez v1, :cond_8

    .line 219
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->firstConfirm:J

    .line 221
    :cond_8
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->lastConfirmVote:J

    .line 222
    iget v1, v0, Lkr/cq/common/quiz/QuizGate;->confirmVotes:I

    add-int/2addr v1, v4

    iput v1, v0, Lkr/cq/common/quiz/QuizGate;->confirmVotes:I

    .line 224
    :cond_9
    iget-boolean v1, v0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    if-nez v1, :cond_e

    iget-boolean v1, v0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    if-nez v1, :cond_e

    iget-boolean v1, v0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    if-eqz v1, :cond_a

    goto :goto_1

    .line 227
    :cond_a
    iget-wide v10, v0, Lkr/cq/common/quiz/QuizGate;->lastConfirm:J

    cmp-long v1, v10, v6

    if-ltz v1, :cond_c

    iget-wide v5, v0, Lkr/cq/common/quiz/QuizGate;->lastConfirm:J

    sub-long v5, v2, v5

    const-wide/16 v10, 0x708

    cmp-long v1, v5, v10

    if-gez v1, :cond_c

    .line 228
    new-instance v1, Lkr/cq/common/quiz/QuizGate$Decision;

    iget-boolean v0, v0, Lkr/cq/common/quiz/QuizGate;->confirmDelivered:Z

    if-eqz v0, :cond_b

    const-string v0, "\ud034\uc988 \ud655\uc778 \uc785\ub825 \u00b7 \ub2eb\ud798 \ub300\uae30"

    goto :goto_0

    :cond_b
    const-string v0, "\ud034\uc988 \ud655\uc778 \u00b7 \uc7ac\uc2dc\ub3c4 \ub300\uae30"

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v1

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v0

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v1

    .line 230
    :cond_c
    iget v1, v0, Lkr/cq/common/quiz/QuizGate;->confirmVotes:I

    const/4 v5, 0x2

    if-lt v1, v5, :cond_d

    iget-wide v5, v0, Lkr/cq/common/quiz/QuizGate;->firstConfirm:J

    sub-long v5, v2, v5

    cmp-long v1, v5, v8

    if-ltz v1, :cond_d

    .line 231
    iput-boolean v4, v0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    .line 232
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->confirmRequested:J

    .line 233
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "\ud034\uc988 \uc131\uacf5 \u00b7 \ud655\uc778 \uc785\ub825"

    const/4 v10, 0x0

    move-object v5, v0

    invoke-direct/range {v5 .. v12}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;ZZLkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 235
    :cond_d
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \uc131\uacf5 \u00b7 \ud655\uc778 \ubc84\ud2bc \uc7ac\ud655\uc778"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 225
    :cond_e
    :goto_1
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \uacb0\uacfc \u00b7 \ud130\uce58 \uc644\ub8cc \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 214
    :cond_f
    :goto_2
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 215
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \uacb0\uacfc \u00b7 \ud655\uc778 \ubc84\ud2bc \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 237
    :cond_10
    iget-boolean v5, v0, Lkr/cq/common/quiz/QuizGate;->sent:Z

    if-nez v5, :cond_15

    iget-boolean v5, v0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    if-eqz v5, :cond_11

    goto/16 :goto_3

    .line 240
    :cond_11
    iget v5, v1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    if-lez v5, :cond_12

    iget v5, v0, Lkr/cq/common/quiz/QuizGate;->votes:I

    if-nez v5, :cond_12

    .line 241
    iget v5, v1, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    iput v5, v0, Lkr/cq/common/quiz/QuizGate;->candidate:I

    .line 242
    iget-wide v5, v1, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    iput-wide v5, v0, Lkr/cq/common/quiz/QuizGate;->targetHash:J

    .line 243
    iput v4, v0, Lkr/cq/common/quiz/QuizGate;->votes:I

    .line 244
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->firstVote:J

    .line 245
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->lastVote:J

    .line 247
    :cond_12
    iget-boolean v5, v0, Lkr/cq/common/quiz/QuizGate;->replayPending:Z

    if-eqz v5, :cond_13

    .line 248
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \u00b7 \ub2e4\uc2dc \ubcf4\uae30 \uc785\ub825 \uc644\ub8cc \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 250
    :cond_13
    iget v5, v0, Lkr/cq/common/quiz/QuizGate;->votes:I

    const-string v6, "\ud034\uc988 \u00b7 "

    if-gtz v5, :cond_14

    .line 251
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v1, v1, Lkr/cq/common/quiz/QuizVision$Observation;->reason:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v3, v1}, Lkr/cq/common/quiz/QuizGate;->waiting(JLjava/lang/String;)Lkr/cq/common/quiz/QuizGate$Decision;

    move-result-object v0

    return-object v0

    .line 253
    :cond_14
    iput-boolean v4, v0, Lkr/cq/common/quiz/QuizGate;->pending:Z

    .line 254
    new-instance v1, Lkr/cq/common/quiz/QuizGate$Decision;

    iget v2, v0, Lkr/cq/common/quiz/QuizGate;->candidate:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v0, v0, Lkr/cq/common/quiz/QuizGate;->candidate:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\ub4f1 \uc785\ub825"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object p0, v1

    move p1, v4

    move/from16 p2, v5

    move/from16 p3, v2

    move-object/from16 p4, v0

    move-object/from16 p5, v3

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v1

    .line 238
    :cond_15
    :goto_3
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \ub2f5 \uc785\ub825 \u00b7 \uacb0\uacfc \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 256
    :cond_16
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 257
    iget-boolean v1, v0, Lkr/cq/common/quiz/QuizGate;->blocking:Z

    if-nez v1, :cond_17

    .line 258
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 260
    :cond_17
    iget v1, v0, Lkr/cq/common/quiz/QuizGate;->missing:I

    .line 261
    add-int/lit8 v4, v1, 0x1

    iput v4, v0, Lkr/cq/common/quiz/QuizGate;->missing:I

    .line 262
    if-nez v1, :cond_18

    .line 263
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    .line 265
    :cond_18
    iget-boolean v1, v0, Lkr/cq/common/quiz/QuizGate;->confirmPending:Z

    if-nez v1, :cond_19

    iget v1, v0, Lkr/cq/common/quiz/QuizGate;->missing:I

    const/4 v4, 0x3

    if-lt v1, v4, :cond_19

    iget-wide v4, v0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x258

    cmp-long v1, v4, v6

    if-ltz v1, :cond_19

    .line 266
    invoke-virtual {p0}, Lkr/cq/common/quiz/QuizGate;->reset()V

    .line 267
    iput-wide v2, v0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    .line 268
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \uc885\ub8cc \u00b7 \uc7ac\uac1c"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 270
    :cond_19
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ud034\uc988 \ucc3d \ub2eb\ud798 \ud655\uc778"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0

    .line 187
    :cond_1a
    :goto_4
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearVotes()V

    .line 188
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 189
    new-instance v0, Lkr/cq/common/quiz/QuizGate$Decision;

    const-string v1, "\ucd5c\uc2e0 \ud654\uba74 \ub300\uae30"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object p0, v0

    move p1, v3

    move/from16 p2, v4

    move/from16 p3, v5

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V

    return-object v0
.end method

.method public suspend()V
    .locals 2

    .line 127
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearVotes()V

    .line 128
    invoke-direct {p0}, Lkr/cq/common/quiz/QuizGate;->clearConfirmVotes()V

    .line 129
    const/4 v0, 0x0

    iput v0, p0, Lkr/cq/common/quiz/QuizGate;->missing:I

    .line 130
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->missingSince:J

    .line 131
    iput-wide v0, p0, Lkr/cq/common/quiz/QuizGate;->lastFrame:J

    .line 132
    return-void
.end method
