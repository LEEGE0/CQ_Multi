.class public final Lcom/cq/popo/QuizSnapshot$Recognition;
.super Ljava/lang/Object;
.source "QuizSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/QuizSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Recognition"
.end annotation


# instance fields
.field private final session:Lcom/cq/popo/QuizCaptureSession;

.field private final vision:Lkr/cq/common/quiz/QuizVision;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lkr/cq/common/quiz/QuizVision;

    invoke-direct {v0}, Lkr/cq/common/quiz/QuizVision;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/QuizSnapshot$Recognition;->vision:Lkr/cq/common/quiz/QuizVision;

    .line 35
    new-instance v0, Lcom/cq/popo/QuizCaptureSession;

    iget-object v1, p0, Lcom/cq/popo/QuizSnapshot$Recognition;->vision:Lkr/cq/common/quiz/QuizVision;

    invoke-direct {v0, v1}, Lcom/cq/popo/QuizCaptureSession;-><init>(Lkr/cq/common/quiz/QuizVision;)V

    iput-object v0, p0, Lcom/cq/popo/QuizSnapshot$Recognition;->session:Lcom/cq/popo/QuizCaptureSession;

    return-void
.end method

.method static synthetic access$100(Lcom/cq/popo/QuizSnapshot$Recognition;)Lcom/cq/popo/QuizCaptureSession;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/cq/popo/QuizSnapshot$Recognition;->session:Lcom/cq/popo/QuizCaptureSession;

    return-object p0
.end method


# virtual methods
.method public capture(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;JLcom/cq/popo/QuizCaptureSession$Token;)Lcom/cq/popo/QuizSnapshot;
    .locals 16

    .line 46
    move-object/from16 v5, p2

    move-object/from16 v0, p3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    .line 47
    if-le v14, v15, :cond_1

    if-lez v15, :cond_1

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 49
    invoke-static {v14, v15}, Ljava/lang/Math;->multiplyExact(II)I

    move-result v1

    new-array v1, v1, [I

    .line 50
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object/from16 v6, p1

    move-object v7, v1

    move v9, v14

    move v12, v14

    move v13, v15

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 51
    if-eqz v0, :cond_0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 52
    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    int-to-double v2, v2

    int-to-double v6, v14

    mul-double/2addr v2, v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-double v8, v4

    div-double/2addr v2, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 53
    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v8, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v8

    int-to-double v8, v4

    mul-double/2addr v8, v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-double v6, v4

    div-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v4, v6

    invoke-static {v14, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 54
    iget v6, v0, Landroid/graphics/Rect;->top:I

    iget v7, v5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v6, v7

    int-to-double v6, v6

    int-to-double v8, v15

    mul-double/2addr v6, v8

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->height()I

    move-result v10

    int-to-double v10, v10

    div-double/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 55
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v6, v5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v6

    int-to-double v6, v0

    mul-double/2addr v6, v8

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-double v8, v0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v0, v6

    invoke-static {v15, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 56
    if-le v4, v2, :cond_0

    if-le v0, v3, :cond_0

    .line 57
    nop

    :goto_0
    if-ge v3, v0, :cond_0

    mul-int v6, v3, v14

    add-int v7, v6, v2

    add-int/2addr v6, v4

    const/high16 v8, -0x1000000

    invoke-static {v1, v7, v6, v8}, Ljava/util/Arrays;->fill([IIII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 59
    :cond_0
    invoke-static {v1, v14, v15}, Lkr/cq/common/quiz/Frame;->normalize([III)Lkr/cq/common/quiz/Frame;

    move-result-object v0

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sub-long v1, v1, p4

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    const-wide/16 v6, 0x1c2

    sub-long/2addr v6, v1

    .line 62
    const-wide/16 v1, 0xfa

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    mul-long/2addr v1, v3

    .line 63
    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/cq/popo/QuizSnapshot$Recognition;->session:Lcom/cq/popo/QuizCaptureSession;

    iget v6, v5, Landroid/graphics/Rect;->left:I

    iget v7, v5, Landroid/graphics/Rect;->top:I

    iget v8, v5, Landroid/graphics/Rect;->right:I

    iget v9, v5, Landroid/graphics/Rect;->bottom:I

    move v10, v14

    move v11, v15

    filled-new-array/range {v6 .. v11}, [I

    move-result-object v11

    move-object v6, v4

    move-object/from16 v7, p6

    move-object v8, v0

    move-wide v9, v1

    invoke-virtual/range {v6 .. v11}, Lcom/cq/popo/QuizCaptureSession;->inspect(Lcom/cq/popo/QuizCaptureSession$Token;Lkr/cq/common/quiz/Frame;J[I)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v2

    .line 65
    new-instance v10, Lcom/cq/popo/QuizSnapshot;

    const/4 v9, 0x0

    move-object v0, v10

    move-object/from16 v1, p0

    move-wide/from16 v3, p4

    move-object/from16 v5, p2

    move v6, v14

    move v7, v15

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v9}, Lcom/cq/popo/QuizSnapshot;-><init>(Lcom/cq/popo/QuizSnapshot$Recognition;Lkr/cq/common/quiz/QuizVision$Observation;JLandroid/graphics/Rect;IILcom/cq/popo/QuizCaptureSession$Token;Lcom/cq/popo/QuizSnapshot$1;)V

    return-object v10

    .line 48
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "landscape viewport required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public captureToken(ILandroid/graphics/Rect;Landroid/graphics/Rect;)Lcom/cq/popo/QuizCaptureSession$Token;
    .locals 9

    .line 37
    iget-object v0, p0, Lcom/cq/popo/QuizSnapshot$Recognition;->session:Lcom/cq/popo/QuizCaptureSession;

    iget v1, p2, Landroid/graphics/Rect;->left:I

    iget v2, p2, Landroid/graphics/Rect;->top:I

    iget v3, p2, Landroid/graphics/Rect;->right:I

    iget v4, p2, Landroid/graphics/Rect;->bottom:I

    .line 38
    const/4 p2, 0x0

    if-nez p3, :cond_0

    move v5, p2

    goto :goto_0

    :cond_0
    iget v5, p3, Landroid/graphics/Rect;->left:I

    :goto_0
    if-nez p3, :cond_1

    move v6, p2

    goto :goto_1

    :cond_1
    iget v6, p3, Landroid/graphics/Rect;->top:I

    .line 39
    :goto_1
    if-nez p3, :cond_2

    move v7, p2

    goto :goto_2

    :cond_2
    iget v7, p3, Landroid/graphics/Rect;->right:I

    :goto_2
    if-nez p3, :cond_3

    goto :goto_3

    :cond_3
    iget p2, p3, Landroid/graphics/Rect;->bottom:I

    :goto_3
    move v8, p2

    filled-new-array/range {v1 .. v8}, [I

    move-result-object p2

    .line 37
    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/QuizCaptureSession;->capture(I[I)Lcom/cq/popo/QuizCaptureSession$Token;

    move-result-object p1

    return-object p1
.end method

.method public resetRecognition()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/cq/popo/QuizSnapshot$Recognition;->session:Lcom/cq/popo/QuizCaptureSession;

    invoke-virtual {v0}, Lcom/cq/popo/QuizCaptureSession;->reset()V

    return-void
.end method
