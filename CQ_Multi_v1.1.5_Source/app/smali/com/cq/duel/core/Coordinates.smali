.class public final Lcom/cq/duel/core/Coordinates;
.super Ljava/lang/Object;
.source "Coordinates.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/Coordinates$Point;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clampOverlay(IIIIII)Lcom/cq/duel/core/Coordinates$Point;
    .locals 1

    .line 18
    new-instance v0, Lcom/cq/duel/core/Coordinates$Point;

    sub-int/2addr p0, p2

    const/4 p2, 0x0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    sub-int/2addr p1, p3

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p5, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-direct {v0, p0, p1}, Lcom/cq/duel/core/Coordinates$Point;-><init>(FF)V

    return-object v0
.end method

.method public static menuPoint(IIFF)Lcom/cq/duel/core/Coordinates$Point;
    .locals 1

    .line 15
    new-instance v0, Lcom/cq/duel/core/Coordinates$Point;

    int-to-float p0, p0

    mul-float/2addr p2, p0

    const p0, 0x44924000    # 1170.0f

    div-float/2addr p2, p0

    int-to-float p0, p1

    mul-float/2addr p3, p0

    const/high16 p0, 0x44070000    # 540.0f

    div-float/2addr p3, p0

    invoke-direct {v0, p2, p3}, Lcom/cq/duel/core/Coordinates$Point;-><init>(FF)V

    return-object v0
.end method

.method public static referencePoint(IIFF)Lcom/cq/duel/core/Coordinates$Point;
    .locals 4

    .line 9
    int-to-float p0, p0

    int-to-float p1, p1

    const/high16 v0, 0x41800000    # 16.0f

    mul-float v1, p1, v0

    const/high16 v2, 0x41100000    # 9.0f

    div-float/2addr v1, v2

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 10
    mul-float/2addr v2, v1

    div-float/2addr v2, v0

    .line 11
    sub-float/2addr p0, v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    sub-float/2addr p1, v2

    div-float/2addr p1, v0

    .line 12
    new-instance v0, Lcom/cq/duel/core/Coordinates$Point;

    const/high16 v3, 0x43520000    # 210.0f

    sub-float/2addr p2, v3

    mul-float/2addr p2, v1

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr p2, v1

    add-float/2addr p0, p2

    mul-float/2addr p3, v2

    const/high16 p2, 0x44870000    # 1080.0f

    div-float/2addr p3, p2

    add-float/2addr p1, p3

    invoke-direct {v0, p0, p1}, Lcom/cq/duel/core/Coordinates$Point;-><init>(FF)V

    return-object v0
.end method
