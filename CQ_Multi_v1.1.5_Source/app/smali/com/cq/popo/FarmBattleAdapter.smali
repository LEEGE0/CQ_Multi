.class public final Lcom/cq/popo/FarmBattleAdapter;
.super Ljava/lang/Object;
.source "FarmBattleAdapter.java"


# instance fields
.field private final close:Lcom/cq/popo/core/RgbImage;


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "close"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/popo/core/RgbImage;

    iput-object p1, p0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    return-void
.end method

.method private static battleHud(Lcom/cq/popo/core/RgbImage;)Z
    .locals 9

    .line 24
    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    const/16 v1, 0x40

    const/4 v2, 0x0

    if-lt v0, v1, :cond_8

    iget v0, p0, Lcom/cq/popo/core/RgbImage;->height:I

    const/16 v1, 0x20

    if-ge v0, v1, :cond_0

    goto/16 :goto_3

    .line 25
    :cond_0
    const/16 v7, 0x2f

    const/4 v8, 0x0

    const/16 v4, 0x3fa

    const/4 v5, 0x7

    const/16 v6, 0x421

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/cq/popo/FarmBattleAdapter;->ratio(Lcom/cq/popo/core/RgbImage;IIIII)F

    move-result v0

    const v1, 0x3e99999a    # 0.3f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_7

    const/16 v7, 0x22

    const/4 v8, 0x1

    const/16 v4, 0x405

    const/16 v5, 0x10

    const/16 v6, 0x40b

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/cq/popo/FarmBattleAdapter;->ratio(Lcom/cq/popo/core/RgbImage;IIIII)F

    move-result v0

    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_7

    const/16 v7, 0x22

    const/4 v8, 0x1

    const/16 v4, 0x40f

    const/16 v5, 0x10

    const/16 v6, 0x415

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/cq/popo/FarmBattleAdapter;->ratio(Lcom/cq/popo/core/RgbImage;IIIII)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    goto :goto_2

    .line 26
    :cond_1
    const/16 v7, 0x213

    const/4 v8, 0x2

    const/16 v4, 0x71

    const/16 v5, 0x1c2

    const/16 v6, 0xae

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/cq/popo/FarmBattleAdapter;->ratio(Lcom/cq/popo/core/RgbImage;IIIII)F

    move-result v0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_6

    const/16 v7, 0x213

    const/4 v8, 0x1

    const/16 v4, 0x71

    const/16 v5, 0x1c2

    const/16 v6, 0xae

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/cq/popo/FarmBattleAdapter;->ratio(Lcom/cq/popo/core/RgbImage;IIIII)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    goto :goto_1

    .line 27
    :cond_2
    move v0, v2

    move v1, v0

    :goto_0
    const/16 v3, 0x8

    if-ge v0, v3, :cond_4

    mul-int/lit8 v3, v0, 0x61

    add-int/lit16 v4, v3, 0x121

    add-int/lit16 v3, v3, 0x176

    const/16 v5, 0x218

    const/16 v6, 0x1c2

    invoke-static {p0, v4, v6, v3, v5}, Lcom/cq/popo/FarmBattleAdapter;->skillRing(Lcom/cq/popo/core/RgbImage;IIII)F

    move-result v3

    const v4, 0x3e4ccccd    # 0.2f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3

    add-int/lit8 v1, v1, 0x1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 28
    :cond_4
    const/4 p0, 0x6

    if-lt v1, p0, :cond_5

    const/4 v2, 0x1

    :cond_5
    return v2

    .line 26
    :cond_6
    :goto_1
    return v2

    .line 25
    :cond_7
    :goto_2
    return v2

    .line 24
    :cond_8
    :goto_3
    return v2
.end method

.method private static bottom(ILcom/cq/popo/core/RgbImage;)I
    .locals 0

    .line 33
    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    mul-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x21b

    div-int/lit16 p0, p0, 0x21c

    return p0
.end method

