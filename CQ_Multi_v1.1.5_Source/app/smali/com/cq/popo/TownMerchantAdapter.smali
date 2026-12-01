.class public final Lcom/cq/popo/TownMerchantAdapter;
.super Ljava/lang/Object;
.source "TownMerchantAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/TownMerchantAdapter$Pill;
    }
.end annotation


# static fields
.field private static final DIGIT_SLOTS:[[F

.field static final STALE_FRAMES:I = 0x18


# instance fields
.field private lastPills:[Lcom/cq/popo/TownMerchantAdapter$Pill;

.field private final townProbe:Lcom/cq/popo/core/Recognizer;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 12
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/cq/popo/TownMerchantAdapter;->DIGIT_SLOTS:[[F

    return-void

    :array_0
    .array-data 4
        0x3e2e147b    # 0.17f
        0x3e8a3d71    # 0.27f
    .end array-data

    :array_1
    .array-data 4
        0x3e8f5c29    # 0.28f
        0x3edc28f6    # 0.43f
    .end array-data

    :array_2
    .array-data 4
        0x3f000000    # 0.5f
        0x3f23d70a    # 0.64f
    .end array-data

    :array_3
    .array-data 4
        0x3f2b851f    # 0.67f
        0x3f51eb85    # 0.82f
    .end array-data
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const/4 v0, 0x0

    new-array v0, v0, [Lcom/cq/popo/TownMerchantAdapter$Pill;

    iput-object v0, p0, Lcom/cq/popo/TownMerchantAdapter;->lastPills:[Lcom/cq/popo/TownMerchantAdapter$Pill;

    .line 15
    new-instance v0, Lcom/cq/popo/core/Recognizer;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-direct {v0, v1}, Lcom/cq/popo/core/Recognizer;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/cq/popo/TownMerchantAdapter;->townProbe:Lcom/cq/popo/core/Recognizer;

    .line 16
    return-void
.end method

.method private static blackMargins(Lcom/cq/popo/core/RgbImage;I)Z
    .locals 10

    .line 71
    nop

    .line 72
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_0
    iget v4, p0, Lcom/cq/popo/core/RgbImage;->height:I

    const/4 v5, 0x1

    if-ge v1, v4, :cond_2

    const/4 v4, 0x2

    div-int/lit8 v6, p1, 0x2

    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v7, v5

    sub-int/2addr v7, v6

    filled-new-array {v6, v7}, [I

    move-result-object v5

    move v6, v0

    :goto_1
    if-ge v6, v4, :cond_1

    aget v7, v5, v6

    .line 73
    iget-object v8, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v9, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v9, v1

    add-int/2addr v9, v7

    aget v7, v8, v9

    add-int/lit8 v3, v3, 0x1

    .line 74
    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0x12

    if-ge v8, v9, :cond_0

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    if-ge v8, v9, :cond_0

    and-int/lit16 v7, v7, 0xff

    if-ge v7, v9, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 72
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    .line 76
    :cond_2
    mul-int/lit8 v2, v2, 0xa

    mul-int/lit8 v3, v3, 0x9

    if-lt v2, v3, :cond_3

    move v0, v5

    :cond_3
    return v0
.end method

.method private static blend(IIF)I
    .locals 4

    .line 79
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    mul-float/2addr v0, v1

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 80
    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v1

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 81
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, v1

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 82
    const/high16 p1, -0x1000000

    shl-int/lit8 p2, v0, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v2, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static clockText(Lcom/cq/popo/core/RgbImage;IIII)Z
    .locals 15

    .line 181
    invoke-static/range {p0 .. p4}, Lcom/cq/popo/TownMerchantAdapter;->colon(Lcom/cq/popo/core/RgbImage;IIII)Z

    move-result v0

    .line 183
    sget-object v1, Lcom/cq/popo/TownMerchantAdapter;->DIGIT_SLOTS:[[F

    const/4 v2, 0x0

    aget-object v8, v1, v2

    move-object v3, p0

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-static/range {v3 .. v8}, Lcom/cq/popo/TownMerchantAdapter;->digit(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v1

    .line 184
    const/4 v3, 0x1

    if-nez v1, :cond_0

    sget-object v1, Lcom/cq/popo/TownMerchantAdapter;->DIGIT_SLOTS:[[F

    aget-object v9, v1, v2

    move-object v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-static/range {v4 .. v9}, Lcom/cq/popo/TownMerchantAdapter;->ink(Lcom/cq/popo/core/RgbImage;IIII[F)I

    move-result v1

    if-le v1, v3, :cond_0

    move v0, v2

    .line 185
    :cond_0
    move v1, v3

    :goto_0
    sget-object v4, Lcom/cq/popo/TownMerchantAdapter;->DIGIT_SLOTS:[[F

    array-length v4, v4

    if-ge v1, v4, :cond_2

    sget-object v4, Lcom/cq/popo/TownMerchantAdapter;->DIGIT_SLOTS:[[F

    aget-object v10, v4, v1

    move-object v5, p0

    move/from16 v6, p1

    move/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-static/range {v5 .. v10}, Lcom/cq/popo/TownMerchantAdapter;->digit(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v4

    if-nez v4, :cond_1

    move v0, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 186
    :cond_2
    if-eqz v0, :cond_3

    return v3

    .line 189
    :cond_3
    move/from16 v0, p3

    int-to-float v1, v0

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v1

    float-to-int v4, v4

    move v10, v4

    :goto_1
    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v1

    float-to-int v4, v4

    if-gt v10, v4, :cond_6

    .line 190
    move-object v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move v9, v10

    invoke-static/range {v4 .. v9}, Lcom/cq/popo/TownMerchantAdapter;->colonAt(Lcom/cq/popo/core/RgbImage;IIIII)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    .line 191
    :cond_4
    int-to-float v4, v10

    div-float v11, v4, v1

    .line 192
    const v12, 0x3e75c28f    # 0.24f

    sub-float v4, v11, v12

    const v13, 0x3d23d70a    # 0.04f

    sub-float v5, v11, v13

    const/4 v14, 0x2

    new-array v9, v14, [F

    aput v4, v9, v2

    aput v5, v9, v3

    move-object v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-static/range {v4 .. v9}, Lcom/cq/popo/TownMerchantAdapter;->digit(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v4

    if-eqz v4, :cond_5

    add-float/2addr v13, v11

    add-float/2addr v12, v11

    new-array v9, v14, [F

    aput v13, v9, v2

    aput v12, v9, v3

    .line 193
    move-object v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-static/range {v4 .. v9}, Lcom/cq/popo/TownMerchantAdapter;->digit(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v4

    if-eqz v4, :cond_5

    const v4, 0x3ee66666    # 0.45f

    add-float/2addr v11, v4

    new-array v9, v14, [F

    aput v12, v9, v2

    aput v11, v9, v3

    .line 194
    move-object v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-static/range {v4 .. v9}, Lcom/cq/popo/TownMerchantAdapter;->digit(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v4

    if-eqz v4, :cond_5

    return v3

    .line 189
    :cond_5
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 196
    :cond_6
    return v2
.end method

.method private static colon(Lcom/cq/popo/core/RgbImage;IIII)Z
    .locals 8

    .line 211
    int-to-float v0, p3

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v0

    float-to-int v1, v1

    :goto_0
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    float-to-int v2, v2

    if-gt v1, v2, :cond_1

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, v1

    invoke-static/range {v2 .. v7}, Lcom/cq/popo/TownMerchantAdapter;->colonAt(Lcom/cq/popo/core/RgbImage;IIIII)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 212
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static colonAt(Lcom/cq/popo/core/RgbImage;IIIII)Z
    .locals 4

    .line 215
    int-to-float p3, p4

    const/high16 p4, 0x3f000000    # 0.5f

    mul-float/2addr p4, p3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    .line 216
    add-int v0, p1, p5

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, p3

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    add-int/2addr v1, p2

    add-int/2addr p4, p2

    add-int/lit8 v2, p4, -0x1

    invoke-static {p0, v0, v1, v2}, Lcom/cq/popo/TownMerchantAdapter;->dot(Lcom/cq/popo/core/RgbImage;III)I

    move-result v1

    .line 217
    add-int/lit8 v2, p4, 0x1

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr p3, v3

    float-to-int p3, p3

    add-int/2addr p2, p3

    invoke-static {p0, v0, v2, p2}, Lcom/cq/popo/TownMerchantAdapter;->dot(Lcom/cq/popo/core/RgbImage;III)I

    move-result p2

    .line 218
    iget-object p3, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget p0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr p4, p0

    add-int/2addr p4, p1

    add-int/2addr p4, p5

    aget p0, p3, p4

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    .line 219
    add-int/lit8 p0, p0, 0x14

    if-lt v1, p0, :cond_0

    if-lt p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static copy(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;
    .locals 3

    .line 233
    new-instance v0, Lcom/cq/popo/core/Observation;

    iget-object v1, p0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {v0, v1}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    iget v1, p0, Lcom/cq/popo/core/Observation;->width:F

    iput v1, v0, Lcom/cq/popo/core/Observation;->width:F

    iget v1, p0, Lcom/cq/popo/core/Observation;->height:F

    iput v1, v0, Lcom/cq/popo/core/Observation;->height:F

    iget-object v1, p0, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    iput-object v1, v0, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    .line 234
    iget-object v1, v0, Lcom/cq/popo/core/Observation;->points:Ljava/util/Map;

    iget-object v2, p0, Lcom/cq/popo/core/Observation;->points:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    iget-object v1, v0, Lcom/cq/popo/core/Observation;->flags:Ljava/util/Set;

    iget-object v2, p0, Lcom/cq/popo/core/Observation;->flags:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    iget-object v2, p0, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 235
    iget-object v1, p0, Lcom/cq/popo/core/Observation;->railPixels:[I

    iput-object v1, v0, Lcom/cq/popo/core/Observation;->railPixels:[I

    iget-wide v1, p0, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide v1, v0, Lcom/cq/popo/core/Observation;->railSignature:J

    iget-object v1, p0, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    iput-object v1, v0, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;

    iget-object p0, p0, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    iput-object p0, v0, Lcom/cq/popo/core/Observation;->duel:Lcom/cq/popo/DuelSnapshot;

    .line 236
    return-object v0
.end method

.method private countdown(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation$Point;
    .locals 32

    .line 92
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Lcom/cq/popo/core/RgbImage;->width:I

    iget v3, v1, Lcom/cq/popo/core/RgbImage;->height:I

    .line 93
    int-to-float v3, v3

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v3

    float-to-int v4, v4

    const v5, 0x3f147ae1    # 0.58f

    mul-float/2addr v5, v3

    float-to-int v5, v5

    int-to-float v6, v2

    const v7, 0x3d8f5c29    # 0.07f

    mul-float/2addr v7, v6

    float-to-int v7, v7

    const v8, 0x3f7ae148    # 0.98f

    mul-float/2addr v8, v6

    float-to-int v8, v8

    .line 94
    iget-object v9, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    array-length v9, v9

    new-array v9, v9, [Z

    iget-object v10, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    array-length v10, v10

    new-array v10, v10, [I

    .line 95
    nop

    .line 96
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 97
    move v14, v4

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_0
    if-ge v14, v5, :cond_11

    move v12, v7

    :goto_1
    if-ge v12, v8, :cond_10

    .line 98
    mul-int v18, v14, v2

    add-int v18, v18, v12

    aget-boolean v19, v9, v18

    if-nez v19, :cond_f

    iget-object v13, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v13, v13, v18

    invoke-static {v13}, Lcom/cq/popo/TownMerchantAdapter;->red(I)Z

    move-result v13

    if-nez v13, :cond_0

    move/from16 v29, v2

    move/from16 v30, v3

    move/from16 v31, v4

    move-object v0, v11

    move/from16 v26, v12

    move/from16 v18, v14

    move-object/from16 v28, v15

    goto/16 :goto_7

    .line 99
    :cond_0
    const/4 v13, 0x0

    aput v18, v10, v13

    const/4 v13, 0x1

    aput-boolean v13, v9, v18

    move-object/from16 v27, v11

    move/from16 v26, v12

    move v11, v14

    move/from16 v18, v11

    move-object/from16 v28, v15

    const/4 v0, 0x0

    const/4 v13, 0x1

    move/from16 v15, v18

    move/from16 v14, v26

    .line 100
    :goto_2
    if-ge v0, v13, :cond_8

    .line 101
    add-int/lit8 v20, v0, 0x1

    aget v0, v10, v0

    move/from16 v21, v13

    rem-int v13, v0, v2

    div-int/2addr v0, v2

    .line 102
    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 103
    move/from16 v22, v11

    const/4 v11, 0x0

    :goto_3
    move/from16 v23, v12

    const/4 v12, 0x4

    if-ge v11, v12, :cond_7

    .line 104
    if-nez v11, :cond_1

    const/4 v12, -0x1

    goto :goto_4

    :cond_1
    const/4 v12, 0x1

    if-ne v11, v12, :cond_2

    const/4 v12, 0x1

    goto :goto_4

    :cond_2
    const/4 v12, 0x0

    :goto_4
    add-int/2addr v12, v13

    move/from16 v25, v13

    const/4 v13, 0x2

    if-ne v11, v13, :cond_3

    const/16 v24, -0x1

    goto :goto_5

    :cond_3
    const/4 v13, 0x3

    if-ne v11, v13, :cond_4

    const/16 v24, 0x1

    goto :goto_5

    :cond_4
    const/16 v24, 0x0

    :goto_5
    add-int v13, v0, v24

    .line 105
    if-lt v12, v7, :cond_6

    if-ge v12, v8, :cond_6

    if-lt v13, v4, :cond_6

    if-lt v13, v5, :cond_5

    goto :goto_6

    .line 106
    :cond_5
    mul-int/2addr v13, v2

    add-int/2addr v13, v12

    .line 107
    aget-boolean v12, v9, v13

    if-nez v12, :cond_6

    iget-object v12, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v12, v12, v13

    invoke-static {v12}, Lcom/cq/popo/TownMerchantAdapter;->red(I)Z

    move-result v12

    if-eqz v12, :cond_6

    const/4 v12, 0x1

    aput-boolean v12, v9, v13

    add-int/lit8 v12, v21, 0x1

    aput v13, v10, v21

    move/from16 v21, v12

    .line 103
    :cond_6
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move/from16 v12, v23

    move/from16 v13, v25

    goto :goto_3

    .line 109
    :cond_7
    move/from16 v0, v20

    move/from16 v13, v21

    move/from16 v11, v22

    move/from16 v12, v23

    goto :goto_2

    .line 110
    :cond_8
    move/from16 v21, v13

    sub-int v0, v14, v12

    const/4 v13, 0x1

    add-int/2addr v0, v13

    sub-int v17, v15, v11

    move/from16 v29, v2

    add-int/lit8 v2, v17, 0x1

    const/high16 v13, 0x44400000    # 768.0f

    div-float v13, v6, v13

    const v20, 0x43b18000    # 355.0f

    div-float v20, v3, v20

    .line 111
    move/from16 v30, v3

    int-to-float v3, v0

    const/high16 v22, 0x41d00000    # 26.0f

    mul-float v22, v22, v13

    cmpg-float v22, v3, v22

    if-ltz v22, :cond_d

    const/high16 v22, 0x42a00000    # 80.0f

    mul-float v13, v13, v22

    cmpl-float v13, v3, v13

    if-gtz v13, :cond_d

    int-to-float v13, v2

    const/high16 v22, 0x40e00000    # 7.0f

    mul-float v22, v22, v20

    cmpg-float v22, v13, v22

    if-ltz v22, :cond_d

    const/high16 v22, 0x41800000    # 16.0f

    mul-float v20, v20, v22

    cmpl-float v20, v13, v20

    if-gtz v20, :cond_d

    const v20, 0x40266666    # 2.6f

    mul-float v20, v20, v13

    cmpg-float v20, v3, v20

    if-ltz v20, :cond_d

    move/from16 v31, v4

    mul-int/lit8 v4, v2, 0x6

    if-gt v0, v4, :cond_e

    move/from16 v4, v21

    int-to-float v4, v4

    const v20, 0x3e8f5c29    # 0.28f

    mul-float v3, v3, v20

    mul-float/2addr v3, v13

    cmpg-float v3, v4, v3

    if-gez v3, :cond_9

    move-object/from16 v0, v27

    goto :goto_7

    .line 112
    :cond_9
    invoke-static {v1, v12, v11, v0, v2}, Lcom/cq/popo/TownMerchantAdapter;->clockText(Lcom/cq/popo/core/RgbImage;IIII)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 114
    if-eqz v28, :cond_a

    const/16 v16, 0x1

    .line 115
    :cond_a
    new-instance v0, Lcom/cq/popo/core/Observation$Point;

    add-int/2addr v12, v14

    int-to-float v2, v12

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-int/2addr v11, v15

    int-to-float v4, v11

    div-float/2addr v4, v3

    invoke-direct {v0, v2, v4}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    .line 116
    move-object v15, v0

    move-object/from16 v0, v27

    goto :goto_8

    .line 118
    :cond_b
    invoke-static {v1, v12, v11, v0, v2}, Lcom/cq/popo/TownMerchantAdapter;->looseClock(Lcom/cq/popo/core/RgbImage;IIII)Z

    move-result v3

    if-eqz v3, :cond_c

    new-instance v3, Lcom/cq/popo/TownMerchantAdapter$Pill;

    invoke-static {v1, v12, v11, v0, v2}, Lcom/cq/popo/TownMerchantAdapter;->inkMask(Lcom/cq/popo/core/RgbImage;IIII)[Z

    move-result-object v25

    move-object/from16 v20, v3

    move/from16 v21, v12

    move/from16 v22, v11

    move/from16 v23, v0

    move/from16 v24, v2

    invoke-direct/range {v20 .. v25}, Lcom/cq/popo/TownMerchantAdapter$Pill;-><init>(IIII[Z)V

    move-object/from16 v0, v27

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_c
    move-object/from16 v0, v27

    goto :goto_7

    .line 111
    :cond_d
    move/from16 v31, v4

    :cond_e
    move-object/from16 v0, v27

    goto :goto_7

    .line 98
    :cond_f
    move/from16 v29, v2

    move/from16 v30, v3

    move/from16 v31, v4

    move-object v0, v11

    move/from16 v26, v12

    move/from16 v18, v14

    move-object/from16 v28, v15

    .line 97
    :goto_7
    move-object/from16 v15, v28

    :goto_8
    add-int/lit8 v12, v26, 0x1

    move-object v11, v0

    move/from16 v14, v18

    move/from16 v2, v29

    move/from16 v3, v30

    move/from16 v4, v31

    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_10
    move/from16 v29, v2

    move/from16 v30, v3

    move/from16 v31, v4

    move-object v0, v11

    move/from16 v18, v14

    move-object/from16 v28, v15

    add-int/lit8 v14, v18, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 121
    :cond_11
    move-object v0, v11

    .line 122
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v13, 0x0

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/TownMerchantAdapter$Pill;

    .line 123
    move-object/from16 v4, p0

    iget-object v5, v4, Lcom/cq/popo/TownMerchantAdapter;->lastPills:[Lcom/cq/popo/TownMerchantAdapter$Pill;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_a
    if-ge v7, v6, :cond_17

    aget-object v8, v5, v7

    .line 124
    invoke-virtual {v3, v8}, Lcom/cq/popo/TownMerchantAdapter$Pill;->same(Lcom/cq/popo/TownMerchantAdapter$Pill;)Z

    move-result v9

    if-nez v9, :cond_12

    .line 123
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    .line 125
    :cond_12
    iget v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->w:I

    iget v6, v8, Lcom/cq/popo/TownMerchantAdapter$Pill;->w:I

    if-ne v5, v6, :cond_13

    iget v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->h:I

    iget v6, v8, Lcom/cq/popo/TownMerchantAdapter$Pill;->h:I

    if-ne v5, v6, :cond_13

    iget-object v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->ink:[Z

    iget-object v6, v8, Lcom/cq/popo/TownMerchantAdapter$Pill;->ink:[Z

    invoke-static {v5, v6}, Lcom/cq/popo/TownMerchantAdapter;->inkDiffers([Z[Z)Z

    move-result v5

    goto :goto_b

    :cond_13
    const/4 v5, 0x1

    .line 126
    :goto_b
    iget-boolean v6, v8, Lcom/cq/popo/TownMerchantAdapter$Pill;->changed:Z

    if-nez v6, :cond_15

    if-eqz v5, :cond_14

    goto :goto_c

    :cond_14
    const/4 v6, 0x0

    goto :goto_d

    :cond_15
    :goto_c
    const/4 v6, 0x1

    :goto_d
    iput-boolean v6, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->changed:Z

    .line 127
    if-eqz v5, :cond_16

    const/4 v5, 0x0

    goto :goto_e

    :cond_16
    iget v5, v8, Lcom/cq/popo/TownMerchantAdapter$Pill;->unchanged:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    :goto_e
    iput v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->unchanged:I

    .line 128
    iget v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->unchanged:I

    const/16 v6, 0x18

    if-le v5, v6, :cond_17

    const/4 v5, 0x0

    iput-boolean v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->changed:Z

    .line 131
    :cond_17
    iget-boolean v5, v3, Lcom/cq/popo/TownMerchantAdapter$Pill;->changed:Z

    if-eqz v5, :cond_18

    add-int/lit8 v13, v13, 0x1

    move-object v2, v3

    .line 132
    :cond_18
    goto :goto_9

    .line 133
    :cond_19
    move-object/from16 v4, p0

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/cq/popo/TownMerchantAdapter$Pill;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/popo/TownMerchantAdapter$Pill;

    iput-object v0, v4, Lcom/cq/popo/TownMerchantAdapter;->lastPills:[Lcom/cq/popo/TownMerchantAdapter$Pill;

    .line 134
    if-eqz v16, :cond_1a

    const/4 v0, 0x0

    return-object v0

    .line 135
    :cond_1a
    if-eqz v15, :cond_1c

    .line 137
    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Lcom/cq/popo/TownMerchantAdapter$Pill;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v1, v15, Lcom/cq/popo/core/Observation$Point;->x:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1b

    const/4 v0, 0x0

    return-object v0

    .line 138
    :cond_1b
    return-object v15

    .line 140
    :cond_1c
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne v13, v1, :cond_1d

    invoke-virtual {v2}, Lcom/cq/popo/TownMerchantAdapter$Pill;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object v12

    goto :goto_f

    :cond_1d
    move-object v12, v0

    :goto_f
    return-object v12
.end method

.method private static digit(Lcom/cq/popo/core/RgbImage;IIII[F)Z
    .locals 16

    .line 204
    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    .line 205
    int-to-float v3, v2

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v4, v3

    float-to-int v4, v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    move v8, v2

    move v7, v6

    move v9, v7

    :goto_0
    const v10, 0x3f4ccccd    # 0.8f

    mul-float/2addr v10, v3

    float-to-int v10, v10

    const/4 v11, 0x1

    if-gt v4, v10, :cond_2

    int-to-float v10, v1

    aget v12, p5, v6

    mul-float/2addr v12, v10

    float-to-int v12, v12

    :goto_1
    aget v13, p5, v11

    mul-float/2addr v13, v10

    float-to-int v13, v13

    if-gt v12, v13, :cond_1

    .line 206
    add-int/lit8 v9, v9, 0x1

    iget-object v13, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v14, p2, v4

    iget v15, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v14, v15

    add-int v14, v14, p1

    add-int/2addr v14, v12

    aget v13, v13, v14

    invoke-static {v13}, Lcom/cq/popo/TownMerchantAdapter;->pale(I)Z

    move-result v13

    if-eqz v13, :cond_0

    add-int/lit8 v7, v7, 0x1

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 205
    :cond_0
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 208
    :cond_2
    mul-int v0, v1, v2

    int-to-float v0, v0

    const v1, 0x3c75c28f    # 0.015f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-lt v7, v0, :cond_3

    sub-int/2addr v5, v8

    add-int/2addr v5, v11

    int-to-double v0, v5

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v3, v2

    float-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_3

    int-to-float v0, v7

    int-to-float v1, v9

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    move v6, v11

    :cond_3
    return v6
.end method

.method private static dot(Lcom/cq/popo/core/RgbImage;III)I
    .locals 6

    .line 222
    nop

    .line 223
    const/16 v0, -0x100

    :goto_0
    if-gt p2, p3, :cond_1

    .line 224
    iget v1, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v1, p2

    add-int/2addr v1, p1

    iget-object v2, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v2, v2, v1

    shr-int/lit8 v3, v2, 0x8

    and-int/lit16 v3, v3, 0xff

    .line 225
    iget-object v4, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int/lit8 v5, v1, -0x1

    aget v4, v4, v5

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    iget-object v5, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int/lit8 v1, v1, 0x1

    aget v1, v5, v1

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 v1, v1, 0xff

    .line 228
    invoke-static {v2}, Lcom/cq/popo/TownMerchantAdapter;->pale(I)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v2, v4, 0x4

    if-lt v3, v2, :cond_0

    add-int/lit8 v2, v1, 0x4

    if-lt v3, v2, :cond_0

    mul-int/lit8 v2, v3, 0x2

    sub-int/2addr v2, v4

    sub-int/2addr v2, v1

    const/16 v1, 0x1e

    if-lt v2, v1, :cond_0

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 223
    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 230
    :cond_1
    return v0
.end method

.method private static ink(Lcom/cq/popo/core/RgbImage;IIII[F)I
    .locals 8

    .line 199
    nop

    .line 200
    int-to-float p4, p4

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr v0, p4

    float-to-int v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, p4

    float-to-int v3, v3

    if-gt v0, v3, :cond_2

    int-to-float v3, p3

    aget v4, p5, v1

    mul-float/2addr v4, v3

    float-to-int v4, v4

    :goto_1
    const/4 v5, 0x1

    aget v5, p5, v5

    mul-float/2addr v5, v3

    float-to-int v5, v5

    if-gt v4, v5, :cond_1

    iget-object v5, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v6, p2, v0

    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v6, p1

    add-int/2addr v6, v4

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/popo/TownMerchantAdapter;->pale(I)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 201
    :cond_2
    return v2
.end method

.method private static inkDiffers([Z[Z)Z
    .locals 5

    .line 174
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_1

    aget-boolean v3, p0, v1

    aget-boolean v4, p1, v1

    if-eq v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 175
    :cond_1
    const/4 p0, 0x3

    if-lt v2, p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static inkMask(Lcom/cq/popo/core/RgbImage;IIII)[Z
    .locals 8

    .line 169
    mul-int v0, p3, p4

    new-array v0, v0, [Z

    .line 170
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p4, :cond_1

    move v3, v1

    :goto_1
    if-ge v3, p3, :cond_0

    mul-int v4, v2, p3

    add-int/2addr v4, v3

    iget-object v5, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v6, p2, v2

    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v6, p1

    add-int/2addr v6, v3

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/popo/TownMerchantAdapter;->pale(I)Z

    move-result v5

    aput-boolean v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 171
    :cond_1
    return-object v0
.end method

.method private static looseClock(Lcom/cq/popo/core/RgbImage;IIII)Z
    .locals 12

    .line 144
    move v6, p3

    int-to-float v7, v6

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr v0, v7

    float-to-int v0, v0

    move v8, v0

    :goto_0
    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v7

    float-to-int v0, v0

    const/4 v9, 0x0

    if-gt v8, v0, :cond_2

    .line 145
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move v5, v8

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/TownMerchantAdapter;->colonAt(Lcom/cq/popo/core/RgbImage;IIIII)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move v5, v8

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/TownMerchantAdapter;->twoDots(Lcom/cq/popo/core/RgbImage;IIIII)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 146
    :cond_0
    int-to-float v0, v8

    div-float/2addr v0, v7

    .line 147
    const v1, 0x3db851ec    # 0.09f

    const v2, 0x3d23d70a    # 0.04f

    sub-float v3, v0, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v3, 0x2

    new-array v5, v3, [F

    const v4, 0x3da3d70a    # 0.08f

    aput v4, v5, v9

    const/4 v10, 0x1

    aput v1, v5, v10

    const v1, 0x3f68f5c3    # 0.91f

    add-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    new-array v11, v3, [F

    aput v0, v11, v9

    const v0, 0x3f6b851f    # 0.92f

    aput v0, v11, v10

    .line 148
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/TownMerchantAdapter;->text(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object v5, v11

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/TownMerchantAdapter;->text(Lcom/cq/popo/core/RgbImage;IIII[F)Z

    move-result v0

    if-eqz v0, :cond_1

    return v10

    .line 144
    :cond_1
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 150
    :cond_2
    return v9
.end method

.method private static pale(I)Z
    .locals 3

    .line 178
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    const/16 v2, 0xb9

    if-lt v0, v2, :cond_0

    const/16 v2, 0x82

    if-lt v1, v2, :cond_0

    const/16 v2, 0x73

    if-lt p0, v2, :cond_0

    sub-int/2addr v0, v1

    const/16 p0, 0x6e

    if-gt v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private recoverTown(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation;
    .locals 16

    .line 47
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v2, v2

    const/high16 v3, 0x42d20000    # 105.0f

    mul-float/2addr v2, v3

    const v3, 0x44924000    # 1170.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/lit8 v4, v2, 0x2

    sub-int/2addr v3, v4

    .line 48
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lt v2, v5, :cond_7

    if-lt v3, v5, :cond_7

    invoke-static {v1, v2}, Lcom/cq/popo/TownMerchantAdapter;->blackMargins(Lcom/cq/popo/core/RgbImage;I)Z

    move-result v6

    if-nez v6, :cond_0

    goto/16 :goto_3

    .line 49
    :cond_0
    iget-object v6, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    array-length v6, v6

    new-array v6, v6, [I

    .line 50
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    iget v9, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v8, v9, :cond_2

    .line 51
    int-to-float v9, v2

    int-to-float v10, v8

    const/high16 v11, 0x3f000000    # 0.5f

    add-float/2addr v10, v11

    int-to-float v12, v3

    mul-float/2addr v10, v12

    iget v12, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v12, v12

    div-float/2addr v10, v12

    add-float/2addr v9, v10

    sub-float/2addr v9, v11

    .line 52
    iget v10, v1, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v10, v2

    sub-int/2addr v10, v5

    float-to-double v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 53
    iget v11, v1, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v11, v2

    sub-int/2addr v11, v5

    add-int/lit8 v12, v10, 0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 54
    int-to-float v12, v10

    sub-float/2addr v9, v12

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const/4 v12, 0x0

    invoke-static {v12, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 55
    move v12, v7

    :goto_1
    iget v13, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v12, v13, :cond_1

    iget v13, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v12

    add-int/2addr v13, v8

    iget-object v14, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v15, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v12

    add-int/2addr v15, v10

    aget v14, v14, v15

    iget-object v15, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v5, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, v12

    add-int/2addr v5, v11

    aget v5, v15, v5

    invoke-static {v14, v5, v9}, Lcom/cq/popo/TownMerchantAdapter;->blend(IIF)I

    move-result v5

    aput v5, v6, v13

    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x1

    goto :goto_1

    .line 50
    :cond_1
    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x1

    goto :goto_0

    .line 58
    :cond_2
    iget-object v5, v0, Lcom/cq/popo/TownMerchantAdapter;->townProbe:Lcom/cq/popo/core/Recognizer;

    invoke-virtual {v5}, Lcom/cq/popo/core/Recognizer;->resetTracking()V

    .line 59
    iget-object v0, v0, Lcom/cq/popo/TownMerchantAdapter;->townProbe:Lcom/cq/popo/core/Recognizer;

    new-instance v5, Lcom/cq/popo/core/RgbImage;

    iget v7, v1, Lcom/cq/popo/core/RgbImage;->width:I

    iget v8, v1, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-direct {v5, v7, v8, v6}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    invoke-virtual {v0, v5}, Lcom/cq/popo/core/Recognizer;->inspect(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    .line 60
    iget-object v5, v0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v6, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    if-ne v5, v6, :cond_6

    const-string v5, "townStart"

    invoke-virtual {v0, v5}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v6

    if-nez v6, :cond_3

    goto :goto_2

    .line 61
    :cond_3
    new-instance v4, Lcom/cq/popo/core/Observation;

    sget-object v6, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {v4, v6}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    .line 62
    iget v6, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v6, v6

    iput v6, v4, Lcom/cq/popo/core/Observation;->width:F

    iget v6, v1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v6, v6

    iput v6, v4, Lcom/cq/popo/core/Observation;->height:F

    .line 63
    invoke-virtual {v0, v5}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v6

    .line 64
    int-to-float v2, v2

    iget v7, v6, Lcom/cq/popo/core/Observation$Point;->x:F

    int-to-float v3, v3

    mul-float/2addr v7, v3

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v1, v1

    div-float/2addr v7, v1

    add-float/2addr v2, v7

    iget v1, v6, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-virtual {v4, v5, v2, v1}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 65
    const-string v1, "leftEnd"

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v4, v1}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 66
    :cond_4
    const-string v1, "rightEnd"

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v4, v1}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 67
    :cond_5
    return-object v4

    .line 60
    :cond_6
    :goto_2
    return-object v4

    .line 48
    :cond_7
    :goto_3
    return-object v4
.end method

.method private static red(I)Z
    .locals 3

    .line 177
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    const/16 v2, 0xaa

    if-le v0, v2, :cond_0

    const/16 v2, 0x7d

    if-ge v1, v2, :cond_0

    if-ge p0, v2, :cond_0

    int-to-float p0, v0

    const v0, 0x3fc66666    # 1.55f

    int-to-float v1, v1

    mul-float/2addr v1, v0

    cmpl-float p0, p0, v1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static text(Lcom/cq/popo/core/RgbImage;IIII[F)Z
    .locals 15

    .line 162
    move-object v0, p0

    .line 163
    move/from16 v1, p4

    int-to-float v2, v1

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    const/4 v4, 0x0

    const/4 v5, -0x1

    move v6, v4

    move v7, v6

    :goto_0
    const v8, 0x3f59999a    # 0.85f

    mul-float/2addr v8, v2

    float-to-int v8, v8

    const/4 v9, 0x1

    if-gt v3, v8, :cond_2

    move/from16 v8, p3

    int-to-float v10, v8

    aget v11, p5, v4

    mul-float/2addr v11, v10

    float-to-int v11, v11

    :goto_1
    aget v12, p5, v9

    mul-float/2addr v12, v10

    float-to-int v12, v12

    if-gt v11, v12, :cond_1

    .line 164
    add-int/lit8 v6, v6, 0x1

    iget-object v12, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v13, p2, v3

    iget v14, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v14

    add-int v13, v13, p1

    add-int/2addr v13, v11

    aget v12, v12, v13

    invoke-static {v12}, Lcom/cq/popo/TownMerchantAdapter;->pale(I)Z

    move-result v12

    if-eqz v12, :cond_0

    add-int/lit8 v7, v7, 0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 163
    :cond_0
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 166
    :cond_2
    if-lez v6, :cond_3

    const/4 v0, 0x3

    if-lt v7, v0, :cond_3

    int-to-float v0, v7

    int-to-float v3, v6

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v6

    cmpg-float v0, v0, v3

    if-gez v0, :cond_3

    sub-int/2addr v5, v1

    add-int/2addr v5, v9

    int-to-double v0, v5

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_3

    move v4, v9

    :cond_3
    return v4
.end method

.method private static twoDots(Lcom/cq/popo/core/RgbImage;IIIII)Z
    .locals 8

    .line 154
    nop

    .line 155
    int-to-float p3, p4

    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr v0, p3

    float-to-int v0, v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, p3

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    if-gt v0, v5, :cond_2

    if-ge v0, p4, :cond_2

    .line 156
    iget-object v5, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v6, p2, v0

    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v6, p1

    add-int/2addr v6, p5

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/popo/TownMerchantAdapter;->pale(I)Z

    move-result v5

    if-eqz v5, :cond_1

    if-nez v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_1

    .line 157
    :cond_1
    move v4, v1

    .line 155
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 159
    :cond_2
    const/4 p0, 0x2

    if-ne v2, p0, :cond_3

    const p1, 0x3e99999a    # 0.3f

    mul-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-gt v3, p0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method


# virtual methods
.method public declared-synchronized refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;
    .locals 5

    monitor-enter p0

    .line 32
    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    :try_start_0
    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_0

    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    nop

    .line 34
    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_2

    .line 35
    invoke-direct {p0, p1}, Lcom/cq/popo/TownMerchantAdapter;->recoverTown(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    if-nez v0, :cond_1

    monitor-exit p0

    return-object p2

    :cond_1
    move-object p2, v0

    .line 38
    :cond_2
    :try_start_1
    invoke-direct {p0, p1}, Lcom/cq/popo/TownMerchantAdapter;->countdown(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    if-nez v0, :cond_3

    monitor-exit p0

    return-object p2

    .line 40
    :cond_3
    :try_start_2
    invoke-static {p2}, Lcom/cq/popo/TownMerchantAdapter;->copy(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;

    move-result-object p2

    .line 41
    const-string v1, "timer"

    invoke-virtual {p2, v1}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    const-string v2, "merchantTimer"

    invoke-virtual {v1, v2}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    const-string v2, "popo"

    iget v3, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float p1, p1

    const/high16 v4, 0x42820000    # 65.0f

    mul-float/2addr p1, v4

    const v4, 0x43b18000    # 355.0f

    div-float/2addr p1, v4

    add-float/2addr v0, p1

    invoke-virtual {v1, v2, v3, v0}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 42
    monitor-exit p0

    return-object p2

    .line 31
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 32
    :cond_4
    :goto_0
    monitor-exit p0

    return-object p2
.end method
