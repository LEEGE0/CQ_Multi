.class public final Lkr/cq/common/quiz/QuizVision$Observation;
.super Ljava/lang/Object;
.source "QuizVision.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/QuizVision;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Observation"
.end annotation


# instance fields
.field public final centers:[D

.field public final confirm:Z

.field public final present:Z

.field public final questionConflict:Z

.field public final rank:I

.field public final reason:Ljava/lang/String;

.field public final result:Z

.field public final scores:[D

.field public final targetHash:J


# direct methods
.method public constructor <init>(ZI[D[DJLjava/lang/String;)V
    .locals 11

    .line 46
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v10}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;ZZZ)V

    .line 47
    return-void
.end method

.method public constructor <init>(ZI[D[DJLjava/lang/String;Z)V
    .locals 11

    .line 50
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    move/from16 v10, p8

    invoke-direct/range {v0 .. v10}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;ZZZ)V

    .line 51
    return-void
.end method

.method private constructor <init>(ZI[D[DJLjava/lang/String;ZZZ)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    if-ltz p2, :cond_1

    const/4 v0, 0x4

    if-gt p2, v0, :cond_1

    if-nez p1, :cond_0

    if-nez p2, :cond_1

    .line 57
    :cond_0
    iput-boolean p1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    .line 58
    iput p2, p0, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    .line 59
    invoke-virtual {p3}, [D->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [D

    iput-object p1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    .line 60
    invoke-virtual {p4}, [D->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [D

    iput-object p1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->centers:[D

    .line 61
    iput-wide p5, p0, Lkr/cq/common/quiz/QuizVision$Observation;->targetHash:J

    .line 62
    iput-object p7, p0, Lkr/cq/common/quiz/QuizVision$Observation;->reason:Ljava/lang/String;

    .line 63
    iput-boolean p8, p0, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    .line 64
    iput-boolean p9, p0, Lkr/cq/common/quiz/QuizVision$Observation;->confirm:Z

    .line 65
    iput-boolean p10, p0, Lkr/cq/common/quiz/QuizVision$Observation;->questionConflict:Z

    .line 66
    return-void

    .line 55
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid rank"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static result(Z)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 12

    .line 69
    new-instance v11, Lkr/cq/common/quiz/QuizVision$Observation;

    const/4 v0, 0x0

    new-array v3, v0, [D

    new-array v4, v0, [D

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud034\uc988 \uc131\uacf5 \u00b7 \ud655\uc778"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p0, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    const-string v1, " \ubc84\ud2bc \ub300\uae30"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    const/4 v10, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    move-object v0, v11

    move v9, p0

    invoke-direct/range {v0 .. v10}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;ZZZ)V

    return-object v11
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "present="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " rank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->result:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " confirm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->confirm:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " scores="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->scores:[D

    invoke-static {v1}, Ljava/util/Arrays;->toString([D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " centers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->centers:[D

    invoke-static {v1}, Ljava/util/Arrays;->toString([D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lkr/cq/common/quiz/QuizVision$Observation;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
