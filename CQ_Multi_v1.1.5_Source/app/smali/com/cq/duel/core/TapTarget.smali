.class public final Lcom/cq/duel/core/TapTarget;
.super Ljava/lang/Object;
.source "TapTarget.java"


# instance fields
.field public final bottom:F

.field public final left:F

.field private final point:Z

.field public final right:F

.field public final top:F


# direct methods
.method public constructor <init>(FFFF)V
    .locals 6

    .line 7
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/core/TapTarget;-><init>(FFFFZ)V

    return-void
.end method

.method private constructor <init>(FFFFZ)V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    invoke-static {p1}, Lcom/cq/duel/core/TapTarget;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Lcom/cq/duel/core/TapTarget;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p3}, Lcom/cq/duel/core/TapTarget;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p4}, Lcom/cq/duel/core/TapTarget;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    cmpl-float v0, p1, p3

    if-eqz p5, :cond_0

    if-nez v0, :cond_1

    cmpl-float v0, p2, p4

    if-nez v0, :cond_1

    goto :goto_0

    :cond_0
    if-gez v0, :cond_1

    cmpl-float v0, p2, p4

    if-gez v0, :cond_1

    .line 11
    :goto_0
    iput p1, p0, Lcom/cq/duel/core/TapTarget;->left:F

    iput p2, p0, Lcom/cq/duel/core/TapTarget;->top:F

    iput p3, p0, Lcom/cq/duel/core/TapTarget;->right:F

    iput p4, p0, Lcom/cq/duel/core/TapTarget;->bottom:F

    iput-boolean p5, p0, Lcom/cq/duel/core/TapTarget;->point:Z

    .line 12
    return-void

    .line 10
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid tap target"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static finite(F)Z
    .locals 1

    .line 20
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static point(FF)Lcom/cq/duel/core/TapTarget;
    .locals 7

    .line 13
    new-instance v6, Lcom/cq/duel/core/TapTarget;

    const/4 v5, 0x1

    move-object v0, v6

    move v1, p0

    move v2, p1

    move v3, p0

    move v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/core/TapTarget;-><init>(FFFFZ)V

    return-object v6
.end method


# virtual methods
.method public inside(II)Z
    .locals 2

    .line 16
    if-lez p1, :cond_1

    if-lez p2, :cond_1

    iget v0, p0, Lcom/cq/duel/core/TapTarget;->left:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/cq/duel/core/TapTarget;->top:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/duel/core/TapTarget;->point:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cq/duel/core/TapTarget;->left:F

    int-to-float p1, p1

    cmpg-float p1, v0, p1

    if-gez p1, :cond_1

    iget p1, p0, Lcom/cq/duel/core/TapTarget;->top:F

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/cq/duel/core/TapTarget;->right:F

    int-to-float p1, p1

    cmpg-float p1, v0, p1

    if-gtz p1, :cond_1

    iget p1, p0, Lcom/cq/duel/core/TapTarget;->bottom:F

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_1

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method public isPoint()Z
    .locals 1

    .line 14
    iget-boolean v0, p0, Lcom/cq/duel/core/TapTarget;->point:Z

    return v0
.end method

.method public scale(FF)Lcom/cq/duel/core/TapTarget;
    .locals 7

    .line 19
    new-instance v6, Lcom/cq/duel/core/TapTarget;

    iget v0, p0, Lcom/cq/duel/core/TapTarget;->left:F

    mul-float v1, v0, p1

    iget v0, p0, Lcom/cq/duel/core/TapTarget;->top:F

    mul-float v2, v0, p2

    iget v0, p0, Lcom/cq/duel/core/TapTarget;->right:F

    mul-float v3, v0, p1

    iget p1, p0, Lcom/cq/duel/core/TapTarget;->bottom:F

    mul-float v4, p1, p2

    iget-boolean v5, p0, Lcom/cq/duel/core/TapTarget;->point:Z

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/core/TapTarget;-><init>(FFFFZ)V

    return-object v6
.end method