.method private static color(II)Z
    .locals 6

    .line 40
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 41
    const/16 v2, 0x6e

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez p1, :cond_1

    const/16 p1, 0xb4

    if-le v0, p1, :cond_0

    const/16 p1, 0x37

    if-le v1, p1, :cond_0

    const/16 p1, 0xaa

    if-ge v1, p1, :cond_0

    if-ge p0, v2, :cond_0

    move v3, v4

    :cond_0
    return v3

    .line 42
    :cond_1
    if-ne p1, v4, :cond_3

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v2, 0xc3

    if-le p1, v2, :cond_2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int/2addr p1, p0

    const/16 p0, 0x41

    if-ge p1, p0, :cond_2

    move v3, v4

    :cond_2
    return v3

    .line 43
    :cond_3
    const/4 v5, 0x2

    if-ne p1, v5, :cond_5

    if-le v1, v2, :cond_4

    sub-int p1, v1, v0

    const/16 v0, 0x14

    if-le p1, v0, :cond_4

    sub-int/2addr v1, p0

    const/16 p0, 0x8

    if-le v1, p0, :cond_4

    move v3, v4

    :cond_4
    return v3

    .line 44
    :cond_5
    const/16 p1, 0x96

    if-le v0, p1, :cond_6

    const/16 p1, 0x4b

    if-le v1, p1, :cond_6

    sub-int/2addr v0, p0

    const/16 p1, 0x32

    if-le v0, p1, :cond_6

    sub-int/2addr v1, p0

    const/16 p0, 0x19

    if-le v1, p0, :cond_6

    move v3, v4

    :cond_6
    return v3
.end method

