.class public final Lcom/cq/popo/PaneGeometry;
.super Ljava/lang/Object;
.source "PaneGeometry.java"


# static fields
.field public static final CANONICAL_HEIGHT:I = 0x21c

.field public static final CANONICAL_WIDTH:I = 0x492

.field public static final CONTENT_LEFT:I = 0x69

.field public static final CONTENT_RIGHT:I = 0x429


# instance fields
.field private final content:Landroid/graphics/Rect;

.field private final scaleX:F

.field private final scaleY:F

.field private final window:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;)V
    .locals 11

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 41
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/cq/popo/PaneGeometry;->window:Landroid/graphics/Rect;

    .line 42
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 43
    int-to-long v2, v0

    const-wide/16 v4, 0x9

    mul-long/2addr v2, v4

    int-to-long v6, v1

    const-wide/16 v8, 0x10

    mul-long/2addr v6, v8

    cmp-long v10, v2, v6

    if-lez v10, :cond_0

    div-long/2addr v6, v4

    long-to-int v0, v6

    goto :goto_0

    .line 44
    :cond_0
    div-long/2addr v2, v8

    long-to-int v1, v2

    .line 45
    :goto_0
    if-lez v0, :cond_1

    if-lez v1, :cond_1

    .line 46
    iget v2, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    .line 47
    iget v3, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    sub-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr v3, p1

    .line 48
    new-instance p1, Landroid/graphics/Rect;

    add-int v4, v2, v0

    add-int v5, v3, v1

    invoke-direct {p1, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    .line 49
    int-to-float p1, v0

    const/high16 v0, 0x44700000    # 960.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/cq/popo/PaneGeometry;->scaleX:F

    int-to-float p1, v1

    const/high16 v0, 0x44070000    # 540.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/cq/popo/PaneGeometry;->scaleY:F

    .line 50
    return-void

    .line 45
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "pane is too small"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 40
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "empty pane bounds"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 7

    .line 17
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 18
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 19
    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->left:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget v2, p1, Landroid/graphics/Rect;->top:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 20
    iget v2, p0, Landroid/graphics/Rect;->right:I

    iget v3, p1, Landroid/graphics/Rect;->right:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v3, p0, Landroid/graphics/Rect;->bottom:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 21
    int-to-long v3, v2

    int-to-long v5, v0

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x2

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    if-le p1, v1, :cond_0

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1, v2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 23
    :cond_0
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object p1

    .line 17
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "empty window bounds"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 3

    .line 31
    invoke-static {p0, p1}, Lcom/cq/popo/PaneGeometry;->applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    .line 32
    if-nez p2, :cond_0

    return-object p0

    .line 33
    :cond_0
    iget p1, p0, Landroid/graphics/Rect;->left:I

    iget v0, p2, Landroid/graphics/Rect;->left:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Landroid/graphics/Rect;->top:I

    iget v1, p2, Landroid/graphics/Rect;->top:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 34
    iget v1, p0, Landroid/graphics/Rect;->right:I

    iget v2, p2, Landroid/graphics/Rect;->right:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 35
    if-le v1, p1, :cond_2

    if-gt p0, v0, :cond_1

    goto :goto_0

    .line 36
    :cond_1
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2, p1, v0, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p2

    .line 35
    :cond_2
    :goto_0
    new-instance p0, Landroid/graphics/Rect;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1, p1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method private static finite(F)Z
    .locals 1

    .line 78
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
.method public canonicalToScreen(Landroid/graphics/Path;)Landroid/graphics/Path;
    .locals 2

    .line 67
    if-eqz p1, :cond_0

    .line 68
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {p0}, Lcom/cq/popo/PaneGeometry;->canonicalToScreenMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    return-object v0

    .line 67
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null path"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public canonicalToScreenMatrix()Landroid/graphics/Matrix;
    .locals 7

    .line 62
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 63
    iget v1, p0, Lcom/cq/popo/PaneGeometry;->scaleX:F

    iget-object v2, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const/high16 v3, 0x42d20000    # 105.0f

    iget v4, p0, Lcom/cq/popo/PaneGeometry;->scaleX:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    iget v3, p0, Lcom/cq/popo/PaneGeometry;->scaleY:F

    iget-object v4, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    const/16 v5, 0x9

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v1, v5, v6

    const/4 v1, 0x1

    const/4 v6, 0x0

    aput v6, v5, v1

    const/4 v1, 0x2

    aput v2, v5, v1

    const/4 v1, 0x3

    aput v6, v5, v1

    const/4 v1, 0x4

    aput v3, v5, v1

    const/4 v1, 0x5

    aput v4, v5, v1

    const/4 v1, 0x6

    aput v6, v5, v1

    const/4 v1, 0x7

    aput v6, v5, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v2, 0x8

    aput v1, v5, v2

    invoke-virtual {v0, v5}, Landroid/graphics/Matrix;->setValues([F)V

    .line 64
    return-object v0
.end method

.method public canonicalToScreenX(F)F
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    const/high16 v1, 0x42d20000    # 105.0f

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/cq/popo/PaneGeometry;->scaleX:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method public canonicalToScreenY(F)F
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/cq/popo/PaneGeometry;->scaleY:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method public canonicalX(F)F
    .locals 0

    .line 59
    invoke-virtual {p0, p1}, Lcom/cq/popo/PaneGeometry;->screenToCanonicalX(F)F

    move-result p1

    return p1
.end method

.method public canonicalY(F)F
    .locals 0

    .line 60
    invoke-virtual {p0, p1}, Lcom/cq/popo/PaneGeometry;->screenToCanonicalY(F)F

    move-result p1

    return p1
.end method

.method public containsCanonicalPath(Landroid/graphics/Path;)Z
    .locals 4

    .line 72
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 73
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 74
    iget p1, v1, Landroid/graphics/RectF;->left:F

    invoke-static {p1}, Lcom/cq/popo/PaneGeometry;->finite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->top:F

    invoke-static {p1}, Lcom/cq/popo/PaneGeometry;->finite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->right:F

    invoke-static {p1}, Lcom/cq/popo/PaneGeometry;->finite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-static {p1}, Lcom/cq/popo/PaneGeometry;->finite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x42d20000    # 105.0f

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->right:F

    const v3, 0x44852000    # 1065.0f

    cmpg-float p1, p1, v3

    if-gez p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x0

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_1

    iget p1, v1, Landroid/graphics/RectF;->bottom:F

    const/high16 v1, 0x44070000    # 540.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_1

    move v0, v2

    :cond_1
    return v0
.end method

.method public contentBounds()Landroid/graphics/Rect;
    .locals 2

    .line 52
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 79
    instance-of v0, p1, Lcom/cq/popo/PaneGeometry;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PaneGeometry;->window:Landroid/graphics/Rect;

    check-cast p1, Lcom/cq/popo/PaneGeometry;

    iget-object p1, p1, Lcom/cq/popo/PaneGeometry;->window:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/cq/popo/PaneGeometry;->window:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->hashCode()I

    move-result v0

    return v0
.end method

.method public screenToCanonicalX(F)F
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/cq/popo/PaneGeometry;->scaleX:F

    div-float/2addr p1, v0

    const/high16 v0, 0x42d20000    # 105.0f

    add-float/2addr p1, v0

    return p1
.end method

.method public screenToCanonicalY(F)F
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/cq/popo/PaneGeometry;->content:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/cq/popo/PaneGeometry;->scaleY:F

    div-float/2addr p1, v0

    return p1
.end method

.method public screenX(F)F
    .locals 0

    .line 57
    invoke-virtual {p0, p1}, Lcom/cq/popo/PaneGeometry;->canonicalToScreenX(F)F

    move-result p1

    return p1
.end method

.method public screenY(F)F
    .locals 0

    .line 58
    invoke-virtual {p0, p1}, Lcom/cq/popo/PaneGeometry;->canonicalToScreenY(F)F

    move-result p1

    return p1
.end method

.method public windowBounds()Landroid/graphics/Rect;
    .locals 2

    .line 51
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/cq/popo/PaneGeometry;->window:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method
