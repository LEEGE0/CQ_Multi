.class final Lcom/cq/popo/ChallengeStageAdapter$View;
.super Ljava/lang/Object;
.source "ChallengeStageAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ChallengeStageAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "View"
.end annotation


# instance fields
.field final image:Lcom/cq/popo/core/RgbImage;

.field final left:F

.field final sourceHeight:F

.field final width:F


# direct methods
.method constructor <init>(Lcom/cq/popo/core/RgbImage;II)V
    .locals 18

    .line 192
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    int-to-float v3, v2

    iput v3, v0, Lcom/cq/popo/ChallengeStageAdapter$View;->left:F

    sub-int v4, p3, v2

    int-to-float v4, v4

    iput v4, v0, Lcom/cq/popo/ChallengeStageAdapter$View;->width:F

    iget v4, v1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v4, v4

    iput v4, v0, Lcom/cq/popo/ChallengeStageAdapter$View;->sourceHeight:F

    const v4, 0x42900

    new-array v4, v4, [I

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0x163

    const/16 v8, 0x300

    if-ge v6, v7, :cond_2

    move v7, v5

    :goto_1
    if-ge v7, v8, :cond_1

    .line 193
    int-to-float v9, v7

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    iget v11, v0, Lcom/cq/popo/ChallengeStageAdapter$View;->width:F

    mul-float/2addr v9, v11

    const/high16 v11, 0x44400000    # 768.0f

    div-float/2addr v9, v11

    add-float/2addr v9, v3

    sub-float/2addr v9, v10

    int-to-float v11, v6

    add-float/2addr v11, v10

    iget v12, v1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v12, v12

    mul-float/2addr v11, v12

    const v12, 0x43b18000    # 355.0f

    div-float/2addr v11, v12

    sub-float/2addr v11, v10

    .line 194
    add-int/lit8 v10, p3, -0x1

    float-to-double v12, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v12, v12

    invoke-static {v10, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v2, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    add-int/lit8 v13, v12, 0x1

    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    iget v13, v1, Lcom/cq/popo/core/RgbImage;->height:I

    add-int/lit8 v13, v13, -0x1

    float-to-double v14, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v14, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v5, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    iget v14, v1, Lcom/cq/popo/core/RgbImage;->height:I

    add-int/lit8 v14, v14, -0x1

    add-int/lit8 v15, v13, 0x1

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    int-to-float v15, v12

    sub-float/2addr v9, v15

    const/4 v15, 0x0

    invoke-static {v15, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    int-to-float v5, v13

    sub-float/2addr v11, v5

    invoke-static {v15, v11}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 195
    const/high16 v11, -0x1000000

    const/4 v15, 0x0

    :goto_2
    const/16 v8, 0x10

    if-gt v15, v8, :cond_0

    iget-object v8, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v2, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v2, v13

    add-int/2addr v2, v12

    aget v2, v8, v2

    shr-int/2addr v2, v15

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v16, v8, v9

    mul-float v2, v2, v16

    iget-object v8, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    move/from16 v17, v3

    iget v3, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v3, v13

    add-int/2addr v3, v10

    aget v3, v8, v3

    shr-int/2addr v3, v15

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    iget-object v3, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v8, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v8, v14

    add-int/2addr v8, v12

    aget v3, v3, v8

    shr-int/2addr v3, v15

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float v3, v3, v16

    iget-object v8, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    move/from16 v16, v12

    iget v12, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v12, v14

    add-int/2addr v12, v10

    aget v8, v8, v12

    shr-int/2addr v8, v15

    and-int/lit16 v8, v8, 0xff

    int-to-float v8, v8

    mul-float/2addr v8, v9

    add-float/2addr v3, v8

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v5

    mul-float/2addr v2, v8

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/2addr v2, v15

    or-int/2addr v11, v2

    add-int/lit8 v15, v15, 0x8

    move/from16 v2, p2

    move/from16 v12, v16

    move/from16 v3, v17

    const/16 v8, 0x300

    goto :goto_2

    :cond_0
    move/from16 v17, v3

    mul-int/lit16 v2, v6, 0x300

    add-int/2addr v2, v7

    aput v11, v4, v2

    .line 192
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, p2

    const/4 v5, 0x0

    const/16 v8, 0x300

    goto/16 :goto_1

    :cond_1
    move/from16 v17, v3

    add-int/lit8 v6, v6, 0x1

    move/from16 v2, p2

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 196
    :cond_2
    new-instance v1, Lcom/cq/popo/core/RgbImage;

    const/16 v2, 0x300

    invoke-direct {v1, v2, v7, v4}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    iput-object v1, v0, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    return-void
.end method


# virtual methods
.method x(F)F
    .locals 2

    .line 197
    iget v0, p0, Lcom/cq/popo/ChallengeStageAdapter$View;->left:F

    iget v1, p0, Lcom/cq/popo/ChallengeStageAdapter$View;->width:F

    mul-float/2addr p1, v1

    const/high16 v1, 0x44400000    # 768.0f

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method y(F)F
    .locals 1

    .line 197
    iget v0, p0, Lcom/cq/popo/ChallengeStageAdapter$View;->sourceHeight:F

    mul-float/2addr p1, v0

    const v0, 0x43b18000    # 355.0f

    div-float/2addr p1, v0

    return p1
.end method
