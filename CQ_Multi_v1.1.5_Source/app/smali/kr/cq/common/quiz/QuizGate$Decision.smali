.class public final Lkr/cq/common/quiz/QuizGate$Decision;
.super Ljava/lang/Object;
.source "QuizGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/QuizGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Decision"
.end annotation


# instance fields
.field public final answerRank:I

.field public final blockNormal:Z

.field public final confirm:Z

.field public final replay:Z

.field public final resumed:Z

.field public final status:Ljava/lang/String;

.field public final x:I

.field public final y:I


# direct methods
.method private constructor <init>(ZZILjava/lang/String;)V
    .locals 6

    .line 44
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Z)V

    .line 45
    return-void
.end method

.method synthetic constructor <init>(ZZILjava/lang/String;Lkr/cq/common/quiz/QuizGate$1;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;)V

    return-void
.end method

.method private constructor <init>(ZZILjava/lang/String;Z)V
    .locals 7

    .line 48
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;ZZ)V

    .line 49
    return-void
.end method

.method synthetic constructor <init>(ZZILjava/lang/String;ZLkr/cq/common/quiz/QuizGate$1;)V
    .locals 0

    .line 33
    invoke-direct/range {p0 .. p5}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(ZZILjava/lang/String;ZZ)V
    .locals 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-boolean p1, p0, Lkr/cq/common/quiz/QuizGate$Decision;->blockNormal:Z

    .line 54
    iput-boolean p2, p0, Lkr/cq/common/quiz/QuizGate$Decision;->resumed:Z

    .line 55
    iput p3, p0, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    .line 56
    iput-boolean p5, p0, Lkr/cq/common/quiz/QuizGate$Decision;->replay:Z

    .line 57
    iput-boolean p6, p0, Lkr/cq/common/quiz/QuizGate$Decision;->confirm:Z

    .line 58
    nop

    .line 59
    const/4 p1, 0x0

    if-eqz p6, :cond_0

    .line 60
    const/16 p2, 0x180

    goto :goto_0

    .line 61
    :cond_0
    if-eqz p5, :cond_1

    .line 62
    const/16 p2, 0x24e

    goto :goto_0

    .line 64
    :cond_1
    if-nez p3, :cond_2

    move p2, p1

    goto :goto_0

    :cond_2
    const/16 p2, 0x165

    const/16 v0, 0x1c7

    const/16 v1, 0xa2

    const/16 v2, 0x104

    filled-new-array {p1, v1, v2, p2, v0}, [I

    move-result-object p2

    aget p2, p2, p3

    .line 66
    :goto_0
    iput p2, p0, Lkr/cq/common/quiz/QuizGate$Decision;->x:I

    .line 67
    if-eqz p6, :cond_3

    .line 68
    const/16 p1, 0x15e

    goto :goto_1

    .line 69
    :cond_3
    if-nez p5, :cond_4

    if-lez p3, :cond_5

    .line 70
    :cond_4
    const/16 p1, 0x170

    .line 72
    :cond_5
    :goto_1
    iput p1, p0, Lkr/cq/common/quiz/QuizGate$Decision;->y:I

    .line 73
    iput-object p4, p0, Lkr/cq/common/quiz/QuizGate$Decision;->status:Ljava/lang/String;

    .line 74
    return-void
.end method

.method synthetic constructor <init>(ZZILjava/lang/String;ZZLkr/cq/common/quiz/QuizGate$1;)V
    .locals 0

    .line 33
    invoke-direct/range {p0 .. p6}, Lkr/cq/common/quiz/QuizGate$Decision;-><init>(ZZILjava/lang/String;ZZ)V

    return-void
.end method
