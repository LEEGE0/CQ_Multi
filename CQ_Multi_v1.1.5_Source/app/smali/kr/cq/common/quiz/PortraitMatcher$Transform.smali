.class final Lkr/cq/common/quiz/PortraitMatcher$Transform;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/PortraitMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Transform"
.end annotation


# instance fields
.field maxX:I

.field maxY:I

.field minX:I

.field minY:I

.field final offsets:[I


# direct methods
.method constructor <init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;DDZ)V
    .locals 8

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iget v0, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    new-array v0, v0, [I

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->offsets:[I

    invoke-static {p2, p3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p2

    .line 86
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    mul-double/2addr v0, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double/2addr p2, p4

    .line 87
    const/4 p4, 0x0

    :goto_0
    iget p5, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    if-ge p4, p5, :cond_1

    .line 88
    iget-object p5, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->x:[D

    if-eqz p6, :cond_0

    aget-wide v2, p5, p4

    neg-double v2, v2

    goto :goto_1

    :cond_0
    aget-wide v2, p5, p4

    .line 89
    :goto_1
    mul-double v4, v0, v2

    iget-object p5, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    aget-wide v6, p5, p4

    mul-double/2addr v6, p2

    sub-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int p5, v4

    mul-double/2addr v2, p2

    iget-object v4, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    aget-wide v4, v4, p4

    mul-double/2addr v4, v0

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 90
    iget-object v3, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->offsets:[I

    mul-int/lit16 v4, v2, 0x300

    add-int/2addr v4, p5

    aput v4, v3, p4

    iget v3, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minX:I

    invoke-static {v3, p5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minX:I

    iget v3, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxX:I

    invoke-static {v3, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxX:I

    .line 91
    iget p5, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minY:I

    invoke-static {p5, v2}, Ljava/lang/Math;->min(II)I

    move-result p5

    iput p5, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minY:I

    iget p5, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxY:I

    invoke-static {p5, v2}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxY:I

    .line 87
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 93
    :cond_1
    return-void
.end method
