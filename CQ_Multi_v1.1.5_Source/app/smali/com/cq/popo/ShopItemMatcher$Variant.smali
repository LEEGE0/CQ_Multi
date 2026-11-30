.class final Lcom/cq/popo/ShopItemMatcher$Variant;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopItemMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Variant"
.end annotation


# instance fields
.field final anchors:[I

.field final colors:[I

.field final count:I

.field final edgeOtherX:[I

.field final edgeOtherY:[I

.field final edgeX:[I

.field final edgeY:[I

.field final height:I

.field final paletteOffsets:[I

.field final pattern:Lcom/cq/popo/ShopItemMatcher$Pattern;

.field final radii:[I

.field final sum:J

.field final values:[I

.field final variance:D

.field final width:I

.field final xs:[I

.field final ys:[I


# direct methods
.method constructor <init>(Lcom/cq/popo/ShopItemMatcher$Pattern;IIIII)V
    .locals 23

    .line 266
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 265
    const/4 v4, 0x6

    new-array v5, v4, [I

    iput-object v5, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->anchors:[I

    .line 267
    iput-object v1, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->pattern:Lcom/cq/popo/ShopItemMatcher$Pattern;

    .line 268
    const/4 v6, 0x1

    move/from16 v7, p4

    if-ne v7, v6, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 269
    :goto_0
    iput v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->width:I

    iput v3, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->height:I

    .line 270
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 271
    const/4 v11, 0x0

    :goto_1
    const/high16 v12, 0x3f000000    # 0.5f

    if-ge v11, v3, :cond_7

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v2, :cond_6

    .line 272
    int-to-float v14, v13

    add-float/2addr v14, v12

    iget-object v15, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v15, v15

    mul-float/2addr v15, v14

    int-to-float v4, v2

    div-float/2addr v15, v4

    int-to-float v5, v11

    add-float/2addr v5, v12

    iget-object v12, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v12, v12, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v12, v12

    mul-float/2addr v12, v5

    int-to-float v6, v3

    div-float/2addr v12, v6

    .line 273
    if-nez v7, :cond_2

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v15, v3

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v15, 0x38d1b717    # 1.0E-4f

    cmpg-float v3, v3, v15

    if-ltz v3, :cond_1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v12, v3

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v15

    if-gez v3, :cond_2

    :cond_1
    goto/16 :goto_5

    .line 274
    :cond_2
    iget-object v3, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    const/4 v12, 0x1

    sub-int/2addr v3, v12

    iget-object v12, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v12, v12, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v12, v12

    mul-float/2addr v12, v14

    div-float/2addr v12, v4

    const v15, -0x48d83a54    # -1.0E-5f

    add-float/2addr v12, v15

    float-to-int v12, v12

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 275
    iget-object v12, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v12, v12, Lcom/cq/popo/core/RgbImage;->height:I

    const/16 v16, 0x1

    add-int/lit8 v12, v12, -0x1

    iget-object v15, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v15, v15

    mul-float/2addr v15, v5

    div-float/2addr v15, v6

    const v17, -0x48d83a54    # -1.0E-5f

    add-float v15, v15, v17

    float-to-int v15, v15

    invoke-static {v12, v15}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 276
    iget-object v15, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v15, v15

    mul-float/2addr v14, v15

    div-float/2addr v14, v4

    const/high16 v15, 0x3f000000    # 0.5f

    sub-float/2addr v14, v15

    iget-object v15, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v15, v15

    mul-float/2addr v5, v15

    div-float/2addr v5, v6

    const/high16 v15, 0x3f000000    # 0.5f

    sub-float/2addr v5, v15

    .line 277
    if-eqz v7, :cond_3

    iget-object v15, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v15, v15

    div-float/2addr v15, v4

    iget-object v2, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v2, v2

    div-float/2addr v2, v6

    invoke-static {v1, v14, v5, v15, v2}, Lcom/cq/popo/ShopItemMatcher;->access$400(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)F

    move-result v2

    const/high16 v15, 0x3f400000    # 0.75f

    cmpl-float v2, v2, v15

    if-ltz v2, :cond_5

    goto :goto_3

    :cond_3
    iget-object v2, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    iget-object v15, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v15, v15, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v12

    add-int/2addr v15, v3

    aget-boolean v2, v2, v15

    if-eqz v2, :cond_5

    :goto_3
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    if-eqz v7, :cond_4

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v2, v2

    div-float/2addr v2, v4

    iget-object v3, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v3, v3

    div-float/2addr v3, v6

    invoke-static {v1, v14, v5, v2, v3}, Lcom/cq/popo/ShopItemMatcher;->access$500(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)I

    move-result v2

    goto :goto_4

    :cond_4
    iget-object v2, v2, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v4, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v4, v4, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v12, v4

    add-int/2addr v12, v3

    aget v2, v2, v12

    :goto_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    :cond_5
    :goto_5
    add-int/lit8 v13, v13, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x6

    const/4 v6, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    goto/16 :goto_2

    :cond_6
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x6

    const/4 v6, 0x1

    goto/16 :goto_1

    .line 279
    :cond_7
    const/16 v2, 0x50

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    iget v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->xs:[I

    iget v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->ys:[I

    iget v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->colors:[I

    iget v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    .line 280
    const-wide/16 v2, 0x0

    move-wide v4, v2

    const/4 v6, 0x0

    :goto_6
    iget v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v6, v7, :cond_8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v7

    mul-int/2addr v7, v6

    iget v11, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    div-int/2addr v7, v11

    iget-object v11, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->xs:[I

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    aput v12, v11, v6

    iget-object v11, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->ys:[I

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    aput v12, v11, v6

    iget-object v11, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->colors:[I

    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v11, v6

    iget-object v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    iget-object v11, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->colors:[I

    aget v11, v11, v6

    invoke-static {v11}, Lcom/cq/popo/ShopItemMatcher;->access$100(I)I

    move-result v11

    aput v11, v7, v6

    iget-object v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    aget v7, v7, v6

    int-to-long v11, v7

    add-long/2addr v2, v11

    iget-object v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    aget v7, v7, v6

    int-to-long v11, v7

    iget-object v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    aget v7, v7, v6

    int-to-long v13, v7

    mul-long/2addr v11, v13

    add-long/2addr v4, v11

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 281
    :cond_8
    iget-object v6, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    const-string v7, "buy_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    .line 282
    move/from16 v7, p5

    int-to-float v7, v7

    if-eqz v6, :cond_9

    const v11, 0x3f1eb852    # 0.62f

    goto :goto_7

    :cond_9
    const v11, 0x3f7ae148    # 0.98f

    :goto_7
    mul-float/2addr v11, v7

    float-to-int v11, v11

    if-eqz v6, :cond_a

    const/high16 v12, 0x3e800000    # 0.25f

    goto :goto_8

    :cond_a
    const v12, 0x3f08f5c3    # 0.535f

    :goto_8
    mul-float/2addr v7, v12

    float-to-int v7, v7

    sub-int/2addr v11, v7

    .line 283
    move/from16 v7, p6

    int-to-float v7, v7

    if-eqz v6, :cond_b

    const v12, 0x3f170a3d    # 0.59f

    goto :goto_9

    :cond_b
    const/high16 v12, 0x3f000000    # 0.5f

    :goto_9
    mul-float/2addr v12, v7

    float-to-int v12, v12

    if-eqz v6, :cond_c

    const v6, 0x3e947ae1    # 0.29f

    goto :goto_a

    :cond_c
    const v6, 0x3e666666    # 0.225f

    :goto_a
    mul-float/2addr v7, v6

    float-to-int v6, v7

    sub-int/2addr v12, v6

    .line 286
    iget v6, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v6, v6, [Ljava/lang/Integer;

    const/4 v7, 0x0

    :goto_b
    iget v13, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v7, v13, :cond_d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_d
    new-instance v7, Lcom/cq/popo/ShopItemMatcher$Variant$1;

    invoke-direct {v7, v0}, Lcom/cq/popo/ShopItemMatcher$Variant$1;-><init>(Lcom/cq/popo/ShopItemMatcher$Variant;)V

    invoke-static {v6, v7}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 287
    iget v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v7, v7, [I

    iput-object v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->paletteOffsets:[I

    iget v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    new-array v7, v7, [I

    iput-object v7, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->radii:[I

    .line 288
    const/4 v7, 0x0

    :goto_c
    iget v13, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v7, v13, :cond_10

    .line 289
    aget-object v13, v6, v7

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 290
    const/16 v14, 0x3e7

    const/4 v15, 0x0

    const/16 v17, 0x0

    :goto_d
    move-object/from16 p5, v6

    iget-object v6, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    array-length v6, v6

    if-ge v15, v6, :cond_f

    iget-object v6, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->colors:[I

    aget v6, v6, v13

    move-object/from16 v18, v10

    iget-object v10, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    aget v10, v10, v15

    invoke-static {v6, v10}, Lcom/cq/popo/ShopItemMatcher;->access$300(II)I

    move-result v6

    if-ge v6, v14, :cond_e

    move v14, v6

    move/from16 v17, v15

    :cond_e
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v6, p5

    move-object/from16 v10, v18

    goto :goto_d

    .line 291
    :cond_f
    move-object/from16 v18, v10

    iget-object v6, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->radii:[I

    aput v14, v6, v7

    iget-object v6, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->paletteOffsets:[I

    mul-int v17, v17, v11

    mul-int v17, v17, v12

    iget-object v10, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->ys:[I

    aget v10, v10, v13

    mul-int/2addr v10, v11

    add-int v17, v17, v10

    iget-object v10, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->xs:[I

    aget v10, v10, v13

    add-int v17, v17, v10

    aput v17, v6, v7

    .line 288
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v6, p5

    move-object/from16 v10, v18

    goto :goto_c

    .line 293
    :cond_10
    move-object/from16 v18, v10

    iput-wide v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->sum:J

    long-to-double v4, v4

    long-to-double v2, v2

    mul-double/2addr v2, v2

    iget v6, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-double v6, v6

    div-double/2addr v2, v6

    sub-double/2addr v4, v2

    iput-wide v4, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->variance:D

    .line 294
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 295
    const/4 v6, 0x0

    :goto_e
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_1b

    .line 296
    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move-object/from16 v11, v18

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 297
    const/4 v13, 0x1

    const/4 v14, 0x0

    :goto_f
    const/4 v15, 0x3

    if-gt v13, v15, :cond_1a

    if-nez v14, :cond_1a

    const/4 v15, 0x0

    :goto_10
    move-object/from16 v17, v8

    const/4 v8, 0x4

    if-ge v15, v8, :cond_19

    if-nez v14, :cond_19

    .line 298
    if-nez v15, :cond_11

    move v8, v13

    goto :goto_11

    :cond_11
    const/4 v8, 0x1

    if-ne v15, v8, :cond_12

    neg-int v8, v13

    goto :goto_11

    :cond_12
    const/4 v8, 0x0

    :goto_11
    add-int/2addr v8, v7

    move-object/from16 v18, v9

    const/4 v9, 0x2

    if-ne v15, v9, :cond_13

    move v9, v13

    goto :goto_12

    :cond_13
    const/4 v9, 0x3

    if-ne v15, v9, :cond_14

    neg-int v9, v13

    goto :goto_12

    :cond_14
    const/4 v9, 0x0

    :goto_12
    add-int/2addr v9, v10

    .line 299
    if-ltz v8, :cond_17

    if-ltz v9, :cond_17

    move-object/from16 p6, v11

    move/from16 v11, p2

    if-ge v8, v11, :cond_16

    move/from16 v19, v14

    move/from16 v14, p3

    if-lt v9, v14, :cond_15

    move/from16 v20, v6

    move/from16 v21, v13

    const/high16 v22, 0x3f000000    # 0.5f

    goto/16 :goto_14

    .line 300
    :cond_15
    iget-object v0, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v0, v0, Lcom/cq/popo/core/RgbImage;->width:I

    const/16 v16, 0x1

    add-int/lit8 v0, v0, -0x1

    move/from16 v20, v6

    int-to-float v6, v8

    const/high16 v21, 0x3f000000    # 0.5f

    add-float v6, v6, v21

    move/from16 v21, v13

    iget-object v13, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v13, v13, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v13, v13

    mul-float/2addr v6, v13

    int-to-float v13, v11

    div-float/2addr v6, v13

    const v13, 0x3727c5ac    # 1.0E-5f

    sub-float/2addr v6, v13

    float-to-int v6, v6

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v6, 0x0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v6, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->height:I

    const/16 v16, 0x1

    add-int/lit8 v6, v6, -0x1

    int-to-float v13, v9

    const/high16 v22, 0x3f000000    # 0.5f

    add-float v13, v13, v22

    iget-object v11, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v11, v11, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v11, v11

    mul-float/2addr v13, v11

    int-to-float v11, v14

    div-float/2addr v13, v11

    const v11, 0x3727c5ac    # 1.0E-5f

    sub-float/2addr v13, v11

    float-to-int v11, v13

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v11, 0x0

    invoke-static {v11, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 301
    iget-object v11, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    iget-object v13, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v13, v13, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v6

    add-int/2addr v13, v0

    aget-boolean v11, v11, v13

    if-nez v11, :cond_18

    iget-object v11, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget-object v11, v11, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v13, v1, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v13, v13, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v13

    add-int/2addr v6, v0

    aget v0, v11, v6

    invoke-static {v12, v0}, Lcom/cq/popo/ShopItemMatcher;->access$300(II)I

    move-result v0

    const/16 v6, 0x78

    if-le v0, v6, :cond_18

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v19, 0x1

    goto :goto_14

    .line 299
    :cond_16
    move/from16 v20, v6

    goto :goto_13

    :cond_17
    move/from16 v20, v6

    move-object/from16 p6, v11

    :goto_13
    move/from16 v21, v13

    move/from16 v19, v14

    const/high16 v22, 0x3f000000    # 0.5f

    move/from16 v14, p3

    .line 297
    :cond_18
    :goto_14
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move-object/from16 v11, p6

    move-object/from16 v8, v17

    move-object/from16 v9, v18

    move/from16 v14, v19

    move/from16 v6, v20

    move/from16 v13, v21

    goto/16 :goto_10

    :cond_19
    move/from16 v20, v6

    move-object/from16 v18, v9

    move-object/from16 p6, v11

    move/from16 v21, v13

    move/from16 v19, v14

    const/high16 v22, 0x3f000000    # 0.5f

    move/from16 v14, p3

    add-int/lit8 v13, v21, 0x1

    move-object/from16 v0, p0

    move-object/from16 v11, p6

    move-object/from16 v8, v17

    move-object/from16 v9, v18

    move/from16 v14, v19

    move/from16 v6, v20

    goto/16 :goto_f

    :cond_1a
    move/from16 v14, p3

    move/from16 v20, v6

    move-object/from16 v17, v8

    move-object/from16 v18, v9

    move-object/from16 p6, v11

    const/high16 v22, 0x3f000000    # 0.5f

    .line 295
    add-int/lit8 v6, v20, 0x1

    move-object/from16 v0, p0

    move-object/from16 v8, v17

    move-object/from16 v9, v18

    move-object/from16 v18, p6

    goto/16 :goto_e

    .line 304
    :cond_1b
    const/16 v0, 0x20

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v1, v0, [I

    move-object/from16 v6, p0

    iput-object v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    new-array v1, v0, [I

    iput-object v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeY:[I

    new-array v1, v0, [I

    iput-object v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeOtherX:[I

    new-array v1, v0, [I

    iput-object v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeOtherY:[I

    .line 305
    const/4 v1, 0x0

    :goto_15
    if-ge v1, v0, :cond_1c

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    mul-int/2addr v7, v1

    div-int/2addr v7, v0

    iget-object v8, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, v8, v1

    iget-object v8, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeY:[I

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, v8, v1

    iget-object v8, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeOtherX:[I

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, v8, v1

    iget-object v8, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeOtherY:[I

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v8, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 306
    :cond_1c
    const/4 v0, 0x0

    :goto_16
    const/4 v1, 0x6

    if-ge v0, v1, :cond_1e

    iget-object v2, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->anchors:[I

    iget v3, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-nez v3, :cond_1d

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto :goto_17

    :cond_1d
    iget v3, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    mul-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x5

    :goto_17
    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 307
    :cond_1e
    const/4 v4, 0x1

    iget v0, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-lez v0, :cond_21

    const/4 v0, 0x0

    :goto_18
    iget v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v4, v1, :cond_20

    iget-object v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    aget v1, v1, v4

    iget-object v2, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    aget v2, v2, v0

    if-le v1, v2, :cond_1f

    move v0, v4

    :cond_1f
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_20
    iget-object v1, v6, Lcom/cq/popo/ShopItemMatcher$Variant;->anchors:[I

    const/4 v2, 0x0

    aput v0, v1, v2

    .line 308
    :cond_21
    return-void
.end method
