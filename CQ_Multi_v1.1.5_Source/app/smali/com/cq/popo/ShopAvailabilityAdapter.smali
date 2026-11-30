.class public final Lcom/cq/popo/ShopAvailabilityAdapter;
.super Ljava/lang/Object;
.source "ShopAvailabilityAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/ShopAvailabilityAdapter$Variant;
    }
.end annotation


# static fields
.field private static final GLYPH:[Ljava/lang/String;

.field private static prepared:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopAvailabilityAdapter$Variant;",
            ">;"
        }
    .end annotation
.end field

.field private static preparedHeight:I

.field private static preparedWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 17
    const-string v22, ".....            ........... .    . ..........          ................................................."

    const-string v23, "........................................................................................................."

    const-string v0, "........................................................................................................."

    const-string v1, "........................................................................................................."

    const-string v2, ".....            .......... ......  #.......  ....... # ................ ##............... ## ..........."

    const-string v3, ".... ############ ....##########.. ##..... ##### .... ##.....   ........ ## ...  ######  . ## ..........."

    const-string v4, ".... ############ ....########## . ##.....####### ... ##.... ## ........ ## ... ######## . ## ..........."

    const-string v5, "....   ###  ###   ....   ####   .. ##.... ##   ### .. ##.... ## ........ ## ... ######## . ## ..........."

    const-string v6, "....   ##   ###  ......   ###.. #####....### .. ###.. ##.... ## ........ ## ... ##       . ## ..........."

    const-string v7, "....   ##   ###   ...... #### .######... ## ....###.. ## ... ## ........ ## ... ## ....... ##  .........."

    const-string v8, "... ############# ......######    ### ...###....###.. ## ... ## ........ ## ... ## ....... ##### ........"

    const-string v9, "... ############# .... #### #### . ##.... ###  ### .. ## ... ## ........ ## ... ## ....... ##### ........"

    const-string v10, "..     # ##   #    .. ####   ### . ##.....####### ... ## ... ## ........ ## ... ## ....... ###   ........"

    const-string v11, ". ################# . ##  ..   # . ##.....  #### ....### ... ## .......  ## ... ## ......  ##    ........"

    const-string v12, ". ################# ..         #   # .......    ..... ## ... ##      ##  ## ... ###     ## ## ..........."

    const-string v13, ".        ###        ... . ###########........   ..... ## ... ##########  ## ... ########## ## ..........."

    const-string v14, "..       ####      ......  ##########........## ..... ## ... #########   ## ... ########   ## ..........."

    const-string v15, ".... ############ .......         ### .......###     ### ...             ## ....           ## ..........."

    const-string v16, ".... ############........ ########### .......########### ....     ...... ## ........ ..... ## ..........."

    const-string v17, ".... ###      ### ....... ########### .......########### ............... ## .............. ## ....    ..."

    const-string v18, ".... ###      ###........ ###         .......###     ### ............... ## .............. ## .... ## ..."

    const-string v19, ".... ############........ ########### .......########### ............... ## .............. ## .... ## ..."

    const-string v20, ".... ############........ ########### .......########### ...............    ..............    .... #  ..."

    const-string v21, "....  #      #   ........    ######   .......            ................  ................   ....    ..."

    filled-new-array/range {v0 .. v23}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/ShopAvailabilityAdapter;->GLYPH:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .line 15
    sget-object v0, Lcom/cq/popo/ShopAvailabilityAdapter;->GLYPH:[Ljava/lang/String;

    return-object v0
.end method

.method private static correlation(JJJJJ)F
    .locals 6

    .line 114
    const-wide/16 v0, 0x8

    cmp-long v0, p6, v0

    const/high16 v1, -0x40800000    # -1.0f

    if-gez v0, :cond_0

    return v1

    .line 115
    :cond_0
    long-to-double p2, p2

    long-to-double p0, p0

    mul-double v2, p0, p0

    long-to-double p6, p6

    div-double/2addr v2, p6

    sub-double/2addr p2, v2

    long-to-double p8, p8

    mul-double v2, p8, p8

    div-double/2addr v2, p6

    sub-double v2, p6, v2

    .line 116
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    cmpg-double v0, p2, v4

    if-ltz v0, :cond_2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_1

    goto :goto_0

    .line 117
    :cond_1
    long-to-double p4, p4

    mul-double/2addr p0, p8

    div-double/2addr p0, p6

    sub-double/2addr p4, p0

    neg-double p0, p4

    mul-double/2addr p2, v2

    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    div-double/2addr p0, p2

    double-to-float p0, p0

    return p0

    .line 116
    :cond_2
    :goto_0
    return v1
.end method

.method public static filter(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;
    .locals 5

    .line 52
    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    iget-object v0, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_4

    iget-object v0, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 53
    :cond_0
    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    iget v1, p0, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-static {v0, v1}, Lcom/cq/popo/ShopAvailabilityAdapter;->variants(II)Ljava/util/List;

    move-result-object v0

    .line 54
    iget-object v1, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 55
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/core/Observation$Product;

    .line 56
    const-string v3, "ticket"

    iget-object v4, v2, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "key"

    iget-object v4, v2, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    invoke-static {p0, v2, v0}, Lcom/cq/popo/ShopAvailabilityAdapter;->soldOut(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Product;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 57
    :cond_2
    goto :goto_0

    .line 58
    :cond_3
    return-object p1

    .line 52
    :cond_4
    :goto_1
    return-object p1
.end method

.method private static luma(I)I
    .locals 2

    .line 119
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

.method private static matches(Lcom/cq/popo/core/RgbImage;IILcom/cq/popo/ShopAvailabilityAdapter$Variant;)Z
    .locals 42

    .line 91
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 92
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    iget-object v5, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->anchor:[I

    array-length v5, v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_2

    .line 93
    iget-object v5, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->anchor:[I

    aget v5, v5, v3

    iget-object v7, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v8, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ys:[I

    aget v8, v8, v5

    add-int v8, p2, v8

    iget v9, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v8, v9

    add-int v8, v8, p1

    iget-object v9, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->xs:[I

    aget v9, v9, v5

    add-int/2addr v8, v9

    aget v7, v7, v8

    invoke-static {v7}, Lcom/cq/popo/ShopAvailabilityAdapter;->luma(I)I

    move-result v7

    .line 94
    iget-object v8, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ink:[Z

    aget-boolean v5, v8, v5

    if-eqz v5, :cond_0

    const/16 v5, 0x89

    if-le v7, v5, :cond_1

    goto :goto_1

    :cond_0
    const/16 v5, 0x7a

    if-ge v7, v5, :cond_1

    :goto_1
    add-int/lit8 v4, v4, 0x1

    if-le v4, v6, :cond_1

    return v2

    .line 92
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 96
    :cond_2
    const/4 v3, 0x5

    new-array v4, v3, [J

    new-array v5, v3, [J

    new-array v7, v3, [J

    new-array v8, v3, [J

    new-array v9, v3, [J

    .line 97
    nop

    .line 98
    move v12, v2

    move v13, v12

    move v14, v13

    const-wide/16 v2, 0x0

    const-wide/16 v10, 0x0

    :goto_2
    iget-object v6, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->xs:[I

    array-length v6, v6

    if-ge v12, v6, :cond_5

    .line 99
    iget-object v6, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v15, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ys:[I

    aget v15, v15, v12

    add-int v15, p2, v15

    move/from16 v16, v14

    iget v14, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v14

    add-int v15, v15, p1

    iget-object v14, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->xs:[I

    aget v14, v14, v12

    add-int/2addr v15, v14

    aget v6, v6, v15

    invoke-static {v6}, Lcom/cq/popo/ShopAvailabilityAdapter;->luma(I)I

    move-result v6

    iget-object v14, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->buckets:[I

    aget v14, v14, v12

    iget-object v15, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ink:[Z

    aget-boolean v15, v15, v12

    if-eqz v15, :cond_3

    const/4 v15, 0x1

    goto :goto_3

    :cond_3
    const/4 v15, -0x1

    .line 100
    :goto_3
    aget-wide v17, v4, v14

    move-wide/from16 v19, v2

    int-to-long v2, v6

    add-long v17, v17, v2

    aput-wide v17, v4, v14

    aget-wide v17, v5, v14

    mul-long v21, v2, v2

    add-long v17, v17, v21

    aput-wide v17, v5, v14

    aget-wide v17, v7, v14

    move-object/from16 v21, v5

    int-to-long v5, v15

    mul-long v22, v2, v5

    add-long v17, v17, v22

    aput-wide v17, v7, v14

    aget-wide v17, v8, v14

    const-wide/16 v22, 0x1

    add-long v17, v17, v22

    aput-wide v17, v8, v14

    aget-wide v17, v9, v14

    add-long v17, v17, v5

    aput-wide v17, v9, v14

    .line 101
    iget-object v5, v1, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ink:[Z

    aget-boolean v5, v5, v12

    if-eqz v5, :cond_4

    add-long/2addr v10, v2

    add-int/lit8 v13, v13, 0x1

    move/from16 v14, v16

    move-wide/from16 v2, v19

    goto :goto_4

    :cond_4
    add-long v2, v19, v2

    add-int/lit8 v14, v16, 0x1

    .line 98
    :goto_4
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, v21

    const/4 v6, 0x1

    goto :goto_2

    .line 103
    :cond_5
    move-wide/from16 v19, v2

    move-object/from16 v21, v5

    move/from16 v16, v14

    if-eqz v13, :cond_a

    if-eqz v16, :cond_a

    long-to-float v0, v10

    int-to-float v1, v13

    div-float/2addr v0, v1

    const/high16 v1, 0x42fa0000    # 125.0f

    cmpl-float v1, v0, v1

    if-gtz v1, :cond_a

    move-wide/from16 v2, v19

    long-to-float v1, v2

    move/from16 v14, v16

    int-to-float v2, v14

    div-float/2addr v1, v2

    const/high16 v2, 0x43020000    # 130.0f

    cmpg-float v2, v1, v2

    if-ltz v2, :cond_a

    const/high16 v2, 0x43520000    # 210.0f

    cmpl-float v2, v1, v2

    if-gtz v2, :cond_a

    sub-float/2addr v1, v0

    const/high16 v0, 0x420c0000    # 35.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_6

    goto :goto_7

    .line 104
    :cond_6
    nop

    .line 107
    const/4 v0, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    :goto_5
    const/4 v1, 0x5

    if-ge v0, v1, :cond_8

    .line 108
    aget-wide v32, v4, v0

    aget-wide v34, v21, v0

    aget-wide v36, v7, v0

    aget-wide v38, v8, v0

    aget-wide v40, v9, v0

    invoke-static/range {v32 .. v41}, Lcom/cq/popo/ShopAvailabilityAdapter;->correlation(JJJJJ)F

    move-result v2

    const v3, 0x3f3ae148    # 0.73f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_7

    const/4 v0, 0x0

    return v0

    .line 109
    :cond_7
    aget-wide v2, v4, v0

    add-long v22, v22, v2

    aget-wide v2, v21, v0

    add-long v24, v24, v2

    aget-wide v2, v7, v0

    add-long v26, v26, v2

    aget-wide v2, v8, v0

    add-long v28, v28, v2

    aget-wide v2, v9, v0

    add-long v30, v30, v2

    .line 107
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 111
    :cond_8
    invoke-static/range {v22 .. v31}, Lcom/cq/popo/ShopAvailabilityAdapter;->correlation(JJJJJ)F

    move-result v0

    const v1, 0x3f5c28f6    # 0.86f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_9

    const/4 v2, 0x1

    goto :goto_6

    :cond_9
    const/4 v2, 0x0

    :goto_6
    return v2

    .line 103
    :cond_a
    :goto_7
    const/4 v0, 0x0

    return v0
.end method

.method private static soldOut(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Product;Ljava/util/List;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/core/RgbImage;",
            "Lcom/cq/popo/core/Observation$Product;",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopAvailabilityAdapter$Variant;",
            ">;)Z"
        }
    .end annotation

    .line 75
    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v0, v0

    const/high16 v1, 0x44400000    # 768.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v1, v1

    const v2, 0x43b18000    # 355.0f

    div-float/2addr v1, v2

    .line 78
    iget v2, p1, Lcom/cq/popo/core/Observation$Product;->x:F

    iget v3, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v3, v3

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    const/4 v3, 0x0

    if-lez v2, :cond_5

    iget v2, p1, Lcom/cq/popo/core/Observation$Product;->x:F

    iget v4, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v4, v4

    const v5, 0x3f75c28f    # 0.96f

    mul-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-gez v2, :cond_5

    iget v2, p1, Lcom/cq/popo/core/Observation$Product;->y:F

    iget v4, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v4, v4

    const v5, 0x3e9eb852    # 0.31f

    mul-float/2addr v4, v5

    cmpg-float v2, v2, v4

    if-ltz v2, :cond_5

    iget v2, p1, Lcom/cq/popo/core/Observation$Product;->y:F

    iget v4, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v4, v4

    const v5, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_0

    goto/16 :goto_3

    .line 79
    :cond_0
    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v0, v2

    .line 80
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;

    .line 81
    iget v4, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v4, v4

    const v5, 0x3f08f5c3    # 0.535f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    iget v5, p1, Lcom/cq/popo/core/Observation$Product;->x:F

    sub-float/2addr v5, v0

    iget v6, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->width:I

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 82
    iget v5, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v5, v5

    const v6, 0x3f7ae148    # 0.98f

    mul-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    iget v6, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->width:I

    sub-int/2addr v5, v6

    iget v6, p1, Lcom/cq/popo/core/Observation$Product;->x:F

    add-float/2addr v6, v0

    iget v8, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->width:I

    int-to-float v8, v8

    div-float/2addr v8, v7

    sub-float/2addr v6, v8

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v6, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 83
    iget v6, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v6, v6

    const v8, 0x3ec7ae14    # 0.39f

    mul-float/2addr v6, v8

    iget v8, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->height:I

    int-to-float v8, v8

    div-float/2addr v8, v7

    sub-float/2addr v6, v8

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v6, v8

    iget v8, p1, Lcom/cq/popo/core/Observation$Product;->y:F

    const/high16 v9, 0x41700000    # 15.0f

    mul-float/2addr v9, v1

    sub-float/2addr v8, v9

    iget v9, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->height:I

    int-to-float v9, v9

    div-float/2addr v9, v7

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 84
    iget v8, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v8, v8

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v8, v9

    iget v9, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->height:I

    int-to-float v9, v9

    div-float/2addr v9, v7

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v8, v8

    iget v9, p1, Lcom/cq/popo/core/Observation$Product;->y:F

    const/high16 v10, 0x41f80000    # 31.0f

    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    iget v10, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->height:I

    int-to-float v10, v10

    div-float/2addr v10, v7

    sub-float/2addr v9, v10

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v7, v9

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 85
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v8, p0, Lcom/cq/popo/core/RgbImage;->height:I

    iget v9, v2, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->height:I

    sub-int/2addr v8, v9

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 86
    nop

    :goto_1
    if-gt v6, v7, :cond_3

    move v8, v4

    :goto_2
    if-gt v8, v5, :cond_2

    invoke-static {p0, v8, v6, v2}, Lcom/cq/popo/ShopAvailabilityAdapter;->matches(Lcom/cq/popo/core/RgbImage;IILcom/cq/popo/ShopAvailabilityAdapter$Variant;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 87
    :cond_3
    goto/16 :goto_0

    .line 88
    :cond_4
    return v3

    .line 78
    :cond_5
    :goto_3
    return v3
.end method

.method private static declared-synchronized variants(II)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopAvailabilityAdapter$Variant;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/cq/popo/ShopAvailabilityAdapter;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/cq/popo/ShopAvailabilityAdapter;->prepared:Ljava/util/List;

    if-eqz v1, :cond_0

    sget v1, Lcom/cq/popo/ShopAvailabilityAdapter;->preparedWidth:I

    if-ne v1, p0, :cond_0

    sget v1, Lcom/cq/popo/ShopAvailabilityAdapter;->preparedHeight:I

    if-ne v1, p1, :cond_0

    sget-object p0, Lcom/cq/popo/ShopAvailabilityAdapter;->prepared:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 64
    :cond_0
    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 67
    mul-int/lit8 v2, p0, 0x69

    int-to-float v2, v2

    const v3, 0x44924000    # 1170.0f

    div-float/2addr v2, v3

    const v3, 0x3f59999a    # 0.85f

    mul-float v4, v2, v3

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/16 v5, 0x1e

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 68
    const v5, 0x3f933333    # 1.15f

    mul-float/2addr v2, v5

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v2, v6

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 69
    mul-int/lit8 v6, p1, 0x18

    int-to-float v6, v6

    const/high16 v7, 0x44070000    # 540.0f

    div-float/2addr v6, v7

    mul-float/2addr v3, v6

    float-to-double v7, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v3, v7

    const/16 v7, 0x9

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 70
    mul-float/2addr v6, v5

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 71
    nop

    :goto_0
    if-gt v4, v2, :cond_2

    move v6, v3

    :goto_1
    if-gt v6, v5, :cond_1

    new-instance v7, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;

    invoke-direct {v7, v4, v6}, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;-><init>(II)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 72
    :cond_2
    sput p0, Lcom/cq/popo/ShopAvailabilityAdapter;->preparedWidth:I

    sput p1, Lcom/cq/popo/ShopAvailabilityAdapter;->preparedHeight:I

    sput-object v1, Lcom/cq/popo/ShopAvailabilityAdapter;->prepared:Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 62
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static warmup(II)V
    .locals 0

    .line 61
    invoke-static {p0, p1}, Lcom/cq/popo/ShopAvailabilityAdapter;->variants(II)Ljava/util/List;

    return-void
.end method
