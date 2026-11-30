.class public final Lexample/quiz/CenteredCropCoordinates;
.super Ljava/lang/Object;
.source "CenteredCropCoordinates.java"

# interfaces
.implements Lexample/quiz/QuizIntegration$Coordinates;


# instance fields
.field private final height:D

.field private final imageHeight:D

.field private final imageWidth:D

.field private final left:D

.field private final screenHeight:D

.field private final screenLeft:D

.field private final screenTop:D

.field private final screenWidth:D

.field private final top:D

.field private final width:D


# direct methods
.method public constructor <init>(IIDDDD)V
    .locals 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    if-le p1, p2, :cond_0

    if-lez p2, :cond_0

    .line 12
    invoke-static {p3, p4}, Lexample/quiz/CenteredCropCoordinates;->finite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p5, p6}, Lexample/quiz/CenteredCropCoordinates;->finite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 13
    invoke-static {p7, p8}, Lexample/quiz/CenteredCropCoordinates;->finite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p9, p10}, Lexample/quiz/CenteredCropCoordinates;->finite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    cmpg-double v2, p7, v0

    if-lez v2, :cond_0

    cmpg-double v0, p9, v0

    if-lez v0, :cond_0

    .line 17
    int-to-double v0, p1

    iput-wide v0, p0, Lexample/quiz/CenteredCropCoordinates;->imageWidth:D

    .line 18
    int-to-double p1, p2

    iput-wide p1, p0, Lexample/quiz/CenteredCropCoordinates;->imageHeight:D

    .line 19
    iput-wide p3, p0, Lexample/quiz/CenteredCropCoordinates;->screenLeft:D

    .line 20
    iput-wide p5, p0, Lexample/quiz/CenteredCropCoordinates;->screenTop:D

    .line 21
    iput-wide p7, p0, Lexample/quiz/CenteredCropCoordinates;->screenWidth:D

    .line 22
    iput-wide p9, p0, Lexample/quiz/CenteredCropCoordinates;->screenHeight:D

    .line 23
    const-wide/high16 p3, 0x4030000000000000L    # 16.0

    mul-double p5, p1, p3

    const-wide/high16 p7, 0x4022000000000000L    # 9.0

    div-double/2addr p5, p7

    invoke-static {v0, v1, p5, p6}, Ljava/lang/Math;->min(DD)D

    move-result-wide p5

    iput-wide p5, p0, Lexample/quiz/CenteredCropCoordinates;->width:D

    .line 24
    iget-wide p5, p0, Lexample/quiz/CenteredCropCoordinates;->width:D

    mul-double/2addr p5, p7

    div-double/2addr p5, p3

    iput-wide p5, p0, Lexample/quiz/CenteredCropCoordinates;->height:D

    .line 25
    iget-wide p3, p0, Lexample/quiz/CenteredCropCoordinates;->width:D

    sub-double/2addr v0, p3

    const-wide/high16 p3, 0x4000000000000000L    # 2.0

    div-double/2addr v0, p3

    iput-wide v0, p0, Lexample/quiz/CenteredCropCoordinates;->left:D

    .line 26
    iget-wide p5, p0, Lexample/quiz/CenteredCropCoordinates;->height:D

    sub-double/2addr p1, p5

    div-double/2addr p1, p3

    iput-wide p1, p0, Lexample/quiz/CenteredCropCoordinates;->top:D

    .line 27
    return-void

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Valid landscape image and screen rectangle required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static finite(D)Z
    .locals 1

    .line 30
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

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
.method public screenX(I)F
    .locals 10

    .line 34
    iget-wide v0, p0, Lexample/quiz/CenteredCropCoordinates;->screenLeft:D

    iget-wide v2, p0, Lexample/quiz/CenteredCropCoordinates;->left:D

    int-to-double v4, p1

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    iget-wide v8, p0, Lexample/quiz/CenteredCropCoordinates;->width:D

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x4088000000000000L    # 768.0

    div-double/2addr v4, v8

    add-double/2addr v2, v4

    sub-double/2addr v2, v6

    iget-wide v4, p0, Lexample/quiz/CenteredCropCoordinates;->screenWidth:D

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lexample/quiz/CenteredCropCoordinates;->imageWidth:D

    div-double/2addr v2, v4

    add-double/2addr v0, v2

    double-to-float p1, v0

    return p1
.end method

.method public screenY(I)F
    .locals 10

    .line 39
    iget-wide v0, p0, Lexample/quiz/CenteredCropCoordinates;->screenTop:D

    iget-wide v2, p0, Lexample/quiz/CenteredCropCoordinates;->top:D

    int-to-double v4, p1

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    iget-wide v8, p0, Lexample/quiz/CenteredCropCoordinates;->height:D

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x407b000000000000L    # 432.0

    div-double/2addr v4, v8

    add-double/2addr v2, v4

    sub-double/2addr v2, v6

    iget-wide v4, p0, Lexample/quiz/CenteredCropCoordinates;->screenHeight:D

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lexample/quiz/CenteredCropCoordinates;->imageHeight:D

    div-double/2addr v2, v4

    add-double/2addr v0, v2

    double-to-float p1, v0

    return p1
.end method
