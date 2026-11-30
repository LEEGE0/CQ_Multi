.class final Lcom/cq/popo/MultiGestureBroker$Track;
.super Ljava/lang/Object;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiGestureBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Track"
.end annotation


# instance fields
.field final canonical:Landroid/graphics/Path;

.field continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

.field delay:J

.field final duration:J

.field final measure:Landroid/graphics/PathMeasure;

.field final pathLength:F

.field progress:J

.field final screen:Landroid/graphics/Path;

.field final start:J

.field x:F

.field y:F


# direct methods
.method constructor <init>(Landroid/accessibilityservice/GestureDescription$StrokeDescription;Lcom/cq/popo/PaneGeometry;)V
    .locals 6

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 343
    new-instance v0, Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;->getPath()Landroid/graphics/Path;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Track;->canonical:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Track;->canonical:Landroid/graphics/Path;

    invoke-virtual {p2, v0}, Lcom/cq/popo/PaneGeometry;->canonicalToScreen(Landroid/graphics/Path;)Landroid/graphics/Path;

    move-result-object p2

    iput-object p2, p0, Lcom/cq/popo/MultiGestureBroker$Track;->screen:Landroid/graphics/Path;

    new-instance p2, Landroid/graphics/PathMeasure;

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Track;->screen:Landroid/graphics/Path;

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    iput-object p2, p0, Lcom/cq/popo/MultiGestureBroker$Track;->measure:Landroid/graphics/PathMeasure;

    iget-object p2, p0, Lcom/cq/popo/MultiGestureBroker$Track;->measure:Landroid/graphics/PathMeasure;

    invoke-virtual {p2}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p2

    iput p2, p0, Lcom/cq/popo/MultiGestureBroker$Track;->pathLength:F

    .line 344
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;->getStartTime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/cq/popo/MultiGestureBroker$Track;->start:J

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;->getDuration()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    iget-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->start:J

    iput-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->delay:J

    .line 345
    iget-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->start:J

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-ltz p1, :cond_0

    iget-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    cmp-long p1, p1, v2

    if-lez p1, :cond_0

    iget-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->start:J

    const-wide v2, 0x7fffffffffffffffL

    iget-wide v4, p0, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    sub-long/2addr v2, v4

    cmp-long p1, p1, v2

    if-gtz p1, :cond_0

    .line 346
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iget-object p2, p0, Lcom/cq/popo/MultiGestureBroker$Track;->screen:Landroid/graphics/Path;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    iget p2, p1, Landroid/graphics/RectF;->left:F

    iget p1, p1, Landroid/graphics/RectF;->top:F

    const/4 v2, 0x2

    new-array v2, v2, [F

    aput p2, v2, v1

    aput p1, v2, v0

    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->measure:Landroid/graphics/PathMeasure;

    const/4 p2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, p2, v2, v3}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    aget p1, v2, v1

    iput p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    aget p1, v2, v0

    iput p1, p0, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    .line 347
    return-void

    .line 345
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "stroke timing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
