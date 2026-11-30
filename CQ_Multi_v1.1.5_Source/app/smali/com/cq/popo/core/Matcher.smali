.class public final Lcom/cq/popo/core/Matcher;
.super Ljava/lang/Object;
.source "Matcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/core/Matcher$Match;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static find(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/RgbImage;IIIIF)Lcom/cq/popo/core/Matcher$Match;
    .locals 16

    .line 10
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    move/from16 v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move/from16 v4, p3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v5, v0, Lcom/cq/popo/core/RgbImage;->width:I

    move/from16 v6, p4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v6, v1, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v5, v6

    iget v6, v0, Lcom/cq/popo/core/RgbImage;->height:I

    move/from16 v7, p5

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v7, v1, Lcom/cq/popo/core/RgbImage;->height:I

    sub-int/2addr v6, v7

    .line 11
    const/4 v7, 0x0

    if-lt v5, v3, :cond_e

    if-ge v6, v4, :cond_0

    goto/16 :goto_9

    .line 13
    :cond_0
    iget v8, v1, Lcom/cq/popo/core/RgbImage;->width:I

    iget v9, v1, Lcom/cq/popo/core/RgbImage;->height:I

    mul-int/2addr v8, v9

    .line 14
    new-array v9, v8, [I

    .line 15
    move v10, v2

    move v11, v10

    :goto_0
    iget v12, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-lt v10, v12, :cond_b

    .line 20
    const/16 v10, 0xa

    if-ge v11, v10, :cond_2

    move v10, v2

    :goto_1
    if-lt v10, v8, :cond_1

    move v12, v8

    goto :goto_2

    :cond_1
    aput v10, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    move v12, v11

    .line 21
    :goto_2
    const/16 v8, 0x60

    invoke-static {v8, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    new-array v14, v13, [I

    new-array v15, v13, [I

    .line 22
    nop

    :goto_3
    if-lt v2, v13, :cond_a

    .line 23
    nop

    .line 25
    nop

    .line 26
    const/4 v2, -0x1

    move v8, v2

    move v9, v8

    move v10, v4

    move/from16 v2, p6

    :goto_4
    if-le v10, v6, :cond_7

    .line 30
    if-gez v8, :cond_3

    return-object v7

    .line 31
    :cond_3
    nop

    .line 32
    add-int/lit8 v7, v9, -0x1

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v11, v4

    move v4, v8

    move v7, v9

    :goto_5
    add-int/lit8 v10, v9, 0x1

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-le v11, v10, :cond_4

    .line 36
    new-instance v0, Lcom/cq/popo/core/Matcher$Match;

    iget v3, v1, Lcom/cq/popo/core/RgbImage;->width:I

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->height:I

    move-object/from16 p0, v0

    move/from16 p1, v4

    move/from16 p2, v7

    move/from16 p3, v3

    move/from16 p4, v1

    move/from16 p5, v2

    invoke-direct/range {p0 .. p5}, Lcom/cq/popo/core/Matcher$Match;-><init>(IIIIF)V

    return-object v0

    .line 32
    :cond_4
    add-int/lit8 v10, v8, -0x1

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    :goto_6
    add-int/lit8 v12, v8, 0x1

    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-le v10, v12, :cond_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 33
    :cond_5
    iget-object v12, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v13, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v11

    add-int/2addr v13, v10

    invoke-static {v12, v13, v14, v15, v2}, Lcom/cq/popo/core/Matcher;->score([II[I[IF)F

    move-result v12

    .line 34
    cmpl-float v13, v12, v2

    if-ltz v13, :cond_6

    move v4, v10

    move v7, v11

    move v2, v12

    .line 32
    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 26
    :cond_7
    move v11, v3

    :goto_7
    if-le v11, v5, :cond_8

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 27
    :cond_8
    iget-object v12, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v13, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v10

    add-int/2addr v13, v11

    invoke-static {v12, v13, v14, v15, v2}, Lcom/cq/popo/core/Matcher;->score([II[I[IF)F

    move-result v12

    .line 28
    cmpl-float v13, v12, v2

    if-ltz v13, :cond_9

    move v9, v10

    move v8, v11

    move v2, v12

    .line 26
    :cond_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    .line 22
    :cond_a
    mul-int/lit8 v8, v2, 0x25

    rem-int/2addr v8, v12

    mul-int v10, v12, v2

    div-int/2addr v10, v13

    add-int/2addr v8, v10

    rem-int/2addr v8, v12

    aget v8, v9, v8

    iget v10, v1, Lcom/cq/popo/core/RgbImage;->width:I

    div-int v10, v8, v10

    iget v11, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v10, v11

    iget v11, v1, Lcom/cq/popo/core/RgbImage;->width:I

    rem-int v11, v8, v11

    add-int/2addr v10, v11

    aput v10, v14, v2

    iget-object v10, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v8, v10, v8

    aput v8, v15, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3

    .line 15
    :cond_b
    move v12, v2

    :goto_8
    iget v13, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-lt v12, v13, :cond_c

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 16
    :cond_c
    iget-object v13, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v14, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v14, v10

    add-int/2addr v14, v12

    aget v13, v13, v14

    .line 17
    shr-int/lit8 v14, v13, 0x10

    and-int/lit16 v14, v14, 0xff

    shr-int/lit8 v15, v13, 0x8

    and-int/lit16 v15, v15, 0xff

    and-int/lit16 v13, v13, 0xff

    .line 18
    invoke-static {v15, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/16 v14, 0x6e

    if-le v13, v14, :cond_d

    add-int/lit8 v13, v11, 0x1

    iget v14, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v14, v10

    add-int/2addr v14, v12

    aput v14, v9, v11

    move v11, v13

    .line 15
    :cond_d
    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 11
    :cond_e
    :goto_9
    return-object v7
.end method

.method private static score([II[I[IF)F
    .locals 8

    .line 39
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p4, v0, p4

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p4, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr p4, v1

    array-length v1, p2

    int-to-float v1, v1

    mul-float/2addr p4, v1

    float-to-int p4, p4

    .line 40
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p2

    if-lt v1, v3, :cond_0

    .line 45
    int-to-float p0, v2

    array-length p1, p2

    int-to-float p1, p1

    const p2, 0x443f4000    # 765.0f

    mul-float/2addr p1, p2

    div-float/2addr p0, p1

    sub-float/2addr v0, p0

    return v0

    .line 41
    :cond_0
    aget v3, p2, v1

    add-int/2addr v3, p1

    aget v3, p0, v3

    aget v4, p3, v1

    .line 42
    shr-int/lit8 v5, v3, 0x10

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v6, v4, 0x10

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    shr-int/lit8 v6, v3, 0x8

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v4, 0x8

    and-int/lit16 v7, v7, 0xff

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    add-int/2addr v5, v6

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/2addr v5, v3

    add-int/2addr v2, v5

    .line 43
    if-le v2, p4, :cond_1

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 40
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