.method private static difference(II)I
    .locals 3

    .line 57
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private genuineClose(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Point;)Z
    .locals 23

    .line 59
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    if-eqz v3, :cond_9

    if-nez v2, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_5

    .line 60
    :cond_0
    const/4 v3, 0x3

    new-array v5, v3, [F

    fill-array-data v5, :array_0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_8

    aget v7, v5, v6

    .line 61
    iget-object v8, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v8, v8, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v8, v8

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget-object v9, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v9, v9, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v9, v9

    mul-float/2addr v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v9, v2, Lcom/cq/popo/core/Observation$Point;->x:F

    int-to-float v10, v8

    const/high16 v11, 0x40000000    # 2.0f

    div-float v12, v10, v11

    sub-float/2addr v9, v12

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget v12, v2, Lcom/cq/popo/core/Observation$Point;->y:F

    int-to-float v13, v7

    div-float v11, v13, v11

    sub-float/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 62
    if-ltz v9, :cond_6

    if-ltz v11, :cond_6

    add-int v12, v9, v8

    iget v14, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-gt v12, v14, :cond_6

    add-int v12, v11, v7

    iget v14, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-le v12, v14, :cond_1

    move-object/from16 v16, v5

    move/from16 v17, v6

    goto/16 :goto_4

    .line 63
    :cond_1
    nop

    .line 64
    move-object/from16 v16, v5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1
    move/from16 v17, v6

    iget-object v6, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v12, v6, :cond_5

    const/4 v6, 0x0

    :goto_2
    move/from16 v18, v5

    iget-object v5, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v5, v5, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v6, v5, :cond_4

    .line 65
    iget-object v5, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget-object v5, v5, Lcom/cq/popo/core/RgbImage;->pixels:[I

    move/from16 v19, v15

    iget-object v15, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v12

    add-int/2addr v15, v6

    aget v5, v5, v15

    add-int/lit8 v15, v8, -0x1

    move/from16 v20, v8

    int-to-float v8, v6

    const/high16 v21, 0x3f000000    # 0.5f

    add-float v8, v8, v21

    mul-float/2addr v8, v10

    move/from16 v22, v10

    iget-object v10, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v10, v10, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v10, v10

    div-float/2addr v8, v10

    float-to-int v8, v8

    invoke-static {v15, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int/2addr v8, v9

    add-int/lit8 v10, v7, -0x1

    int-to-float v15, v12

    add-float v15, v15, v21

    mul-float/2addr v15, v13

    move/from16 v21, v7

    iget-object v7, v0, Lcom/cq/popo/FarmBattleAdapter;->close:Lcom/cq/popo/core/RgbImage;

    iget v7, v7, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v7, v7

    div-float/2addr v15, v7

    float-to-int v7, v15

    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/2addr v7, v11

    .line 66
    iget-object v10, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v15, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v7, v15

    add-int/2addr v7, v8

    aget v7, v10, v7

    .line 67
    invoke-static {v5}, Lcom/cq/popo/FarmBattleAdapter;->ink(I)Z

    move-result v8

    if-eqz v8, :cond_3

    add-int/lit8 v14, v14, 0x1

    invoke-static {v7}, Lcom/cq/popo/FarmBattleAdapter;->ink(I)Z

    move-result v8

    if-eqz v8, :cond_2

    add-int/lit8 v3, v3, 0x1

    :cond_2
    invoke-static {v5, v7}, Lcom/cq/popo/FarmBattleAdapter;->difference(II)I

    move-result v5

    add-int/2addr v4, v5

    invoke-static {v7}, Lcom/cq/popo/FarmBattleAdapter;->luma(I)I

    move-result v5

    add-int/2addr v2, v5

    move/from16 v5, v18

    move/from16 v15, v19

    goto :goto_3

    .line 68
    :cond_3
    add-int/lit8 v15, v19, 0x1

    invoke-static {v7}, Lcom/cq/popo/FarmBattleAdapter;->luma(I)I

    move-result v5

    add-int v5, v18, v5

    .line 64
    :goto_3
    add-int/lit8 v6, v6, 0x1

    move/from16 v8, v20

    move/from16 v7, v21

    move/from16 v10, v22

    goto :goto_2

    :cond_4
    move/from16 v21, v7

    move/from16 v20, v8

    move/from16 v22, v10

    move/from16 v19, v15

    add-int/lit8 v12, v12, 0x1

    move/from16 v6, v17

    move/from16 v5, v18

    goto/16 :goto_1

    .line 70
    :cond_5
    if-lez v14, :cond_7

    if-lez v15, :cond_7

    int-to-float v3, v3

    int-to-float v6, v14

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v7, v6

    cmpl-float v3, v3, v7

    if-ltz v3, :cond_7

    mul-int/lit8 v14, v14, 0x3

    mul-int/lit8 v14, v14, 0x23

    if-gt v4, v14, :cond_7

    int-to-float v2, v2

    div-float/2addr v2, v6

    int-to-float v3, v5

    int-to-float v4, v15

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x41c80000    # 25.0f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_7

    const/4 v0, 0x1

    return v0

    .line 62
    :cond_6
    move-object/from16 v16, v5

    move/from16 v17, v6

    .line 60
    :cond_7
    :goto_4
    add-int/lit8 v6, v17, 0x1

    move-object/from16 v2, p2

    move-object/from16 v5, v16

    const/4 v3, 0x3

    goto/16 :goto_0

    .line 72
    :cond_8
    const/4 v0, 0x0

    return v0

    .line 59
    :cond_9
    const/4 v0, 0x0

    :goto_5
    return v0

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f8ccccd    # 1.1f
    .end array-data
.end method

.method private static ink(I)Z
    .locals 3

    .line 55
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    const/16 v2, 0x6e

    if-le v0, v2, :cond_0

    const/16 v2, 0x4b

    if-le v1, v2, :cond_0

    sub-int/2addr v0, v1

    const/16 v2, 0xa

    if-le v0, v2, :cond_0

    sub-int/2addr v1, p0

    const/16 p0, 0x14

    if-le v1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static left(ILcom/cq/popo/core/RgbImage;)I
    .locals 0

    .line 30
    iget p1, p1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr p0, p1

    div-int/lit16 p0, p0, 0x492

    return p0
.end method

.method private static luma(I)I
    .locals 2

    .line 56
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x4d

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    mul-int/lit16 v1, v1, 0x96

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    mul-int/lit8 p0, p0, 0x1d

    add-int/2addr v0, p0

    shr-int/lit8 p0, v0, 0x8

    return p0
.end method

.method private static ratio(Lcom/cq/popo/core/RgbImage;IIIII)F
    .locals 5

    .line 35
    nop

    .line 36
    invoke-static {p2, p0}, Lcom/cq/popo/FarmBattleAdapter;->top(ILcom/cq/popo/core/RgbImage;)I

    move-result p2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-static {p4, p0}, Lcom/cq/popo/FarmBattleAdapter;->bottom(ILcom/cq/popo/core/RgbImage;)I

    move-result v2

    if-ge p2, v2, :cond_2

    invoke-static {p1, p0}, Lcom/cq/popo/FarmBattleAdapter;->left(ILcom/cq/popo/core/RgbImage;)I

    move-result v2

    :goto_1
    invoke-static {p3, p0}, Lcom/cq/popo/FarmBattleAdapter;->right(ILcom/cq/popo/core/RgbImage;)I

    move-result v3

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v4, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v4, p2

    add-int/2addr v4, v2

    aget v3, v3, v4

    invoke-static {v3, p5}, Lcom/cq/popo/FarmBattleAdapter;->color(II)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 37
    :cond_2
    if-nez v0, :cond_3

    const/4 p0, 0x0

    goto :goto_2

    :cond_3
    int-to-float p0, v1

    int-to-float p1, v0

    div-float/2addr p0, p1

    :goto_2
    return p0
.end method

.method private static right(ILcom/cq/popo/core/RgbImage;)I
    .locals 0

    .line 32
    iget p1, p1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x491

    div-int/lit16 p0, p0, 0x492

    return p0
.end method

.method private static skillRing(Lcom/cq/popo/core/RgbImage;IIII)F
    .locals 7

    .line 47
    nop

    .line 48
    invoke-static {p2, p0}, Lcom/cq/popo/FarmBattleAdapter;->top(ILcom/cq/popo/core/RgbImage;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-static {p4, p0}, Lcom/cq/popo/FarmBattleAdapter;->bottom(ILcom/cq/popo/core/RgbImage;)I

    move-result v3

    if-ge v0, v3, :cond_3

    invoke-static {p1, p0}, Lcom/cq/popo/FarmBattleAdapter;->left(ILcom/cq/popo/core/RgbImage;)I

    move-result v3

    :goto_1
    invoke-static {p3, p0}, Lcom/cq/popo/FarmBattleAdapter;->right(ILcom/cq/popo/core/RgbImage;)I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 49
    int-to-float v4, v3

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    const v6, 0x44924000    # 1170.0f

    mul-float/2addr v4, v6

    iget v6, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v6, v6

    div-float/2addr v4, v6

    int-to-float v6, v0

    add-float/2addr v6, v5

    const/high16 v5, 0x44070000    # 540.0f

    mul-float/2addr v6, v5

    iget v5, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v5, v5

    div-float/2addr v6, v5

    .line 50
    add-int/lit8 v5, p1, 0x5

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_0

    add-int/lit8 v5, p3, -0x5

    int-to-float v5, v5

    cmpg-float v4, v4, v5

    if-gez v4, :cond_0

    add-int/lit8 v4, p2, 0x5

    int-to-float v4, v4

    cmpl-float v4, v6, v4

    if-ltz v4, :cond_0

    add-int/lit8 v4, p4, -0x5

    int-to-float v4, v4

    cmpg-float v4, v6, v4

    if-gez v4, :cond_0

    goto :goto_2

    .line 51
    :cond_0
    iget-object v4, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v5, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, v0

    add-int/2addr v5, v3

    aget v4, v4, v5

    const/4 v5, 0x3

    invoke-static {v4, v5}, Lcom/cq/popo/FarmBattleAdapter;->color(II)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 48
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 53
    :cond_3
    if-nez v1, :cond_4

    const/4 p0, 0x0

    goto :goto_3

    :cond_4
    int-to-float p0, v2

    int-to-float p1, v1

    div-float/2addr p0, p1

    :goto_3
    return p0
.end method

.method private static top(ILcom/cq/popo/core/RgbImage;)I
    .locals 0

    .line 31
    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    mul-int/2addr p0, p1

    div-int/lit16 p0, p0, 0x21c

    return p0
.end method


# virtual methods
.method public refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;
    .locals 2

    .line 14
    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_0

    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 15
    :cond_0
    invoke-static {p1}, Lcom/cq/popo/FarmBattleAdapter;->battleHud(Lcom/cq/popo/core/RgbImage;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p2

    .line 18
    :cond_1
    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_2

    const-string v0, "close"

    invoke-virtual {p2, v0}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/cq/popo/FarmBattleAdapter;->genuineClose(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Point;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p2

    .line 19
    :cond_2
    new-instance p2, Lcom/cq/popo/core/Observation;

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->COMBAT:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p2, v0}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    .line 20
    iget v0, p1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v0, v0

    iput v0, p2, Lcom/cq/popo/core/Observation;->width:F

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float p1, p1

    iput p1, p2, Lcom/cq/popo/core/Observation;->height:F

    return-object p2

    .line 14
    :cond_3
    :goto_0
    return-object p2
.end method
