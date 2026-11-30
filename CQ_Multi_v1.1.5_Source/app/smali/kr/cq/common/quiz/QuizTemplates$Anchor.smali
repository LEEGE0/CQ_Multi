.class final Lkr/cq/common/quiz/QuizTemplates$Anchor;
.super Ljava/lang/Object;
.source "QuizTemplates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/QuizTemplates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Anchor"
.end annotation


# instance fields
.field final centered:[D

.field final energy:D

.field final height:I

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIII[I)V
    .locals 7

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->x:I

    .line 20
    iput p2, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->y:I

    .line 21
    iput p3, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->width:I

    .line 22
    iput p4, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->height:I

    .line 23
    array-length p1, p5

    new-array p1, p1, [D

    iput-object p1, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->centered:[D

    .line 24
    nop

    .line 25
    nop

    .line 26
    array-length p1, p5

    const-wide/16 p2, 0x0

    const/4 p4, 0x0

    move-wide v1, p2

    move v0, p4

    :goto_0
    if-ge v0, p1, :cond_0

    aget v3, p5, v0

    .line 27
    int-to-double v3, v3

    add-double/2addr v1, v3

    .line 26
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 29
    :cond_0
    array-length p1, p5

    int-to-double v3, p1

    div-double/2addr v1, v3

    .line 30
    nop

    :goto_1
    array-length p1, p5

    if-ge p4, p1, :cond_1

    .line 31
    iget-object p1, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->centered:[D

    aget v0, p5, p4

    int-to-double v3, v0

    sub-double/2addr v3, v1

    aput-wide v3, p1, p4

    .line 32
    iget-object p1, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->centered:[D

    aget-wide v3, p1, p4

    iget-object p1, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->centered:[D

    aget-wide v5, p1, p4

    mul-double/2addr v3, v5

    add-double/2addr p2, v3

    .line 30
    add-int/lit8 p4, p4, 0x1

    goto :goto_1

    .line 34
    :cond_1
    iput-wide p2, p0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->energy:D

    .line 35
    return-void
.end method
