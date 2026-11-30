.class public final Lcom/cq/popo/PaneOcclusion;
.super Ljava/lang/Object;
.source "PaneOcclusion.java"


# instance fields
.field private final blocked:Landroid/graphics/Region;

.field private final content:Landroid/graphics/Rect;

.field private final visible:Z


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "Ljava/util/List<",
            "Landroid/graphics/Region;",
            ">;)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    if-nez p1, :cond_0

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    .line 18
    new-instance p1, Landroid/graphics/Region;

    invoke-direct {p1}, Landroid/graphics/Region;-><init>()V

    .line 20
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    if-eqz p2, :cond_4

    .line 21
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Region;

    .line 22
    if-eqz v0, :cond_2

    .line 24
    invoke-virtual {v0}, Landroid/graphics/Region;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 25
    :cond_1
    new-instance v1, Landroid/graphics/Region;

    invoke-direct {v1, v0}, Landroid/graphics/Region;-><init>(Landroid/graphics/Region;)V

    iget-object v0, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    sget-object v2, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Region;->op(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    .line 26
    sget-object v0, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Region;->op(Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z

    .line 27
    goto :goto_1

    .line 22
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "missing cover region"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 28
    :cond_3
    new-instance p2, Landroid/graphics/Region;

    iget-object v0, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    invoke-direct {p2, v0}, Landroid/graphics/Region;-><init>(Landroid/graphics/Rect;)V

    .line 29
    sget-object v0, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Region;->op(Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z

    move-result p2

    .line 33
    goto :goto_2

    .line 20
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "missing occlusion geometry"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :catch_0
    move-exception p1

    .line 32
    new-instance p1, Landroid/graphics/Region;

    iget-object p2, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    invoke-direct {p1, p2}, Landroid/graphics/Region;-><init>(Landroid/graphics/Rect;)V

    const/4 p2, 0x0

    .line 34
    :goto_2
    iput-object p1, p0, Lcom/cq/popo/PaneOcclusion;->blocked:Landroid/graphics/Region;

    iput-boolean p2, p0, Lcom/cq/popo/PaneOcclusion;->visible:Z

    .line 35
    return-void
.end method

.method private static finite(F)Z
    .locals 1

    .line 80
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


# virtual methods
.method public allows(Landroid/graphics/Path;)Z
    .locals 13

    .line 57
    iget-boolean v0, p0, Lcom/cq/popo/PaneOcclusion;->visible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 59
    :cond_0
    :try_start_0
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0, p1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    invoke-virtual {v0}, Landroid/graphics/Path;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 60
    :cond_1
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 61
    iget v3, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v3}, Lcom/cq/popo/PaneOcclusion;->finite(F)Z

    move-result v3

    if-eqz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v3}, Lcom/cq/popo/PaneOcclusion;->finite(F)Z

    move-result v3

    if-eqz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v3}, Lcom/cq/popo/PaneOcclusion;->finite(F)Z

    move-result v3

    if-eqz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3}, Lcom/cq/popo/PaneOcclusion;->finite(F)Z

    move-result v3

    if-eqz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget v4, p1, Landroid/graphics/RectF;->right:F

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->top:F

    iget v4, p1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-gez v3, :cond_7

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v4, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_2

    goto/16 :goto_2

    .line 67
    :cond_2
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3, v0}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v3, v0, v0}, Landroid/graphics/Path;->offset(FF)V

    .line 68
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 69
    iget v3, v4, Landroid/graphics/RectF;->left:F

    iget v5, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v0

    cmpl-float v3, v3, v5

    if-nez v3, :cond_6

    iget v3, v4, Landroid/graphics/RectF;->top:F

    iget v5, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v0

    cmpl-float v3, v3, v5

    if-nez v3, :cond_6

    iget v3, v4, Landroid/graphics/RectF;->right:F

    iget v5, p1, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v0

    cmpl-float v3, v3, v5

    if-nez v3, :cond_6

    iget v3, v4, Landroid/graphics/RectF;->bottom:F

    iget v4, p1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, v0

    cmpl-float v0, v3, v4

    if-eqz v0, :cond_3

    goto :goto_1

    .line 71
    :cond_3
    iget v0, p1, Landroid/graphics/RectF;->left:F

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    iget v0, p1, Landroid/graphics/RectF;->top:F

    float-to-double v7, v0

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    sub-double/2addr v7, v5

    .line 72
    iget v0, p1, Landroid/graphics/RectF;->right:F

    float-to-double v9, v0

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    add-double/2addr v9, v5

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-double v11, p1

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    add-double/2addr v11, v5

    .line 73
    const-wide/high16 v5, -0x3e20000000000000L    # -2.147483648E9

    cmpg-double p1, v3, v5

    if-ltz p1, :cond_5

    cmpg-double p1, v7, v5

    if-ltz p1, :cond_5

    const-wide v5, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double p1, v9, v5

    if-gtz p1, :cond_5

    cmpl-double p1, v11, v5

    if-lez p1, :cond_4

    goto :goto_0

    .line 74
    :cond_4
    new-instance p1, Landroid/graphics/Rect;

    double-to-int v0, v3

    double-to-int v3, v7

    double-to-int v4, v9

    double-to-int v5, v11

    invoke-direct {p1, v0, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 75
    new-instance v0, Landroid/graphics/Region;

    iget-object v3, p0, Lcom/cq/popo/PaneOcclusion;->blocked:Landroid/graphics/Region;

    invoke-direct {v0, v3}, Landroid/graphics/Region;-><init>(Landroid/graphics/Region;)V

    .line 76
    sget-object v3, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    invoke-virtual {v0, p1, v3}, Landroid/graphics/Region;->op(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/2addr p1, v2

    return p1

    .line 73
    :cond_5
    :goto_0
    return v1

    .line 70
    :cond_6
    :goto_1
    return v1

    .line 64
    :cond_7
    :goto_2
    return v1

    .line 77
    :catch_0
    move-exception p1

    return v1

    .line 57
    :cond_8
    :goto_3
    return v1
.end method

.method public hasVisibleContent()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/cq/popo/PaneOcclusion;->visible:Z

    return v0
.end method

.method public mask()Landroid/graphics/Region;
    .locals 2

    .line 41
    :try_start_0
    new-instance v0, Landroid/graphics/Region;

    iget-object v1, p0, Lcom/cq/popo/PaneOcclusion;->blocked:Landroid/graphics/Region;

    invoke-direct {v0, v1}, Landroid/graphics/Region;-><init>(Landroid/graphics/Region;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 42
    :catch_0
    move-exception v0

    new-instance v0, Landroid/graphics/Region;

    iget-object v1, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Region;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public sameMask(Lcom/cq/popo/PaneOcclusion;)Z
    .locals 3

    .line 46
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    iget-object v2, p1, Lcom/cq/popo/PaneOcclusion;->content:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/PaneOcclusion;->blocked:Landroid/graphics/Region;

    iget-object p1, p1, Lcom/cq/popo/PaneOcclusion;->blocked:Landroid/graphics/Region;

    invoke-virtual {v1, p1}, Landroid/graphics/Region;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 48
    :catch_0
    move-exception p1

    return v0

    .line 46
    :cond_1
    :goto_0
    return v0
.end method
