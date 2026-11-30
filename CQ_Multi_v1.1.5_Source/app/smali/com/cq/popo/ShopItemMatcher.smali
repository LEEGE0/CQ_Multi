.class public final Lcom/cq/popo/ShopItemMatcher;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/ShopItemMatcher$Pattern;,
        Lcom/cq/popo/ShopItemMatcher$DetectionCache;,
        Lcom/cq/popo/ShopItemMatcher$FrameStats;,
        Lcom/cq/popo/ShopItemMatcher$Detection;,
        Lcom/cq/popo/ShopItemMatcher$Variant;,
        Lcom/cq/popo/ShopItemMatcher$ColorDistances;
    }
.end annotation


# static fields
.field private static final BUY:[Ljava/lang/String;

.field private static final SHOP:[Ljava/lang/String;


# instance fields
.field private cachedHeight:I

.field private cachedWidth:I

.field private detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

.field private last:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Detection;",
            ">;"
        }
    .end annotation
.end field

.field private final patterns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/ShopItemMatcher$Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private final variants:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Variant;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 27
    const-string v0, "ticket_icon"

    const-string v1, "key_icon"

    const-string v2, "ticket_word"

    const-string v3, "key_word"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/ShopItemMatcher;->SHOP:[Ljava/lang/String;

    .line 28
    const-string v0, "buy_ticket_icon"

    const-string v1, "buy_key_icon"

    const-string v2, "buy_ticket_word"

    const-string v3, "buy_key_word"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/ShopItemMatcher;->BUY:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/ShopItemMatcher;->patterns:Ljava/util/Map;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/ShopItemMatcher;->variants:Ljava/util/Map;

    .line 32
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/ShopItemMatcher;->last:Ljava/util/List;

    .line 36
    sget-object v0, Lcom/cq/popo/ShopItemMatcher;->SHOP:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/core/RgbImage;

    invoke-direct {p0, v4, v5}, Lcom/cq/popo/ShopItemMatcher;->add(Ljava/lang/String;Lcom/cq/popo/core/RgbImage;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 37
    :cond_0
    sget-object v0, Lcom/cq/popo/ShopItemMatcher;->BUY:[Ljava/lang/String;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/core/RgbImage;

    invoke-direct {p0, v3, v4}, Lcom/cq/popo/ShopItemMatcher;->add(Ljava/lang/String;Lcom/cq/popo/core/RgbImage;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 38
    :cond_1
    return-void
.end method

.method static synthetic access$100(I)I
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/cq/popo/ShopItemMatcher;->luma(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Ljava/lang/String;I)Z
    .locals 0

    .line 26
    invoke-static {p0, p1}, Lcom/cq/popo/ShopItemMatcher;->isForeground(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(II)I
    .locals 0

    .line 26
    invoke-static {p0, p1}, Lcom/cq/popo/ShopItemMatcher;->difference(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)F
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cq/popo/ShopItemMatcher;->coverage(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)I
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cq/popo/ShopItemMatcher;->resample(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)I

    move-result p0

    return p0
.end method

.method private add(Ljava/lang/String;Lcom/cq/popo/core/RgbImage;)V
    .locals 2

    .line 39
    if-eqz p2, :cond_0

    iget v0, p2, Lcom/cq/popo/core/RgbImage;->width:I

    if-lez v0, :cond_0

    iget v0, p2, Lcom/cq/popo/core/RgbImage;->height:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/ShopItemMatcher;->patterns:Ljava/util/Map;

    new-instance v1, Lcom/cq/popo/ShopItemMatcher$Pattern;

    invoke-direct {v1, p1, p2}, Lcom/cq/popo/ShopItemMatcher$Pattern;-><init>(Ljava/lang/String;Lcom/cq/popo/core/RgbImage;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static coverage(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)F
    .locals 10

    .line 311
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 312
    sub-float v1, p2, p4

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    iget-object v6, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->height:I

    add-int/lit8 v6, v6, -0x1

    add-float v7, p2, p4

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-gt v1, v6, :cond_2

    sub-float v6, p1, p3

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    :goto_1
    iget-object v7, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v7, v7, Lcom/cq/popo/core/RgbImage;->width:I

    add-int/lit8 v7, v7, -0x1

    add-float v8, p1, p3

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-gt v6, v7, :cond_1

    .line 313
    int-to-float v7, v6

    sub-float/2addr v7, p1

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    div-float/2addr v7, p3

    sub-float v7, v0, v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    int-to-float v8, v1

    sub-float/2addr v8, p2

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    div-float/2addr v8, p4

    sub-float v8, v0, v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    iget-object v8, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    iget-object v9, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v9, v9, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v9, v1

    add-int/2addr v9, v6

    aget-boolean v8, v8, v9

    if-eqz v8, :cond_0

    add-float/2addr v5, v7

    .line 312
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 315
    :cond_2
    cmpl-float p0, v4, v3

    if-nez p0, :cond_3

    goto :goto_2

    :cond_3
    div-float v3, v5, v4

    :goto_2
    return v3
.end method

.method private static difference(II)I
    .locals 3

    .line 230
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

.method private static find(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;Ljava/util/List;IIIILcom/cq/popo/ShopItemMatcher$FrameStats;)Ljava/util/List;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/core/RgbImage;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Variant;",
            ">;IIII",
            "Lcom/cq/popo/ShopItemMatcher$FrameStats;",
            ")",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Detection;",
            ">;"
        }
    .end annotation

    .line 154
    move-object/from16 v7, p0

    move-object/from16 v8, p7

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 155
    const/4 v10, 0x0

    move/from16 v0, p3

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v11

    move/from16 v0, p4

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v0, v7, Lcom/cq/popo/core/RgbImage;->width:I

    move/from16 v1, p5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v13

    iget v0, v7, Lcom/cq/popo/core/RgbImage;->height:I

    move/from16 v1, p6

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 156
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v9

    .line 157
    :cond_0
    new-instance v15, Lcom/cq/popo/ShopItemMatcher$ColorDistances;

    move-object/from16 v6, p2

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/ShopItemMatcher$Variant;

    iget-object v2, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->pattern:Lcom/cq/popo/ShopItemMatcher$Pattern;

    iget v3, v8, Lcom/cq/popo/ShopItemMatcher$FrameStats;->left:I

    iget v4, v8, Lcom/cq/popo/ShopItemMatcher$FrameStats;->top:I

    iget v0, v8, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    const/16 v16, 0x1

    add-int/lit8 v5, v0, -0x1

    iget-object v0, v8, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    array-length v0, v0

    iget v1, v8, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    div-int/2addr v0, v1

    add-int/lit8 v17, v0, -0x1

    move-object v0, v15

    move-object/from16 v1, p0

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/ShopItemMatcher$ColorDistances;-><init>(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ShopItemMatcher$Pattern;IIII)V

    .line 158
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/cq/popo/ShopItemMatcher$Variant;

    .line 159
    iget v0, v5, Lcom/cq/popo/ShopItemMatcher$Variant;->width:I

    sub-int v4, v13, v0

    iget v0, v5, Lcom/cq/popo/ShopItemMatcher$Variant;->height:I

    sub-int v3, v14, v0

    if-lt v4, v11, :cond_9

    if-ge v3, v12, :cond_1

    goto :goto_0

    .line 162
    :cond_1
    move v2, v12

    :goto_1
    if-gt v2, v3, :cond_8

    move v1, v11

    :goto_2
    if-gt v1, v4, :cond_7

    .line 163
    move-object/from16 v0, p0

    move/from16 v25, v1

    move/from16 v26, v2

    move/from16 v27, v3

    move-object v3, v5

    move/from16 v28, v4

    move-object/from16 v4, p7

    move-object/from16 p2, v5

    move-object v5, v15

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/ShopItemMatcher;->score(Lcom/cq/popo/core/RgbImage;IILcom/cq/popo/ShopItemMatcher$Variant;Lcom/cq/popo/ShopItemMatcher$FrameStats;Lcom/cq/popo/ShopItemMatcher$ColorDistances;)[F

    move-result-object v0

    if-nez v0, :cond_2

    move-object/from16 v3, p2

    goto/16 :goto_5

    .line 164
    :cond_2
    new-instance v1, Lcom/cq/popo/ShopItemMatcher$Detection;

    aget v22, v0, v10

    aget v23, v0, v16

    const/16 v24, 0x0

    move-object/from16 v17, v1

    move-object/from16 v18, p1

    move/from16 v19, v25

    move/from16 v20, v26

    move-object/from16 v21, p2

    invoke-direct/range {v17 .. v24}, Lcom/cq/popo/ShopItemMatcher$Detection;-><init>(Ljava/lang/String;IILcom/cq/popo/ShopItemMatcher$Variant;FFLcom/cq/popo/ShopItemMatcher$1;)V

    .line 165
    nop

    .line 166
    move v0, v10

    :goto_3
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_5

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/ShopItemMatcher$Detection;

    invoke-virtual {v2}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v2

    invoke-virtual {v1}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    move-object/from16 v3, p2

    iget v4, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->width:I

    int-to-float v4, v4

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v5

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    cmpg-float v2, v2, v4

    if-gez v2, :cond_4

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/ShopItemMatcher$Detection;

    invoke-virtual {v2}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerY()F

    move-result v2

    invoke-virtual {v1}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerY()F

    move-result v4

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->height:I

    int-to-float v4, v4

    mul-float/2addr v4, v5

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    cmpg-float v2, v2, v4

    if-gez v2, :cond_4

    .line 167
    iget v2, v1, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/ShopItemMatcher$Detection;

    iget v4, v4, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    cmpl-float v2, v2, v4

    if-lez v2, :cond_3

    invoke-interface {v9, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_3
    move/from16 v0, v16

    goto :goto_4

    .line 166
    :cond_4
    add-int/lit8 v0, v0, 0x1

    move-object/from16 p2, v3

    const/4 v10, 0x0

    goto :goto_3

    :cond_5
    move-object/from16 v3, p2

    const/4 v0, 0x0

    .line 169
    :goto_4
    if-nez v0, :cond_6

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0xc

    if-ge v0, v2, :cond_6

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_6
    :goto_5
    add-int/lit8 v1, v25, 0x1

    move-object v5, v3

    move/from16 v2, v26

    move/from16 v3, v27

    move/from16 v4, v28

    const/4 v10, 0x0

    goto/16 :goto_2

    :cond_7
    move/from16 v26, v2

    move/from16 v27, v3

    move/from16 v28, v4

    move-object v3, v5

    add-int/lit8 v2, v26, 0x1

    move/from16 v3, v27

    const/4 v10, 0x0

    goto/16 :goto_1

    .line 171
    :cond_8
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 159
    :cond_9
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 172
    :cond_a
    return-object v9
.end method

.method private static isForeground(Ljava/lang/String;I)Z
    .locals 6

    .line 233
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p1, p1, 0xff

    .line 234
    const-string v2, "ticket_icon"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int p0, v1, p0

    const/16 p1, 0x17

    if-le p0, p1, :cond_0

    const/16 p0, 0x78

    if-le v1, p0, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    return v3

    .line 235
    :cond_1
    const-string v2, "icon"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    int-to-float p0, p1

    int-to-float v2, v0

    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v5

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_3

    int-to-float v2, v1

    const v5, 0x3f666666    # 0.9f

    mul-float/2addr v2, v5

    cmpl-float p0, p0, v2

    if-ltz p0, :cond_3

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 v2, 0x6e

    if-le p0, v2, :cond_3

    sub-int/2addr v0, v1

    const/4 p0, 0x6

    if-le v0, p0, :cond_2

    sub-int/2addr v1, p1

    if-gt v1, p0, :cond_3

    :cond_2
    goto :goto_1

    :cond_3
    move v3, v4

    :goto_1
    return v3

    .line 236
    :cond_4
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v2, 0x76

    if-lt p0, v2, :cond_5

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sub-int/2addr p0, p1

    const/16 p1, 0x4b

    if-gt p0, p1, :cond_5

    goto :goto_2

    :cond_5
    move v3, v4

    :goto_2
    return v3
.end method

.method private static luma(I)I
    .locals 2

    .line 231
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

.method private prepare(II)V
    .locals 27

    .line 115
    move-object/from16 v0, p0

    move/from16 v8, p1

    move/from16 v9, p2

    iget v1, v0, Lcom/cq/popo/ShopItemMatcher;->cachedWidth:I

    if-ne v8, v1, :cond_0

    iget v1, v0, Lcom/cq/popo/ShopItemMatcher;->cachedHeight:I

    if-ne v9, v1, :cond_0

    return-void

    .line 116
    :cond_0
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    .line 117
    iget-object v1, v0, Lcom/cq/popo/ShopItemMatcher;->variants:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iput v8, v0, Lcom/cq/popo/ShopItemMatcher;->cachedWidth:I

    iput v9, v0, Lcom/cq/popo/ShopItemMatcher;->cachedHeight:I

    .line 118
    iget-object v1, v0, Lcom/cq/popo/ShopItemMatcher;->patterns:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/cq/popo/ShopItemMatcher$Pattern;

    .line 119
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    .line 120
    iget-object v1, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    const-string v14, "word"

    invoke-virtual {v1, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/high16 v15, 0x44400000    # 768.0f

    if-eqz v1, :cond_1

    iget-object v1, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v1, v8

    int-to-float v1, v1

    div-float/2addr v1, v15

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    goto :goto_1

    :cond_1
    const/16 v1, 0xe

    .line 121
    :goto_1
    iget-object v2, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    invoke-virtual {v2, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/16 v6, 0x1e

    if-eqz v2, :cond_2

    iget-object v2, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v2, v8

    int-to-float v2, v2

    div-float/2addr v2, v15

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move v5, v2

    goto :goto_2

    :cond_2
    move v5, v6

    .line 122
    :goto_2
    move v4, v1

    :goto_3
    if-gt v4, v5, :cond_f

    const/16 v3, 0xe

    :goto_4
    if-gt v3, v6, :cond_e

    .line 123
    iget-object v1, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    invoke-virtual {v1, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    const/4 v6, 0x6

    if-eqz v1, :cond_3

    move v15, v4

    goto :goto_5

    :cond_3
    iget-object v1, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v1, v8

    int-to-float v1, v1

    div-float/2addr v1, v15

    int-to-float v15, v4

    mul-float/2addr v1, v15

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v15, v1

    .line 124
    :goto_5
    iget-object v1, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->height:I

    mul-int/2addr v1, v9

    int-to-float v1, v1

    const v18, 0x43b18000    # 355.0f

    div-float v1, v1, v18

    int-to-float v7, v3

    mul-float/2addr v1, v7

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 125
    iget-object v6, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    invoke-virtual {v6, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6

    const/16 v6, 0xe

    if-eq v4, v6, :cond_5

    const/16 v6, 0x1e

    if-ne v4, v6, :cond_4

    goto :goto_6

    :cond_4
    move/from16 v21, v5

    const/high16 v17, 0x44400000    # 768.0f

    goto :goto_7

    :cond_5
    :goto_6
    iget-object v6, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v8

    int-to-float v6, v6

    const/high16 v17, 0x44400000    # 768.0f

    div-float v6, v6, v17

    move/from16 v21, v5

    int-to-float v5, v4

    mul-float/2addr v6, v5

    div-float/2addr v6, v2

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    const/4 v6, 0x6

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_8

    :cond_6
    move/from16 v21, v5

    const/high16 v17, 0x44400000    # 768.0f

    :goto_7
    move v5, v15

    .line 126
    :goto_8
    const/16 v6, 0xe

    if-eq v3, v6, :cond_8

    const/16 v6, 0x1e

    if-ne v3, v6, :cond_7

    goto :goto_9

    :cond_7
    move/from16 v18, v1

    goto :goto_a

    :cond_8
    const/16 v6, 0x1e

    :goto_9
    iget-object v6, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->height:I

    mul-int/2addr v6, v9

    int-to-float v6, v6

    div-float v6, v6, v18

    mul-float/2addr v6, v7

    div-float/2addr v6, v2

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v2, v6

    const/4 v6, 0x6

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move/from16 v18, v2

    .line 127
    :goto_a
    move v7, v5

    :goto_b
    if-gt v7, v15, :cond_d

    move/from16 v6, v18

    :goto_c
    if-gt v6, v1, :cond_c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 128
    const/4 v2, 0x0

    move v5, v2

    :goto_d
    const/4 v2, 0x2

    if-ge v5, v2, :cond_a

    new-instance v2, Lcom/cq/popo/ShopItemMatcher$Variant;

    move/from16 v20, v1

    move-object v1, v2

    move-object v8, v2

    move-object v2, v11

    move/from16 v22, v3

    move v3, v7

    move/from16 v23, v4

    move v4, v6

    move/from16 v24, v5

    move/from16 v16, v6

    const/16 v19, 0x1e

    const/16 v25, 0xe

    move/from16 v6, p1

    move/from16 v26, v25

    move/from16 v25, v7

    move/from16 v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/ShopItemMatcher$Variant;-><init>(Lcom/cq/popo/ShopItemMatcher$Pattern;IIIII)V

    iget v1, v8, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    const/16 v2, 0xc

    if-lt v1, v2, :cond_9

    invoke-interface {v12, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v5, v24, 0x1

    move/from16 v8, p1

    move/from16 v6, v16

    move/from16 v1, v20

    move/from16 v3, v22

    move/from16 v4, v23

    move/from16 v7, v25

    goto :goto_d

    :cond_a
    move/from16 v20, v1

    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v16, v6

    move/from16 v25, v7

    const/16 v19, 0x1e

    const/16 v26, 0xe

    goto :goto_e

    .line 127
    :cond_b
    move/from16 v20, v1

    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v16, v6

    move/from16 v25, v7

    const/16 v19, 0x1e

    const/16 v26, 0xe

    :goto_e
    add-int/lit8 v6, v16, 0x1

    move/from16 v8, p1

    move/from16 v1, v20

    move/from16 v3, v22

    move/from16 v4, v23

    move/from16 v7, v25

    goto/16 :goto_c

    :cond_c
    move/from16 v20, v1

    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v25, v7

    const/16 v19, 0x1e

    const/16 v26, 0xe

    add-int/lit8 v7, v25, 0x1

    move/from16 v8, p1

    goto/16 :goto_b

    .line 122
    :cond_d
    move/from16 v22, v3

    move/from16 v23, v4

    const/16 v19, 0x1e

    const/16 v26, 0xe

    add-int/lit8 v3, v22, 0x1

    move/from16 v8, p1

    move/from16 v15, v17

    move/from16 v6, v19

    move/from16 v5, v21

    goto/16 :goto_4

    :cond_e
    move/from16 v23, v4

    move/from16 v21, v5

    move/from16 v19, v6

    move/from16 v17, v15

    const/16 v26, 0xe

    add-int/lit8 v4, v23, 0x1

    move/from16 v8, p1

    goto/16 :goto_3

    .line 131
    :cond_f
    iget-object v1, v0, Lcom/cq/popo/ShopItemMatcher;->variants:Ljava/util/Map;

    iget-object v2, v11, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    invoke-interface {v1, v2, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    move/from16 v8, p1

    goto/16 :goto_0

    .line 133
    :cond_10
    return-void
.end method

.method private static resample(Lcom/cq/popo/ShopItemMatcher$Pattern;FFFF)I
    .locals 16

    .line 319
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    .line 320
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v3, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    move/from16 v4, p4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 321
    sub-float v5, p2, v4

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    :goto_0
    iget v12, v1, Lcom/cq/popo/core/RgbImage;->height:I

    add-int/lit8 v12, v12, -0x1

    add-float v13, p2, v4

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v13

    double-to-int v13, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-gt v5, v12, :cond_2

    sub-float v12, p1, v3

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v12, v12

    invoke-static {v6, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    :goto_1
    iget v13, v1, Lcom/cq/popo/core/RgbImage;->width:I

    add-int/lit8 v13, v13, -0x1

    add-float v14, p1, v3

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-int v14, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-gt v12, v13, :cond_1

    .line 322
    int-to-float v13, v12

    sub-float v13, v13, p1

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    div-float/2addr v13, v3

    sub-float v13, v2, v13

    invoke-static {v7, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    int-to-float v14, v5

    sub-float v14, v14, p2

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    div-float/2addr v14, v4

    sub-float v14, v2, v14

    invoke-static {v7, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    mul-float/2addr v13, v14

    iget-object v14, v0, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    iget v15, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v5

    add-int/2addr v15, v12

    aget-boolean v14, v14, v15

    if-nez v14, :cond_0

    goto :goto_2

    :cond_0
    iget-object v14, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v15, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v5

    add-int/2addr v15, v12

    aget v14, v14, v15

    add-float/2addr v9, v13

    shr-int/lit8 v15, v14, 0x10

    and-int/lit16 v15, v15, 0xff

    int-to-float v15, v15

    mul-float/2addr v15, v13

    add-float/2addr v8, v15

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-float v15, v15

    mul-float/2addr v15, v13

    add-float/2addr v10, v15

    and-int/lit16 v14, v14, 0xff

    int-to-float v14, v14

    mul-float/2addr v14, v13

    add-float/2addr v11, v14

    .line 321
    :goto_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 324
    :cond_2
    div-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v1, -0x1000000

    or-int/2addr v0, v1

    div-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    div-float/2addr v11, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method private static score(Lcom/cq/popo/core/RgbImage;IILcom/cq/popo/ShopItemMatcher$Variant;Lcom/cq/popo/ShopItemMatcher$FrameStats;Lcom/cq/popo/ShopItemMatcher$ColorDistances;)[F
    .locals 18

    .line 175
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    iget-wide v5, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->variance:D

    const-wide/16 v7, 0x0

    cmpg-double v5, v5, v7

    const/4 v6, 0x0

    if-gtz v5, :cond_0

    return-object v6

    .line 176
    :cond_0
    nop

    .line 177
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const/4 v9, 0x6

    if-ge v7, v9, :cond_2

    .line 178
    iget-object v9, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->anchors:[I

    aget v9, v9, v7

    iget-object v10, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->ys:[I

    aget v11, v11, v9

    add-int/2addr v11, v2

    iget v12, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v11, v12

    add-int/2addr v11, v1

    iget-object v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->xs:[I

    aget v12, v12, v9

    add-int/2addr v11, v12

    aget v10, v10, v11

    .line 179
    iget-object v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->colors:[I

    aget v9, v11, v9

    invoke-static {v10, v9}, Lcom/cq/popo/ShopItemMatcher;->difference(II)I

    move-result v9

    add-int/2addr v8, v9

    .line 180
    add-int/lit8 v7, v7, 0x1

    mul-int/lit16 v9, v7, 0x87

    if-le v8, v9, :cond_1

    return-object v6

    .line 177
    :cond_1
    goto :goto_0

    .line 182
    :cond_2
    iget v7, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->width:I

    iget v8, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->height:I

    move-object/from16 v10, p4

    invoke-virtual {v10, v1, v2, v7, v8}, Lcom/cq/popo/ShopItemMatcher$FrameStats;->uniform(IIII)Z

    move-result v7

    if-eqz v7, :cond_3

    return-object v6

    .line 186
    :cond_3
    iget v7, v4, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->top:I

    sub-int v7, v2, v7

    iget v8, v4, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->width:I

    mul-int/2addr v7, v8

    add-int/2addr v7, v1

    iget v8, v4, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->left:I

    sub-int/2addr v7, v8

    .line 187
    const/4 v8, 0x0

    const/4 v10, 0x0

    :goto_1
    iget v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v8, v11, :cond_6

    iget-object v11, v4, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->values:[S

    iget-object v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->paletteOffsets:[I

    aget v12, v12, v8

    add-int/2addr v12, v7

    aget-short v11, v11, v12

    iget-object v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->radii:[I

    aget v12, v12, v8

    sub-int/2addr v11, v12

    if-lez v11, :cond_4

    add-int/2addr v10, v11

    :cond_4
    iget v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    mul-int/lit8 v11, v11, 0x4b

    if-le v10, v11, :cond_5

    return-object v6

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 190
    :cond_6
    nop

    .line 191
    const-wide/16 v7, 0x0

    move-wide v10, v7

    const/4 v4, 0x0

    :goto_2
    iget v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v4, v12, :cond_9

    .line 192
    iget-object v12, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v13, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->ys:[I

    aget v13, v13, v4

    add-int/2addr v13, v2

    iget v14, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v14

    add-int/2addr v13, v1

    iget-object v14, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->xs:[I

    aget v14, v14, v4

    add-int/2addr v13, v14

    aget v12, v12, v13

    .line 193
    iget-object v13, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->colors:[I

    aget v13, v13, v4

    invoke-static {v12, v13}, Lcom/cq/popo/ShopItemMatcher;->difference(II)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v10, v12

    add-int/lit8 v4, v4, 0x1

    mul-int/lit16 v12, v4, 0xb4

    int-to-long v12, v12

    cmp-long v12, v10, v12

    if-gtz v12, :cond_8

    iget v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    mul-int/lit8 v12, v12, 0x4b

    int-to-long v12, v12

    cmp-long v12, v10, v12

    if-lez v12, :cond_7

    goto :goto_3

    .line 191
    :cond_7
    goto :goto_2

    .line 193
    :cond_8
    :goto_3
    return-object v6

    .line 195
    :cond_9
    long-to-float v4, v10

    iget v10, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    int-to-float v10, v10

    const/high16 v11, 0x40400000    # 3.0f

    mul-float/2addr v10, v11

    div-float/2addr v4, v10

    const/high16 v10, 0x41c80000    # 25.0f

    cmpl-float v10, v4, v10

    if-lez v10, :cond_a

    return-object v6

    .line 196
    :cond_a
    nop

    .line 197
    move-wide v10, v7

    move-wide v12, v10

    const/4 v14, 0x0

    :goto_4
    iget v15, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    if-ge v14, v15, :cond_b

    .line 198
    iget-object v15, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v5, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->ys:[I

    aget v5, v5, v14

    add-int/2addr v5, v2

    iget v6, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, v6

    add-int/2addr v5, v1

    iget-object v6, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->xs:[I

    aget v6, v6, v14

    add-int/2addr v5, v6

    aget v5, v15, v5

    invoke-static {v5}, Lcom/cq/popo/ShopItemMatcher;->luma(I)I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v10, v5

    mul-long v16, v5, v5

    add-long v7, v7, v16

    iget-object v15, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    aget v15, v15, v14

    move-wide/from16 p4, v10

    int-to-long v9, v15

    mul-long/2addr v5, v9

    add-long/2addr v12, v5

    .line 197
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v10, p4

    const/4 v6, 0x0

    const/4 v9, 0x6

    goto :goto_4

    .line 200
    :cond_b
    long-to-double v5, v7

    long-to-double v7, v10

    mul-double/2addr v7, v7

    iget v9, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    int-to-double v14, v9

    div-double/2addr v7, v14

    sub-double/2addr v5, v7

    .line 202
    iget-wide v7, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->variance:D

    const-wide v14, 0x3fc999999999999aL    # 0.2

    mul-double/2addr v7, v14

    cmpg-double v7, v5, v7

    if-ltz v7, :cond_14

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    cmpg-double v7, v5, v7

    if-gez v7, :cond_c

    const/4 v0, 0x0

    goto/16 :goto_8

    .line 203
    :cond_c
    long-to-double v7, v12

    iget-wide v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->sum:J

    mul-long/2addr v10, v12

    long-to-double v9, v10

    iget v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->count:I

    int-to-double v11, v11

    div-double/2addr v9, v11

    sub-double/2addr v7, v9

    iget-wide v9, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->variance:D

    mul-double/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    div-double/2addr v7, v5

    double-to-float v5, v7

    .line 204
    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_13

    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-nez v6, :cond_13

    const v6, 0x3f333333    # 0.7f

    cmpg-float v6, v5, v6

    if-gez v6, :cond_d

    goto/16 :goto_7

    .line 205
    :cond_d
    nop

    .line 206
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_5
    iget-object v9, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    array-length v9, v9

    if-ge v6, v9, :cond_f

    .line 207
    iget-object v9, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v10, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeY:[I

    aget v10, v10, v6

    add-int/2addr v10, v2

    iget v11, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v10, v11

    add-int/2addr v10, v1

    iget-object v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    aget v11, v11, v6

    add-int/2addr v10, v11

    aget v9, v9, v10

    iget-object v10, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v11, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeOtherY:[I

    aget v11, v11, v6

    add-int/2addr v11, v2

    iget v12, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v11, v12

    add-int/2addr v11, v1

    iget-object v12, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeOtherX:[I

    aget v12, v12, v6

    add-int/2addr v11, v12

    aget v10, v10, v11

    .line 208
    invoke-static {v9, v10}, Lcom/cq/popo/ShopItemMatcher;->difference(II)I

    move-result v9

    add-int/2addr v7, v9

    const/16 v10, 0x36

    if-lt v9, v10, :cond_e

    add-int/lit8 v8, v8, 0x1

    .line 206
    :cond_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 210
    :cond_f
    const v0, 0x3f6b851f    # 0.92f

    cmpl-float v0, v5, v0

    const/4 v1, 0x1

    if-ltz v0, :cond_10

    const/high16 v0, 0x41400000    # 12.0f

    cmpg-float v0, v4, v0

    if-gtz v0, :cond_10

    move v0, v1

    goto :goto_6

    :cond_10
    const/4 v0, 0x0

    .line 211
    :goto_6
    if-nez v0, :cond_12

    iget-object v0, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    array-length v0, v0

    const/4 v2, 0x6

    if-lt v0, v2, :cond_11

    int-to-float v0, v8

    iget-object v2, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    array-length v2, v2

    int-to-float v2, v2

    const v6, 0x3f266666    # 0.65f

    mul-float/2addr v2, v6

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_11

    iget-object v0, v3, Lcom/cq/popo/ShopItemMatcher$Variant;->edgeX:[I

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x48

    if-ge v7, v0, :cond_12

    :cond_11
    const/4 v0, 0x0

    return-object v0

    .line 212
    :cond_12
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v4, v2, v3

    aput v0, v2, v1

    return-object v2

    .line 204
    :cond_13
    :goto_7
    const/4 v0, 0x0

    return-object v0

    .line 202
    :cond_14
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method


# virtual methods
.method public declared-synchronized detections()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Detection;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 55
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/cq/popo/ShopItemMatcher;->last:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 55
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public foregroundMask(Ljava/lang/String;)[Z
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/cq/popo/ShopItemMatcher;->patterns:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/popo/ShopItemMatcher$Pattern;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Z

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    invoke-virtual {p1}, [Z->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Z

    :goto_0
    return-object p1
.end method

.method public declared-synchronized refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;
    .locals 29

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v10, p2

    monitor-enter p0

    .line 63
    :try_start_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lcom/cq/popo/ShopItemMatcher;->last:Ljava/util/List;

    .line 64
    if-eqz v0, :cond_2c

    if-eqz v10, :cond_2c

    iget-object v2, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq v2, v3, :cond_0

    iget-object v2, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-eq v2, v3, :cond_0

    goto/16 :goto_19

    .line 65
    :cond_0
    iget v2, v0, Lcom/cq/popo/core/RgbImage;->width:I

    iget v3, v0, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-direct {v1, v2, v3}, Lcom/cq/popo/ShopItemMatcher;->prepare(II)V

    .line 66
    iget-object v2, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 67
    :goto_0
    iget v3, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v3, v3

    if-eqz v2, :cond_2

    const/high16 v4, 0x3e800000    # 0.25f

    goto :goto_1

    :cond_2
    const v4, 0x3f08f5c3    # 0.535f

    :goto_1
    mul-float/2addr v3, v4

    float-to-int v15, v3

    iget v3, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v3, v3

    const v16, 0x3e947ae1    # 0.29f

    const v17, 0x3e666666    # 0.225f

    if-eqz v2, :cond_3

    move/from16 v4, v16

    goto :goto_2

    :cond_3
    move/from16 v4, v17

    :goto_2
    mul-float/2addr v3, v4

    float-to-int v9, v3

    .line 68
    iget v3, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v3, v3

    const v18, 0x3f1eb852    # 0.62f

    const v19, 0x3f7ae148    # 0.98f

    if-eqz v2, :cond_4

    move/from16 v4, v18

    goto :goto_3

    :cond_4
    move/from16 v4, v19

    :goto_3
    mul-float/2addr v3, v4

    float-to-int v8, v3

    iget v3, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v3, v3

    const v20, 0x3f170a3d    # 0.59f

    const/high16 v21, 0x3f000000    # 0.5f

    if-eqz v2, :cond_5

    move/from16 v2, v20

    goto :goto_4

    :cond_5
    move/from16 v2, v21

    :goto_4
    mul-float/2addr v3, v2

    float-to-int v7, v3

    .line 70
    iget-object v2, v1, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    if-eqz v2, :cond_6

    iget-object v2, v1, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    iget-object v4, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    move-object/from16 v3, p1

    move v5, v15

    move v6, v9

    move/from16 v22, v7

    move v7, v8

    move/from16 v23, v8

    move/from16 v8, v22

    invoke-virtual/range {v2 .. v8}, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->matches(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Screen;IIII)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v0, v1, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    iget-object v0, v0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->detections:Ljava/util/List;

    goto/16 :goto_11

    :cond_6
    move/from16 v22, v7

    move/from16 v23, v8

    .line 72
    :cond_7
    new-instance v24, Lcom/cq/popo/ShopItemMatcher$FrameStats;

    move-object/from16 v2, v24

    move-object/from16 v3, p1

    move v4, v15

    move v5, v9

    move/from16 v6, v23

    move/from16 v7, v22

    invoke-direct/range {v2 .. v7}, Lcom/cq/popo/ShopItemMatcher$FrameStats;-><init>(Lcom/cq/popo/core/RgbImage;IIII)V

    .line 73
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 74
    iget-object v2, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne v2, v3, :cond_8

    sget-object v2, Lcom/cq/popo/ShopItemMatcher;->SHOP:[Ljava/lang/String;

    goto :goto_5

    :cond_8
    sget-object v2, Lcom/cq/popo/ShopItemMatcher;->BUY:[Ljava/lang/String;

    :goto_5
    move-object v7, v2

    array-length v6, v7

    const/4 v5, 0x0

    :goto_6
    if-ge v5, v6, :cond_18

    aget-object v3, v7, v5

    .line 75
    iget-object v2, v1, Lcom/cq/popo/ShopItemMatcher;->variants:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/util/List;

    if-nez v4, :cond_9

    move/from16 v27, v5

    move v13, v6

    move-object v12, v7

    move-object v14, v8

    move/from16 v28, v9

    goto/16 :goto_d

    .line 76
    :cond_9
    const-string v2, "word"

    invoke-virtual {v3, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    iget-object v11, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v13, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v11, v13, :cond_a

    const/4 v11, 0x1

    goto :goto_7

    :cond_a
    const/4 v11, 0x0

    .line 77
    :goto_7
    iget v13, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v13, v13

    if-eqz v11, :cond_c

    if-eqz v2, :cond_b

    const v25, 0x3ed1eb85    # 0.41f

    goto :goto_8

    :cond_b
    const/high16 v25, 0x3e800000    # 0.25f

    goto :goto_8

    :cond_c
    const v25, 0x3f08f5c3    # 0.535f

    :goto_8
    mul-float v13, v13, v25

    float-to-int v13, v13

    .line 78
    iget v14, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v14, v14

    if-eqz v11, :cond_e

    if-eqz v2, :cond_d

    move/from16 v26, v18

    goto :goto_9

    :cond_d
    const v26, 0x3ed70a3d    # 0.42f

    goto :goto_9

    :cond_e
    move/from16 v26, v19

    :goto_9
    mul-float v14, v14, v26

    float-to-int v14, v14

    .line 79
    iget v12, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v12, v12

    const v27, 0x3ebd70a4    # 0.37f

    if-eqz v11, :cond_10

    if-eqz v2, :cond_f

    move/from16 v28, v16

    goto :goto_a

    :cond_f
    move/from16 v28, v27

    goto :goto_a

    :cond_10
    if-eqz v2, :cond_11

    move/from16 v28, v17

    goto :goto_a

    :cond_11
    const v28, 0x3ea8f5c3    # 0.33f

    :goto_a
    mul-float v12, v12, v28

    float-to-int v12, v12

    .line 80
    move/from16 v28, v5

    iget v5, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v5, v5

    if-eqz v11, :cond_13

    if-eqz v2, :cond_12

    goto :goto_b

    :cond_12
    move/from16 v27, v20

    goto :goto_b

    :cond_13
    if-eqz v2, :cond_14

    const v27, 0x3e9a9fbe    # 0.302f

    goto :goto_b

    :cond_14
    move/from16 v27, v21

    :goto_b
    mul-float v5, v5, v27

    float-to-int v5, v5

    .line 81
    move-object/from16 v2, p1

    move/from16 v27, v28

    move/from16 v28, v5

    move v5, v13

    move v13, v6

    move v6, v12

    move-object v12, v7

    move v7, v14

    move-object v14, v8

    move/from16 v8, v28

    move/from16 v28, v9

    move-object/from16 v9, v24

    invoke-static/range {v2 .. v9}, Lcom/cq/popo/ShopItemMatcher;->find(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;Ljava/util/List;IIIILcom/cq/popo/ShopItemMatcher$FrameStats;)Ljava/util/List;

    move-result-object v2

    .line 82
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/ShopItemMatcher$Detection;

    if-nez v11, :cond_16

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v4

    iget v5, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v5, v5

    const v6, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_15

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v4

    iget v5, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v5, v5

    const v6, 0x3f75c28f    # 0.96f

    mul-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gez v4, :cond_15

    :cond_16
    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 74
    :cond_17
    :goto_d
    add-int/lit8 v5, v27, 0x1

    move-object v7, v12

    move v6, v13

    move-object v8, v14

    move/from16 v9, v28

    goto/16 :goto_6

    .line 84
    :cond_18
    move-object v14, v8

    move/from16 v28, v9

    new-instance v2, Lcom/cq/popo/ShopItemMatcher$1;

    invoke-direct {v2, v1}, Lcom/cq/popo/ShopItemMatcher$1;-><init>(Lcom/cq/popo/ShopItemMatcher;)V

    invoke-static {v14, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 85
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_e
    if-ltz v2, :cond_1c

    invoke-interface {v14, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/ShopItemMatcher$Detection;

    iget-object v4, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->template:Ljava/lang/String;

    const-string v5, "word"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_10

    .line 86
    :cond_19
    const/4 v4, 0x0

    :goto_f
    if-ge v4, v2, :cond_1b

    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/ShopItemMatcher$Detection;

    iget-object v6, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->template:Ljava/lang/String;

    const-string v7, "word"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1a

    iget-object v6, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    iget-object v7, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a

    iget v6, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    iget v7, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    sub-float/2addr v6, v7

    const v7, 0x3da3d70a    # 0.08f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_1a

    iget v6, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->x:I

    iget v7, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->x:I

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    if-lt v6, v7, :cond_1a

    iget v6, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->y:I

    iget v7, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->y:I

    sub-int/2addr v7, v8

    if-lt v6, v7, :cond_1a

    iget v6, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->x:I

    iget v7, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->width:I

    add-int/2addr v6, v7

    iget v7, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->x:I

    iget v8, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->width:I

    add-int/2addr v7, v8

    const/4 v8, 0x1

    add-int/2addr v7, v8

    if-gt v6, v7, :cond_1a

    iget v6, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->y:I

    iget v7, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->height:I

    add-int/2addr v6, v7

    iget v7, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->y:I

    iget v5, v5, Lcom/cq/popo/ShopItemMatcher$Detection;->height:I

    add-int/2addr v7, v5

    const/4 v5, 0x1

    add-int/2addr v7, v5

    if-gt v6, v7, :cond_1a

    invoke-interface {v14, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_10

    :cond_1a
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 85
    :cond_1b
    :goto_10
    add-int/lit8 v2, v2, -0x1

    goto :goto_e

    .line 88
    :cond_1c
    new-instance v11, Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    iget-object v4, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    move-object v2, v11

    move-object/from16 v3, p1

    move v5, v15

    move/from16 v6, v28

    move/from16 v7, v23

    move/from16 v8, v22

    move-object v9, v14

    invoke-direct/range {v2 .. v9}, Lcom/cq/popo/ShopItemMatcher$DetectionCache;-><init>(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Screen;IIIILjava/util/List;)V

    iput-object v11, v1, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    .line 89
    iget-object v0, v1, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;

    iget-object v0, v0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->detections:Ljava/util/List;

    .line 93
    :goto_11
    iget-object v2, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v2, v3, :cond_21

    .line 94
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/ShopItemMatcher$Detection;

    iget-object v4, v4, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 96
    :cond_1d
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_1e

    const-string v2, ""

    iput-object v2, v10, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    goto :goto_13

    .line 97
    :cond_1e
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_20

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, v10, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    if-eqz v3, :cond_1f

    iget-object v3, v10, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1f

    iget-object v3, v10, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    const-string v2, ""

    :cond_1f
    iput-object v2, v10, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    .line 98
    :cond_20
    :goto_13
    goto/16 :goto_18

    .line 101
    :cond_21
    const/4 v4, 0x1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/ShopItemMatcher$Detection;

    .line 102
    nop

    .line 103
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_22
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    if-eqz v6, :cond_23

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cq/popo/ShopItemMatcher$Detection;

    iget-object v8, v6, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    iget-object v9, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_22

    invoke-virtual {v6}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v6

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v8

    sub-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v7

    if-gez v6, :cond_22

    move v5, v4

    goto :goto_15

    :cond_23
    const/4 v5, 0x0

    .line 104
    :goto_15
    iget-object v6, v10, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_24
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_25

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cq/popo/core/Observation$Product;

    iget-object v9, v8, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    iget-object v11, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_24

    iget v8, v8, Lcom/cq/popo/core/Observation$Product;->x:F

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v9

    sub-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v7

    if-gez v8, :cond_24

    move v5, v4

    .line 105
    :cond_25
    if-eqz v5, :cond_26

    goto :goto_14

    .line 106
    :cond_26
    nop

    .line 107
    iget-object v5, v10, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_27
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_28

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cq/popo/core/Observation$Product;

    iget-object v8, v6, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    iget-object v9, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_27

    iget v6, v6, Lcom/cq/popo/core/Observation$Product;->x:F

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v8

    sub-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v7

    if-gez v6, :cond_27

    move v5, v4

    goto :goto_16

    :cond_28
    const/4 v5, 0x0

    .line 108
    :goto_16
    if-nez v5, :cond_2a

    iget-object v5, v10, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    new-instance v6, Lcom/cq/popo/core/Observation$Product;

    iget-object v7, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerX()F

    move-result v8

    invoke-virtual {v3}, Lcom/cq/popo/ShopItemMatcher$Detection;->centerY()F

    move-result v9

    iget-object v3, v3, Lcom/cq/popo/ShopItemMatcher$Detection;->template:Ljava/lang/String;

    const-string v11, "word"

    invoke-virtual {v3, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_29

    const/16 v3, 0x2f

    goto :goto_17

    :cond_29
    const/4 v3, 0x0

    :goto_17
    int-to-float v3, v3

    add-float/2addr v9, v3

    invoke-direct {v6, v7, v8, v9}, Lcom/cq/popo/core/Observation$Product;-><init>(Ljava/lang/String;FF)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    :cond_2a
    goto/16 :goto_14

    .line 110
    :cond_2b
    iget-object v2, v10, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    new-instance v3, Lcom/cq/popo/ShopItemMatcher$2;

    invoke-direct {v3, v1}, Lcom/cq/popo/ShopItemMatcher$2;-><init>(Lcom/cq/popo/ShopItemMatcher;)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 112
    :goto_18
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/cq/popo/ShopItemMatcher;->last:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v10

    .line 64
    :cond_2c
    :goto_19
    const/4 v0, 0x0

    :try_start_1
    iput-object v0, v1, Lcom/cq/popo/ShopItemMatcher;->detectionCache:Lcom/cq/popo/ShopItemMatcher$DetectionCache;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v10

    .line 62
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized warmup(II)V
    .locals 0

    monitor-enter p0

    .line 60
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/ShopItemMatcher;->prepare(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 60
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
