.class public final Lcom/cq/popo/ChallengeStageAdapter;
.super Ljava/lang/Object;
.source "ChallengeStageAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/ChallengeStageAdapter$Pattern;,
        Lcom/cq/popo/ChallengeStageAdapter$View;,
        Lcom/cq/popo/ChallengeStageAdapter$Match;
    }
.end annotation


# static fields
.field private static final NAMES:[Ljava/lang/String;

.field private static final ROUTE:Ljava/lang/String; = "eastChallengeRoute"


# instance fields
.field private final patterns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/ChallengeStageAdapter$Pattern;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 12
    const-string v0, "\uc544\uc218\ub77c\uc7a5"

    const-string v1, "\ub2a5\uace1\uc9c0\ubcc0"

    const-string v2, "\ucca9\ucca9\uc0b0\uc911"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/ChallengeStageAdapter;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/ChallengeStageAdapter;->patterns:Ljava/util/Map;

    .line 16
    const-string v8, "boost_on"

    const-string v9, "close"

    const-string v1, "east_region_card"

    const-string v2, "east_stage_title"

    const-string v3, "east_stage1_name"

    const-string v4, "east_stage2_name"

    const-string v5, "east_stage3_name"

    const-string v6, "prepare"

    const-string v7, "prepare_on"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x9

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    .line 17
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/core/RgbImage;

    if-eqz v3, :cond_0

    iget-object v4, p0, Lcom/cq/popo/ChallengeStageAdapter;->patterns:Ljava/util/Map;

    new-instance v5, Lcom/cq/popo/ChallengeStageAdapter$Pattern;

    invoke-direct {v5, v3}, Lcom/cq/popo/ChallengeStageAdapter$Pattern;-><init>(Lcom/cq/popo/core/RgbImage;)V

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 19
    :cond_1
    return-void
.end method

.method static synthetic access$000(I)Z
    .locals 0

    .line 10
    invoke-static {p0}, Lcom/cq/popo/ChallengeStageAdapter;->white(I)Z

    move-result p0

    return p0
.end method

.method private static aligned([Lcom/cq/popo/ChallengeStageAdapter$Match;)Z
    .locals 7

    .line 93
    const/4 v0, 0x0

    aget-object v1, p0, v0

    iget v1, v1, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    const/4 v2, 0x1

    aget-object v3, p0, v2

    iget v3, v3, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v3, 0x9

    if-ge v1, v3, :cond_0

    aget-object v1, p0, v2

    iget v1, v1, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    const/4 v4, 0x2

    aget-object v5, p0, v4

    iget v5, v5, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    sub-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, v3, :cond_0

    aget-object v1, p0, v2

    invoke-virtual {v1}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v1

    aget-object v3, p0, v0

    invoke-virtual {v3}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v3

    sub-float/2addr v1, v3

    const/high16 v3, 0x422c0000    # 43.0f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_0

    aget-object v1, p0, v2

    invoke-virtual {v1}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v1

    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v5

    sub-float/2addr v1, v5

    const/high16 v5, 0x425c0000    # 55.0f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_0

    aget-object v1, p0, v4

    invoke-virtual {v1}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v1

    aget-object v6, p0, v2

    invoke-virtual {v6}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v6

    sub-float/2addr v1, v6

    cmpl-float v1, v1, v3

    if-lez v1, :cond_0

    aget-object v1, p0, v4

    invoke-virtual {v1}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v1

    aget-object p0, p0, v2

    invoke-virtual {p0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result p0

    sub-float/2addr v1, p0

    cmpg-float p0, v1, v5

    if-gez p0, :cond_0

    move v0, v2

    :cond_0
    return v0
.end method

.method private bodyClose(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/ChallengeStageAdapter$Match;
    .locals 19

    .line 156
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/cq/popo/ChallengeStageAdapter;->patterns:Ljava/util/Map;

    const-string v2, "close"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    iget-object v3, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bright:[I

    array-length v3, v3

    const/16 v4, 0xc

    if-ge v3, v4, :cond_0

    goto/16 :goto_9

    .line 157
    :cond_0
    iget-object v3, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    iget-object v5, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v11, v5, Lcom/cq/popo/core/RgbImage;->height:I

    const v5, 0x43b79999    # 367.19998f

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v12

    mul-int v13, v3, v11

    mul-int/lit16 v5, v13, 0x2fd

    int-to-float v5, v5

    const v6, 0x3d23d70a    # 0.04f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 158
    const v5, 0x3f75c28f    # 0.96f

    const/4 v10, 0x0

    :goto_0
    iget v6, v0, Lcom/cq/popo/core/RgbImage;->height:I

    sub-int/2addr v6, v11

    if-gt v10, v6, :cond_b

    const/4 v9, 0x0

    :goto_1
    iget v6, v0, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v6, v3

    if-gt v9, v6, :cond_a

    .line 159
    int-to-float v6, v9

    int-to-float v7, v3

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    add-float/2addr v6, v7

    iget v7, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v7, v7

    const v16, 0x3f59999a    # 0.85f

    mul-float v7, v7, v16

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_1

    int-to-float v6, v10

    int-to-float v7, v11

    div-float/2addr v7, v8

    add-float/2addr v6, v7

    const/high16 v7, 0x42700000    # 60.0f

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_1

    move-object/from16 v16, v2

    move/from16 v17, v9

    move/from16 v18, v10

    goto/16 :goto_7

    .line 160
    :cond_1
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2
    if-ge v6, v4, :cond_3

    iget-object v8, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bright:[I

    iget-object v15, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bright:[I

    array-length v15, v15

    mul-int/2addr v15, v6

    div-int/2addr v15, v4

    aget v8, v8, v15

    iget-object v15, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    div-int v16, v8, v3

    add-int v16, v10, v16

    iget v4, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int v16, v16, v4

    add-int v16, v16, v9

    rem-int v4, v8, v3

    add-int v16, v16, v4

    aget v4, v15, v16

    iget-object v15, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget-object v15, v15, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v8, v15, v8

    invoke-static {v4, v8}, Lcom/cq/popo/ChallengeStageAdapter;->difference(II)I

    move-result v4

    add-int/2addr v7, v4

    if-le v7, v12, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v6, v6, 0x1

    const/16 v4, 0xc

    goto :goto_2

    :cond_3
    :goto_3
    if-le v7, v12, :cond_4

    move-object/from16 v16, v2

    move/from16 v17, v9

    move/from16 v18, v10

    goto/16 :goto_7

    .line 161
    :cond_4
    const/4 v4, 0x0

    const/4 v15, 0x0

    :goto_4
    if-ge v4, v11, :cond_7

    if-gt v15, v14, :cond_7

    const/4 v6, 0x0

    :goto_5
    if-ge v6, v3, :cond_6

    iget-object v7, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v8, v10, v4

    move-object/from16 v16, v2

    iget v2, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v8, v2

    add-int/2addr v8, v9

    add-int/2addr v8, v6

    aget v2, v7, v8

    iget-object v7, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget-object v7, v7, Lcom/cq/popo/core/RgbImage;->pixels:[I

    mul-int v8, v4, v3

    add-int/2addr v8, v6

    aget v7, v7, v8

    invoke-static {v2, v7}, Lcom/cq/popo/ChallengeStageAdapter;->difference(II)I

    move-result v2

    add-int/2addr v15, v2

    if-le v15, v14, :cond_5

    goto :goto_6

    :cond_5
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v16

    goto :goto_5

    :cond_6
    move-object/from16 v16, v2

    :goto_6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v16

    goto :goto_4

    :cond_7
    move-object/from16 v16, v2

    .line 162
    int-to-float v2, v15

    int-to-float v4, v13

    const v6, 0x443f4000    # 765.0f

    mul-float/2addr v4, v6

    div-float/2addr v2, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v2

    cmpl-float v2, v4, v5

    if-lez v2, :cond_9

    new-instance v2, Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-object v5, v2

    move v6, v9

    move v7, v10

    move v8, v3

    move/from16 v17, v9

    move v9, v11

    move/from16 v18, v10

    move v10, v4

    invoke-direct/range {v5 .. v10}, Lcom/cq/popo/ChallengeStageAdapter$Match;-><init>(IIIIF)V

    if-nez v15, :cond_8

    return-object v2

    :cond_8
    move v5, v4

    goto :goto_8

    :cond_9
    move/from16 v17, v9

    move/from16 v18, v10

    .line 158
    :goto_7
    move-object/from16 v2, v16

    :goto_8
    add-int/lit8 v9, v17, 0x1

    move/from16 v10, v18

    const/16 v4, 0xc

    goto/16 :goto_1

    :cond_a
    move-object/from16 v16, v2

    move/from16 v18, v10

    add-int/lit8 v10, v18, 0x1

    const/16 v4, 0xc

    goto/16 :goto_0

    .line 164
    :cond_b
    return-object v2

    .line 156
    :cond_c
    :goto_9
    return-object v2
.end method

.method private color(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIIIF)Lcom/cq/popo/ChallengeStageAdapter$Match;
    .locals 17

    .line 168
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/cq/popo/ChallengeStageAdapter;->patterns:Ljava/util/Map;

    move-object/from16 v2, p2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 169
    :cond_0
    iget-object v3, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    iget-object v4, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v10, v4, Lcom/cq/popo/core/RgbImage;->height:I

    .line 170
    const/4 v11, 0x0

    move/from16 v4, p4

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v12, v4

    move-object v4, v2

    move/from16 v2, p7

    :goto_0
    iget v5, v0, Lcom/cq/popo/core/RgbImage;->height:I

    move/from16 v13, p6

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v5, v10

    if-gt v12, v5, :cond_5

    move/from16 v14, p3

    invoke-static {v11, v14}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v15, v5

    :goto_1
    iget v5, v0, Lcom/cq/popo/core/RgbImage;->width:I

    move/from16 v9, p5

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v5, v3

    if-gt v15, v5, :cond_4

    .line 171
    move v5, v11

    move v6, v5

    :goto_2
    if-ge v5, v10, :cond_2

    move v7, v11

    :goto_3
    if-ge v7, v3, :cond_1

    iget-object v8, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v16, v12, v5

    iget v11, v0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int v16, v16, v11

    add-int v16, v16, v15

    add-int v16, v16, v7

    aget v8, v8, v16

    iget-object v11, v1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget-object v11, v11, Lcom/cq/popo/core/RgbImage;->pixels:[I

    mul-int v16, v5, v3

    add-int v16, v16, v7

    aget v11, v11, v16

    shr-int/lit8 v0, v8, 0x10

    and-int/lit16 v0, v0, 0xff

    move-object/from16 p2, v1

    shr-int/lit8 v1, v11, 0x10

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    shr-int/lit8 v1, v8, 0x8

    and-int/lit16 v1, v1, 0xff

    move-object/from16 p4, v4

    shr-int/lit8 v4, v11, 0x8

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    and-int/lit16 v1, v8, 0xff

    and-int/lit16 v4, v11, 0xff

    sub-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v6, v0

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v4, p4

    const/4 v11, 0x0

    goto :goto_3

    :cond_1
    move-object/from16 p2, v1

    move-object/from16 p4, v4

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p1

    const/4 v11, 0x0

    goto :goto_2

    .line 172
    :cond_2
    move-object/from16 p2, v1

    move-object/from16 p4, v4

    int-to-float v0, v6

    mul-int v1, v3, v10

    int-to-float v1, v1

    const v4, 0x443f4000    # 765.0f

    mul-float/2addr v1, v4

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    cmpl-float v0, v1, v2

    if-lez v0, :cond_3

    new-instance v0, Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-object v4, v0

    move v5, v15

    move v6, v12

    move v7, v3

    move v8, v10

    move v9, v1

    invoke-direct/range {v4 .. v9}, Lcom/cq/popo/ChallengeStageAdapter$Match;-><init>(IIIIF)V

    move v2, v1

    goto :goto_4

    :cond_3
    move-object/from16 v4, p4

    .line 170
    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v11, 0x0

    goto/16 :goto_1

    :cond_4
    move-object/from16 p2, v1

    move-object/from16 p4, v4

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p1

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 174
    :cond_5
    return-object v4
.end method

.method private static difference(II)I
    .locals 3

    .line 166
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

.method private static fitText(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;[Lcom/cq/popo/ChallengeStageAdapter$Match;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;
    .locals 29

    .line 126
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    .line 127
    array-length v12, v11

    const/4 v0, 0x0

    const v1, 0x3f570a3d    # 0.84f

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v12, :cond_13

    aget-object v15, v11, v14

    if-eqz v15, :cond_12

    iget-object v2, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->height:I

    const/4 v8, 0x1

    sub-int/2addr v2, v8

    move v7, v2

    :goto_1
    iget-object v2, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->height:I

    add-int/2addr v2, v8

    if-gt v7, v2, :cond_12

    iget-object v2, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->width:I

    add-int/lit8 v2, v2, -0x3

    move v6, v2

    :goto_2
    iget-object v2, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->width:I

    add-int/lit8 v2, v2, 0x3

    if-gt v6, v2, :cond_11

    .line 128
    iget v2, v15, Lcom/cq/popo/ChallengeStageAdapter$Match;->y:I

    add-int/lit8 v2, v2, -0x2

    move v5, v2

    :goto_3
    iget v2, v15, Lcom/cq/popo/ChallengeStageAdapter$Match;->y:I

    add-int/lit8 v2, v2, 0x2

    if-gt v5, v2, :cond_10

    iget v2, v15, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    add-int/lit8 v2, v2, -0x2

    move v4, v2

    :goto_4
    iget v2, v15, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    add-int/lit8 v2, v2, 0x2

    if-gt v4, v2, :cond_f

    .line 129
    move/from16 v3, p3

    if-lt v4, v3, :cond_e

    move/from16 v2, p4

    if-lt v5, v2, :cond_e

    add-int v13, v4, v6

    iget v8, v9, Lcom/cq/popo/core/RgbImage;->width:I

    move/from16 v11, p5

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-gt v13, v8, :cond_d

    add-int v8, v5, v7

    iget v13, v9, Lcom/cq/popo/core/RgbImage;->height:I

    move/from16 v9, p6

    invoke-static {v13, v9}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-le v8, v13, :cond_0

    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    const/16 v18, 0x1

    goto/16 :goto_d

    .line 130
    :cond_0
    const/4 v13, 0x0

    :goto_5
    const/4 v8, 0x1

    if-gt v13, v8, :cond_c

    move-object/from16 v16, v0

    move/from16 v17, v1

    const/4 v1, 0x0

    :goto_6
    const/4 v0, 0x5

    if-gt v1, v0, :cond_b

    .line 131
    const/4 v0, 0x0

    const/4 v9, 0x0

    :goto_7
    const/16 v8, 0x18

    const/high16 v19, 0x3f000000    # 0.5f

    if-ge v0, v8, :cond_2

    iget-object v8, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    move/from16 v21, v1

    iget-object v1, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v1, v1

    mul-int/2addr v1, v0

    const/16 v20, 0x18

    div-int/lit8 v1, v1, 0x18

    aget v8, v8, v1

    int-to-float v1, v13

    mul-float v19, v19, v1

    move/from16 v20, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move v3, v4

    move/from16 v22, v4

    move v4, v5

    move/from16 v23, v5

    move v5, v6

    move/from16 v24, v6

    move v6, v7

    move/from16 v25, v7

    move/from16 v7, v21

    const/16 v18, 0x1

    move/from16 v8, v19

    invoke-static/range {v0 .. v8}, Lcom/cq/popo/ChallengeStageAdapter;->fittedPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIIF)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 v9, v9, 0x1

    :cond_1
    add-int/lit8 v0, v20, 0x1

    move/from16 v3, p3

    move/from16 v2, p4

    move/from16 v8, v18

    move/from16 v1, v21

    move/from16 v4, v22

    move/from16 v5, v23

    move/from16 v6, v24

    move/from16 v7, v25

    goto :goto_7

    :cond_2
    move/from16 v21, v1

    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    const/16 v18, 0x1

    const/16 v0, 0x12

    if-ge v9, v0, :cond_3

    goto/16 :goto_c

    .line 132
    :cond_3
    iget-object v9, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v8, v9

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_8
    if-ge v7, v8, :cond_5

    aget v2, v9, v7

    int-to-float v0, v13

    mul-float v20, v0, v19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v22

    move/from16 v4, v23

    move/from16 v5, v24

    move-object/from16 v26, v9

    move v9, v6

    move/from16 v6, v25

    move/from16 v27, v7

    move/from16 v7, v21

    move/from16 v28, v8

    move/from16 v8, v20

    invoke-static/range {v0 .. v8}, Lcom/cq/popo/ChallengeStageAdapter;->fittedPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIIF)Z

    move-result v0

    if-eqz v0, :cond_4

    add-int/lit8 v6, v9, 0x1

    goto :goto_9

    :cond_4
    move v6, v9

    :goto_9
    add-int/lit8 v7, v27, 0x1

    move-object/from16 v9, v26

    move/from16 v8, v28

    goto :goto_8

    .line 133
    :cond_5
    move v9, v6

    int-to-float v0, v9

    iget-object v1, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v1, v1

    int-to-float v1, v1

    div-float v9, v0, v1

    const v0, 0x3f51eb85    # 0.82f

    cmpg-float v0, v9, v0

    if-gez v0, :cond_6

    goto/16 :goto_c

    .line 134
    :cond_6
    iget-object v8, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bg:[I

    array-length v7, v8

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_a
    if-ge v6, v7, :cond_8

    aget v2, v8, v6

    int-to-float v0, v13

    mul-float v20, v0, v19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v22

    move/from16 v4, v23

    move v11, v5

    move/from16 v5, v24

    move/from16 v26, v6

    move/from16 v6, v25

    move/from16 v27, v7

    move/from16 v7, v21

    move-object/from16 v28, v8

    move/from16 v8, v20

    invoke-static/range {v0 .. v8}, Lcom/cq/popo/ChallengeStageAdapter;->fittedPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIIF)Z

    move-result v0

    if-nez v0, :cond_7

    add-int/lit8 v5, v11, 0x1

    goto :goto_b

    :cond_7
    move v5, v11

    :goto_b
    add-int/lit8 v6, v26, 0x1

    move/from16 v11, p5

    move/from16 v7, v27

    move-object/from16 v8, v28

    goto :goto_a

    .line 135
    :cond_8
    move v11, v5

    int-to-float v0, v11

    iget-object v1, v10, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bg:[I

    array-length v1, v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v9, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v0

    add-float/2addr v9, v1

    .line 136
    const v1, 0x3f428f5c    # 0.76f

    cmpg-float v0, v0, v1

    if-lez v0, :cond_a

    cmpg-float v0, v9, v17

    if-lez v0, :cond_a

    int-to-float v0, v13

    mul-float v7, v0, v19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v4, v24

    move/from16 v5, v25

    move/from16 v6, v21

    invoke-static/range {v0 .. v7}, Lcom/cq/popo/ChallengeStageAdapter;->glyphsPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIF)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_c

    .line 137
    :cond_9
    new-instance v0, Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-object v2, v0

    move/from16 v3, v22

    move/from16 v4, v23

    move/from16 v5, v24

    move/from16 v6, v25

    move v7, v9

    invoke-direct/range {v2 .. v7}, Lcom/cq/popo/ChallengeStageAdapter$Match;-><init>(IIIIF)V

    move-object/from16 v16, v0

    move/from16 v17, v9

    .line 130
    :cond_a
    :goto_c
    add-int/lit8 v1, v21, 0x5

    move/from16 v3, p3

    move/from16 v2, p4

    move/from16 v11, p5

    move/from16 v9, p6

    move/from16 v8, v18

    move/from16 v4, v22

    move/from16 v5, v23

    move/from16 v6, v24

    move/from16 v7, v25

    goto/16 :goto_6

    :cond_b
    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v18, v8

    add-int/lit8 v13, v13, 0x1

    move/from16 v3, p3

    move/from16 v2, p4

    move/from16 v11, p5

    move/from16 v9, p6

    move-object/from16 v0, v16

    move/from16 v1, v17

    goto/16 :goto_5

    :cond_c
    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v18, v8

    goto :goto_d

    .line 129
    :cond_d
    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    const/16 v18, 0x1

    goto :goto_d

    :cond_e
    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v18, v8

    .line 128
    :goto_d
    add-int/lit8 v4, v22, 0x1

    move-object/from16 v9, p0

    move-object/from16 v11, p2

    move/from16 v8, v18

    move/from16 v5, v23

    move/from16 v6, v24

    move/from16 v7, v25

    goto/16 :goto_4

    :cond_f
    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v18, v8

    add-int/lit8 v5, v23, 0x1

    move-object/from16 v9, p0

    move-object/from16 v11, p2

    goto/16 :goto_3

    .line 127
    :cond_10
    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v18, v8

    add-int/lit8 v6, v24, 0x1

    move-object/from16 v9, p0

    move-object/from16 v11, p2

    goto/16 :goto_2

    :cond_11
    move/from16 v25, v7

    move/from16 v18, v8

    add-int/lit8 v7, v25, 0x1

    move-object/from16 v9, p0

    move-object/from16 v11, p2

    goto/16 :goto_1

    :cond_12
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v9, p0

    move-object/from16 v11, p2

    goto/16 :goto_0

    .line 140
    :cond_13
    return-object v0
.end method

.method private static fittedPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIIF)Z
    .locals 6

    .line 146
    int-to-float v0, p3

    iget-object v1, p1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    rem-int v1, p2, v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    int-to-float v3, p5

    mul-float/2addr v1, v3

    iget-object v3, p1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    sub-float/2addr v0, v2

    int-to-float v1, p4

    iget-object v3, p1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    div-int/2addr p2, v3

    int-to-float p2, p2

    add-float/2addr p2, v2

    int-to-float v3, p6

    mul-float/2addr p2, v3

    iget-object p1, p1, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float p1, p1

    div-float/2addr p2, p1

    add-float/2addr v1, p2

    sub-float/2addr v1, v2

    add-float/2addr v1, p8

    .line 147
    add-int/2addr p5, p3

    add-int/lit8 p5, p5, -0x1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    invoke-static {p5, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/lit8 p2, p1, 0x1

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    add-int/2addr p6, p4

    add-int/lit8 p6, p6, -0x1

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int p3, v2

    invoke-static {p6, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-static {p4, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    add-int/lit8 p4, p3, 0x1

    invoke-static {p6, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 148
    int-to-float p5, p1

    sub-float/2addr v0, p5

    const/4 p5, 0x0

    invoke-static {p5, v0}, Ljava/lang/Math;->max(FF)F

    move-result p6

    int-to-float p8, p3

    sub-float/2addr v1, p8

    invoke-static {p5, v1}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 149
    const/4 p8, 0x0

    move v0, p8

    :goto_0
    const/16 v1, 0x10

    if-gt p8, v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v2, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v2, p3

    add-int/2addr v2, p1

    aget v1, v1, v2

    shr-int/2addr v1, p8

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, p6

    mul-float/2addr v1, v3

    iget-object v4, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v5, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, p3

    add-int/2addr v5, p2

    aget v4, v4, v5

    shr-int/2addr v4, p8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, p6

    add-float/2addr v1, v4

    iget-object v4, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v5, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, p4

    add-int/2addr v5, p1

    aget v4, v4, v5

    shr-int/2addr v4, p8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, v3

    iget-object v3, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v5, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, p4

    add-int/2addr v5, p2

    aget v3, v3, v5

    shr-int/2addr v3, p8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p6

    add-float/2addr v4, v3

    sub-float/2addr v2, p5

    mul-float/2addr v1, v2

    mul-float/2addr v4, p5

    add-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/2addr v1, p8

    or-int/2addr v0, v1

    add-int/lit8 p8, p8, 0x8

    goto :goto_0

    .line 150
    :cond_0
    invoke-static {v0, p7}, Lcom/cq/popo/ChallengeStageAdapter;->present(II)Z

    move-result p0

    return p0
.end method

.method private static glyphsPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIF)Z
    .locals 17

    .line 143
    move-object/from16 v9, p1

    iget-object v10, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->glyphs:[[I

    array-length v11, v10

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v11, :cond_3

    aget-object v14, v10, v13

    array-length v15, v14

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v15, :cond_1

    aget v2, v14, v8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move v12, v7

    move/from16 v7, p6

    move/from16 v16, v8

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/cq/popo/ChallengeStageAdapter;->fittedPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIIF)Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 v7, v12, 0x1

    goto :goto_2

    :cond_0
    move v7, v12

    :goto_2
    add-int/lit8 v8, v16, 0x1

    goto :goto_1

    :cond_1
    move v12, v7

    int-to-float v0, v12

    array-length v1, v14

    int-to-float v1, v1

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v0, 0x0

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method private static observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;
    .locals 1

    .line 91
    new-instance v0, Lcom/cq/popo/core/Observation;

    invoke-direct {v0, p1}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    iget p1, p0, Lcom/cq/popo/core/Observation;->width:F

    iput p1, v0, Lcom/cq/popo/core/Observation;->width:F

    iget p0, p0, Lcom/cq/popo/core/Observation;->height:F

    iput p0, v0, Lcom/cq/popo/core/Observation;->height:F

    return-object v0
.end method

.method private static popup(Lcom/cq/popo/core/Observation;Lcom/cq/popo/ChallengeStageAdapter$View;Lcom/cq/popo/ChallengeStageAdapter$Match;)Lcom/cq/popo/core/Observation;
    .locals 1

    .line 92
    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {p0, v0}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p0

    const-string v0, "eastChallengeRoute"

    invoke-virtual {p0, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object p0

    invoke-virtual {p2}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/cq/popo/ChallengeStageAdapter$View;->x(F)F

    move-result v0

    invoke-virtual {p2}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/cq/popo/ChallengeStageAdapter$View;->y(F)F

    move-result p1

    const-string p2, "close"

    invoke-virtual {p0, p2, v0, p1}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    move-result-object p0

    return-object p0
.end method

.method private static present(I)Z
    .locals 3

    .line 97
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    const/16 v2, 0x9b

    if-le v0, v2, :cond_0

    const/16 v2, 0x96

    if-le v1, v2, :cond_0

    const/16 v2, 0x78

    if-le p0, v2, :cond_0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int/2addr v2, p0

    const/16 p0, 0x55

    if-ge v2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static present(II)Z
    .locals 3

    .line 98
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    rsub-int v2, p1, 0x9b

    if-le v0, v2, :cond_0

    rsub-int v2, p1, 0x96

    if-le v1, v2, :cond_0

    rsub-int/lit8 p1, p1, 0x78

    if-le p0, p1, :cond_0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int/2addr p1, p0

    const/16 p0, 0x55

    if-ge p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static relabel(Lcom/cq/popo/core/Action;Lcom/cq/popo/core/Observation;I)Lcom/cq/popo/core/Action;
    .locals 4

    .line 81
    const/4 v0, 0x4

    if-lt p2, v0, :cond_4

    const/4 v1, 0x6

    if-gt p2, v1, :cond_4

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    const-string v1, "eastChallengeRoute"

    invoke-virtual {p1, v1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 82
    :cond_0
    iget-object v1, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    if-ne v1, v2, :cond_2

    .line 83
    iget-object v1, p0, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v2, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-ne v1, v2, :cond_1

    iget p1, p0, Lcom/cq/popo/core/Action;->x:F

    iget p2, p0, Lcom/cq/popo/core/Action;->y:F

    iget v0, p0, Lcom/cq/popo/core/Action;->x2:F

    iget p0, p0, Lcom/cq/popo/core/Action;->y2:F

    const-string v1, "\ub3c4\uc804 \ubaa9\ub85d\uc5d0\uc11c \ud63c\ub780\ud55c \ub3d9\ubd80 \uc0bc\uad6d \ucc3e\uae30"

    invoke-static {p1, p2, v0, p0, v1}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p0

    return-object p0

    .line 84
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v2, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    if-ne v1, v2, :cond_2

    const-string v1, "judgement"

    iget-object v2, p0, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p1, p0, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    new-instance p2, Lcom/cq/popo/core/Observation$Point;

    iget v0, p0, Lcom/cq/popo/core/Action;->x:F

    iget p0, p0, Lcom/cq/popo/core/Action;->y:F

    invoke-direct {p2, v0, p0}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    const-string p0, "\ub3c4\uc804 \u2192 \ud63c\ub780\ud55c \ub3d9\ubd80 \uc0bc\uad6d \uce74\ub4dc \uc120\ud0dd"

    invoke-static {p1, p2, p0}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p0

    return-object p0

    .line 86
    :cond_2
    iget-object p1, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    if-ne p1, v1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stage"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 v1, p2, -0x3

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 87
    iget-object p1, p0, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    new-instance v2, Lcom/cq/popo/core/Observation$Point;

    iget v3, p0, Lcom/cq/popo/core/Action;->x:F

    iget p0, p0, Lcom/cq/popo/core/Action;->y:F

    invoke-direct {v2, v3, p0}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STAGE 0"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/cq/popo/ChallengeStageAdapter;->NAMES:[Ljava/lang/String;

    sub-int/2addr p2, v0

    aget-object p2, v1, p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " \uc120\ud0dd"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v2, p0}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p0

    return-object p0

    .line 88
    :cond_3
    return-object p0

    .line 81
    :cond_4
    :goto_0
    return-object p0
.end method

.method private static seed([Lcom/cq/popo/ChallengeStageAdapter$Match;Lcom/cq/popo/ChallengeStageAdapter$Match;)V
    .locals 4

    .line 121
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    aget-object v2, p0, v1

    if-eqz v2, :cond_1

    aget-object v2, p0, v1

    iget v2, v2, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    iget v3, p1, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    aget-object v2, p0, v1

    iget v2, v2, Lcom/cq/popo/ChallengeStageAdapter$Match;->y:I

    iget v3, p1, Lcom/cq/popo/ChallengeStageAdapter$Match;->y:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x5

    if-ge v2, v3, :cond_1

    iget v0, p1, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    aget-object v2, p0, v1

    iget v2, v2, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    aput-object p1, p0, v1

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 122
    :cond_2
    const/4 v1, 0x1

    :goto_1
    array-length v2, p0

    if-ge v1, v2, :cond_5

    aget-object v2, p0, v0

    if-eqz v2, :cond_4

    aget-object v2, p0, v1

    if-eqz v2, :cond_3

    aget-object v2, p0, v1

    iget v2, v2, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    aget-object v3, p0, v0

    iget v3, v3, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4

    :cond_3
    move v0, v1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 123
    :cond_5
    aget-object v1, p0, v0

    if-eqz v1, :cond_6

    iget v1, p1, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    aget-object v2, p0, v0

    iget v2, v2, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_7

    :cond_6
    aput-object p1, p0, v0

    .line 124
    :cond_7
    return-void
.end method

.method public static stageSelection(Lcom/cq/popo/core/Observation;)Z
    .locals 2

    .line 77
    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_1

    const-string v0, "eastChallengeRoute"

    invoke-virtual {p0, v0}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private text(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;
    .locals 22

    .line 102
    move-object/from16 v8, p1

    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/cq/popo/ChallengeStageAdapter;->patterns:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;

    const/4 v1, 0x0

    if-eqz v9, :cond_16

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v2, v2

    const/16 v10, 0xc

    if-lt v2, v10, :cond_16

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bg:[I

    array-length v2, v2

    if-ge v2, v10, :cond_0

    goto/16 :goto_e

    .line 103
    :cond_0
    const-string v2, "east_region_card"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v2, "east_stage_title"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v11, :cond_2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v13, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v2, 0x1

    move v13, v2

    :goto_1
    if-eqz v13, :cond_3

    const/4 v2, 0x3

    new-array v2, v2, [Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-object v14, v2

    goto :goto_2

    :cond_3
    move-object v14, v1

    .line 104
    :goto_2
    const-string v2, "_name"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_3

    :cond_4
    const v0, 0x3f570a3d    # 0.84f

    .line 105
    :goto_3
    move/from16 v15, p4

    :goto_4
    iget v2, v8, Lcom/cq/popo/core/RgbImage;->height:I

    move/from16 v7, p6

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v3, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->height:I

    sub-int/2addr v2, v3

    if-gt v15, v2, :cond_13

    move/from16 v16, v0

    move-object/from16 v17, v1

    move/from16 v1, p3

    :goto_5
    iget v0, v8, Lcom/cq/popo/core/RgbImage;->width:I

    move/from16 v6, p5

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v0, v2

    if-gt v1, v0, :cond_12

    .line 106
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_6
    const/16 v3, 0x18

    if-ge v0, v3, :cond_6

    iget-object v4, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    iget-object v5, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v5, v5

    mul-int/2addr v5, v0

    div-int/2addr v5, v3

    aget v3, v4, v5

    iget-object v4, v8, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v5, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v5, v5, Lcom/cq/popo/core/RgbImage;->width:I

    div-int v5, v3, v5

    add-int/2addr v5, v15

    iget v12, v8, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, v12

    add-int/2addr v5, v1

    iget-object v12, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v12, v12, Lcom/cq/popo/core/RgbImage;->width:I

    rem-int/2addr v3, v12

    add-int/2addr v5, v3

    aget v3, v4, v5

    invoke-static {v3}, Lcom/cq/popo/ChallengeStageAdapter;->present(I)Z

    move-result v3

    if-eqz v3, :cond_5

    add-int/lit8 v2, v2, 0x1

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_6
    if-ge v2, v10, :cond_7

    move v10, v1

    goto/16 :goto_c

    .line 107
    :cond_7
    iget-object v0, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_7
    if-ge v3, v2, :cond_9

    aget v5, v0, v3

    iget-object v12, v8, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v10, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v10, v10, Lcom/cq/popo/core/RgbImage;->width:I

    div-int v10, v5, v10

    add-int/2addr v10, v15

    move-object/from16 p2, v0

    iget v0, v8, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v10, v0

    add-int/2addr v10, v1

    iget-object v0, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v0, v0, Lcom/cq/popo/core/RgbImage;->width:I

    rem-int/2addr v5, v0

    add-int/2addr v10, v5

    aget v0, v12, v10

    invoke-static {v0}, Lcom/cq/popo/ChallengeStageAdapter;->present(I)Z

    move-result v0

    if-eqz v0, :cond_8

    add-int/lit8 v4, v4, 0x1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p2

    const/16 v10, 0xc

    goto :goto_7

    .line 108
    :cond_9
    int-to-float v0, v4

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    array-length v2, v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    if-eqz v11, :cond_a

    const v2, 0x3f2e147b    # 0.68f

    goto :goto_8

    :cond_a
    const v2, 0x3f47ae14    # 0.78f

    :goto_8
    cmpg-float v2, v0, v2

    if-gez v2, :cond_b

    move v10, v1

    goto/16 :goto_c

    .line 109
    :cond_b
    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bg:[I

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_9
    if-ge v4, v3, :cond_d

    aget v12, v2, v4

    iget-object v10, v8, Lcom/cq/popo/core/RgbImage;->pixels:[I

    move-object/from16 v18, v2

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v2, v2, Lcom/cq/popo/core/RgbImage;->width:I

    div-int v2, v12, v2

    add-int/2addr v2, v15

    move/from16 v19, v3

    iget v3, v8, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v2, v3

    add-int/2addr v2, v1

    iget-object v3, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    rem-int/2addr v12, v3

    add-int/2addr v2, v12

    aget v2, v10, v2

    invoke-static {v2}, Lcom/cq/popo/ChallengeStageAdapter;->present(I)Z

    move-result v2

    if-nez v2, :cond_c

    add-int/lit8 v5, v5, 0x1

    :cond_c
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v18

    move/from16 v3, v19

    goto :goto_9

    .line 110
    :cond_d
    int-to-float v2, v5

    iget-object v3, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bg:[I

    array-length v3, v3

    int-to-float v3, v3

    div-float v10, v2, v3

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v0

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v10

    add-float v12, v2, v3

    .line 111
    const v18, 0x3f3ae148    # 0.73f

    if-eqz v13, :cond_e

    const v2, 0x3f1eb852    # 0.62f

    cmpl-float v2, v10, v2

    if-lez v2, :cond_e

    cmpl-float v2, v12, v18

    if-lez v2, :cond_e

    new-instance v5, Lcom/cq/popo/ChallengeStageAdapter$Match;

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v4, v2, Lcom/cq/popo/core/RgbImage;->width:I

    iget-object v2, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v3, v2, Lcom/cq/popo/core/RgbImage;->height:I

    move-object v2, v5

    move/from16 v19, v3

    move v3, v1

    move/from16 v20, v4

    move v4, v15

    move/from16 v21, v1

    move-object v1, v5

    move/from16 v5, v20

    move/from16 v6, v19

    move v7, v12

    invoke-direct/range {v2 .. v7}, Lcom/cq/popo/ChallengeStageAdapter$Match;-><init>(IIIIF)V

    invoke-static {v14, v1}, Lcom/cq/popo/ChallengeStageAdapter;->seed([Lcom/cq/popo/ChallengeStageAdapter$Match;Lcom/cq/popo/ChallengeStageAdapter$Match;)V

    goto :goto_a

    :cond_e
    move/from16 v21, v1

    .line 112
    :goto_a
    const v1, 0x3f47ae14    # 0.78f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_10

    cmpl-float v0, v10, v18

    if-lez v0, :cond_10

    cmpl-float v0, v12, v16

    if-lez v0, :cond_10

    if-eqz v11, :cond_f

    iget-object v0, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v4, v0, Lcom/cq/popo/core/RgbImage;->width:I

    iget-object v0, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v5, v0, Lcom/cq/popo/core/RgbImage;->height:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p1

    move/from16 v10, v21

    move-object v1, v9

    move v2, v10

    move v3, v15

    invoke-static/range {v0 .. v7}, Lcom/cq/popo/ChallengeStageAdapter;->glyphsPresent(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;IIIIIF)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_b

    :cond_f
    move/from16 v10, v21

    :goto_b
    new-instance v17, Lcom/cq/popo/ChallengeStageAdapter$Match;

    iget-object v0, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v5, v0, Lcom/cq/popo/core/RgbImage;->width:I

    iget-object v0, v9, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget v6, v0, Lcom/cq/popo/core/RgbImage;->height:I

    move-object/from16 v2, v17

    move v3, v10

    move v4, v15

    move v7, v12

    invoke-direct/range {v2 .. v7}, Lcom/cq/popo/ChallengeStageAdapter$Match;-><init>(IIIIF)V

    move/from16 v16, v12

    goto :goto_c

    :cond_10
    move/from16 v10, v21

    .line 105
    :cond_11
    :goto_c
    add-int/lit8 v1, v10, 0x1

    move/from16 v7, p6

    const/16 v10, 0xc

    goto/16 :goto_5

    :cond_12
    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v16

    move-object/from16 v1, v17

    const/16 v10, 0xc

    goto/16 :goto_4

    .line 114
    :cond_13
    if-nez v1, :cond_15

    if-nez v13, :cond_14

    goto :goto_d

    :cond_14
    move-object/from16 v0, p1

    move-object v1, v9

    move-object v2, v14

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lcom/cq/popo/ChallengeStageAdapter;->fitText(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ChallengeStageAdapter$Pattern;[Lcom/cq/popo/ChallengeStageAdapter$Match;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v1

    :cond_15
    :goto_d
    return-object v1

    .line 102
    :cond_16
    :goto_e
    return-object v1
.end method

.method private static white(I)Z
    .locals 3

    .line 94
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    const/16 v2, 0xa5

    if-le v0, v2, :cond_0

    const/16 v2, 0xa0

    if-le v1, v2, :cond_0

    const/16 v2, 0x82

    if-le p0, v2, :cond_0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int/2addr v2, p0

    const/16 p0, 0x55

    if-ge v2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static yellow(Lcom/cq/popo/core/RgbImage;II)Z
    .locals 10

    .line 99
    add-int/lit8 v0, p2, -0x3

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v2, v1

    move v3, v2

    :goto_0
    iget v4, p0, Lcom/cq/popo/core/RgbImage;->height:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    add-int/lit8 v6, p2, 0x3

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-gt v0, v4, :cond_2

    add-int/lit8 v4, p1, -0x3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_1
    iget v6, p0, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v6, v5

    add-int/lit8 v7, p1, 0x3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-gt v4, v6, :cond_1

    iget-object v6, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v7, v0

    add-int/2addr v7, v4

    aget v6, v6, v7

    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v2, v2, 0x1

    const/16 v9, 0x96

    if-le v7, v9, :cond_0

    const/16 v9, 0x78

    if-le v8, v9, :cond_0

    const/16 v9, 0x73

    if-ge v6, v9, :cond_0

    int-to-float v6, v7

    int-to-float v7, v8

    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-lez v2, :cond_3

    int-to-float p0, v3

    int-to-float p1, v2

    const p2, 0x3f333333    # 0.7f

    mul-float/2addr p1, p2

    cmpl-float p0, p0, p1

    if-lez p0, :cond_3

    move v1, v5

    :cond_3
    return v1
.end method


# virtual methods
.method public refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;I)Lcom/cq/popo/core/Observation;
    .locals 19

    .line 22
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v0, p3

    const/4 v1, 0x4

    if-lt v0, v1, :cond_17

    const/4 v1, 0x6

    if-le v0, v1, :cond_0

    goto/16 :goto_6

    .line 23
    :cond_0
    if-eqz v9, :cond_16

    if-eqz v10, :cond_16

    iget v0, v9, Lcom/cq/popo/core/RgbImage;->width:I

    const/4 v11, 0x2

    if-lt v0, v11, :cond_16

    iget v0, v9, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v0, v11, :cond_1

    goto/16 :goto_5

    .line 24
    :cond_1
    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_2

    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_2

    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_2

    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v1, :cond_2

    return-object v10

    .line 27
    :cond_2
    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    const-string v12, "close"

    if-ne v0, v1, :cond_4

    .line 28
    invoke-virtual {v10, v12}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    .line 29
    if-eqz v0, :cond_3

    iget v1, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v2, v9, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v2, v2

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_3

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    iget v1, v9, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v1, v1

    const/high16 v2, 0x42700000    # 60.0f

    mul-float/2addr v1, v2

    const v2, 0x43b18000    # 355.0f

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    :cond_3
    return-object v10

    .line 33
    :cond_4
    nop

    .line 34
    const/4 v13, 0x0

    const/4 v0, 0x0

    move-object v14, v0

    move v15, v13

    :goto_0
    const-string v7, "eastChallengeRoute"

    if-ge v15, v11, :cond_12

    .line 35
    if-nez v15, :cond_5

    move v0, v13

    goto :goto_1

    :cond_5
    iget v0, v9, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v0, v0

    const/high16 v1, 0x42d20000    # 105.0f

    mul-float/2addr v0, v1

    const v1, 0x44924000    # 1170.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 36
    :goto_1
    new-instance v6, Lcom/cq/popo/ChallengeStageAdapter$View;

    iget v1, v9, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v1, v0

    invoke-direct {v6, v9, v0, v1}, Lcom/cq/popo/ChallengeStageAdapter$View;-><init>(Lcom/cq/popo/core/RgbImage;II)V

    .line 37
    iget-object v1, v6, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v5, 0xdc

    const/16 v16, 0x2c

    const-string v2, "east_stage_title"

    const/4 v3, 0x0

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move-object/from16 p3, v7

    move-object v7, v6

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/ChallengeStageAdapter;->text(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    .line 38
    if-eqz v0, :cond_d

    .line 39
    const/4 v6, 0x3

    new-array v5, v6, [Lcom/cq/popo/ChallengeStageAdapter$Match;

    iget-object v1, v7, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v16, 0x190

    const/16 v17, 0x8b

    const-string v2, "east_stage1_name"

    const/16 v3, 0x64

    const/16 v4, 0x58

    move-object/from16 v0, p0

    move-object/from16 v18, v5

    move/from16 v5, v16

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/ChallengeStageAdapter;->text(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    aput-object v0, v18, v13

    iget-object v1, v7, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v5, 0x190

    const/16 v6, 0xbc

    const-string v2, "east_stage2_name"

    const/16 v4, 0x8a

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/ChallengeStageAdapter;->text(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    const/4 v6, 0x1

    aput-object v0, v18, v6

    iget-object v1, v7, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v16, 0xef

    const-string v2, "east_stage3_name"

    const/16 v4, 0xb9

    move-object/from16 v0, p0

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/ChallengeStageAdapter;->text(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    aput-object v0, v18, v11

    .line 40
    aget-object v0, v18, v13

    if-eqz v0, :cond_c

    const/4 v6, 0x1

    aget-object v0, v18, v6

    if-eqz v0, :cond_c

    aget-object v0, v18, v11

    if-eqz v0, :cond_c

    invoke-static/range {v18 .. v18}, Lcom/cq/popo/ChallengeStageAdapter;->aligned([Lcom/cq/popo/ChallengeStageAdapter$Match;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 41
    iget-object v1, v7, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v16, 0x14e

    const v17, 0x3f666666    # 0.9f

    const-string v2, "prepare_on"

    const/16 v3, 0x1ea

    const/16 v4, 0x113

    const/16 v5, 0x2c6

    move-object/from16 v0, p0

    move v11, v6

    move/from16 v6, v16

    move-object/from16 v11, p3

    move-object v13, v7

    move/from16 v7, v17

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/ChallengeStageAdapter;->color(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIIIF)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    .line 42
    if-nez v0, :cond_6

    iget-object v1, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v6, 0x14e

    const v7, 0x3f666666    # 0.9f

    const-string v2, "prepare"

    const/16 v3, 0x1ea

    const/16 v4, 0x113

    const/16 v5, 0x2c6

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/ChallengeStageAdapter;->color(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIIIF)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    .line 43
    :cond_6
    if-eqz v0, :cond_e

    .line 44
    iget-object v1, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    invoke-direct {v8, v1}, Lcom/cq/popo/ChallengeStageAdapter;->bodyClose(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-static {v10, v13, v1}, Lcom/cq/popo/ChallengeStageAdapter;->popup(Lcom/cq/popo/core/Observation;Lcom/cq/popo/ChallengeStageAdapter$View;Lcom/cq/popo/ChallengeStageAdapter$Match;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    return-object v0

    .line 45
    :cond_7
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v10, v1}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    invoke-virtual {v1, v11}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object v9

    .line 46
    nop

    .line 47
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_2
    const/4 v3, 0x3

    if-ge v1, v3, :cond_9

    .line 48
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "stage"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aget-object v7, v18, v1

    invoke-virtual {v7}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v7

    invoke-virtual {v13, v7}, Lcom/cq/popo/ChallengeStageAdapter$View;->x(F)F

    move-result v7

    aget-object v11, v18, v1

    invoke-virtual {v11}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v11

    invoke-virtual {v13, v11}, Lcom/cq/popo/ChallengeStageAdapter$View;->y(F)F

    move-result v11

    invoke-virtual {v9, v4, v7, v11}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 49
    iget-object v4, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    aget-object v7, v18, v1

    iget v7, v7, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    add-int/lit8 v7, v7, 0x6e

    aget-object v1, v18, v1

    invoke-virtual {v1}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v7, v1}, Lcom/cq/popo/ChallengeStageAdapter;->yellow(Lcom/cq/popo/core/RgbImage;II)Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    add-int/lit8 v2, v2, 0x1

    .line 47
    :cond_8
    move v1, v6

    goto :goto_2

    .line 51
    :cond_9
    const/4 v1, 0x1

    if-le v2, v1, :cond_a

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v10, v0}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    return-object v0

    .line 52
    :cond_a
    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v1

    invoke-virtual {v13, v1}, Lcom/cq/popo/ChallengeStageAdapter$View;->x(F)F

    move-result v1

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v2

    invoke-virtual {v13, v2}, Lcom/cq/popo/ChallengeStageAdapter$View;->y(F)F

    move-result v2

    const-string v3, "prepare"

    invoke-virtual {v9, v3, v1, v2}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 55
    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v1

    const/high16 v2, 0x42dc0000    # 110.0f

    sub-float/2addr v1, v2

    invoke-virtual {v13, v1}, Lcom/cq/popo/ChallengeStageAdapter$View;->x(F)F

    move-result v1

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v2

    invoke-virtual {v13, v2}, Lcom/cq/popo/ChallengeStageAdapter$View;->y(F)F

    move-result v2

    const-string v3, "boost"

    invoke-virtual {v9, v3, v1, v2}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 56
    iget-object v1, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v2

    const/high16 v3, 0x43040000    # 132.0f

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v2

    const/high16 v4, 0x41800000    # 16.0f

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v2

    const/high16 v5, 0x42a00000    # 80.0f

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v0

    const/high16 v2, 0x41700000    # 15.0f

    add-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    const v7, 0x3f6e147b    # 0.93f

    const-string v2, "boost_on"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/ChallengeStageAdapter;->color(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIIIF)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v0, "boostOn"

    invoke-virtual {v9, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 57
    :cond_b
    return-object v9

    .line 40
    :cond_c
    move-object/from16 v11, p3

    move-object v13, v7

    goto :goto_3

    .line 38
    :cond_d
    move-object/from16 v11, p3

    move-object v13, v7

    .line 61
    :cond_e
    :goto_3
    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_f

    iget-object v1, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v6, 0x3c

    const v7, 0x3f6b851f    # 0.92f

    const-string v2, "close"

    const/16 v3, 0x2a8

    const/4 v4, 0x0

    const/16 v5, 0x300

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/ChallengeStageAdapter;->color(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIIIF)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    if-eqz v0, :cond_f

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v10, v1}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    invoke-virtual {v1, v11}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v2

    invoke-virtual {v13, v2}, Lcom/cq/popo/ChallengeStageAdapter$View;->x(F)F

    move-result v2

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v0

    invoke-virtual {v13, v0}, Lcom/cq/popo/ChallengeStageAdapter$View;->y(F)F

    move-result v0

    invoke-virtual {v1, v12, v2, v0}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    move-result-object v0

    move-object v14, v0

    .line 62
    :cond_f
    iget-object v1, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    const/16 v5, 0x300

    const/16 v6, 0x116

    const-string v2, "east_region_card"

    const/4 v3, 0x0

    const/16 v4, 0xc3

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/ChallengeStageAdapter;->text(Lcom/cq/popo/core/RgbImage;Ljava/lang/String;IIII)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v0

    .line 63
    if-eqz v0, :cond_11

    iget-object v1, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    if-eq v1, v2, :cond_11

    .line 64
    iget-object v1, v13, Lcom/cq/popo/ChallengeStageAdapter$View;->image:Lcom/cq/popo/core/RgbImage;

    invoke-direct {v8, v1}, Lcom/cq/popo/ChallengeStageAdapter;->bodyClose(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/ChallengeStageAdapter$Match;

    move-result-object v1

    if-eqz v1, :cond_10

    invoke-static {v10, v13, v1}, Lcom/cq/popo/ChallengeStageAdapter;->popup(Lcom/cq/popo/core/Observation;Lcom/cq/popo/ChallengeStageAdapter$View;Lcom/cq/popo/ChallengeStageAdapter$Match;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    return-object v0

    .line 65
    :cond_10
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v10, v1}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    invoke-virtual {v1, v11}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cx()F

    move-result v2

    invoke-virtual {v13, v2}, Lcom/cq/popo/ChallengeStageAdapter$View;->x(F)F

    move-result v2

    invoke-virtual {v0}, Lcom/cq/popo/ChallengeStageAdapter$Match;->cy()F

    move-result v0

    invoke-virtual {v13, v0}, Lcom/cq/popo/ChallengeStageAdapter$View;->y(F)F

    move-result v0

    const-string v3, "judgement"

    invoke-virtual {v1, v3, v2, v0}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    move-result-object v0

    return-object v0

    .line 34
    :cond_11
    add-int/lit8 v15, v15, 0x1

    const/4 v11, 0x2

    const/4 v13, 0x0

    goto/16 :goto_0

    .line 69
    :cond_12
    move-object v11, v7

    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_14

    if-eqz v14, :cond_13

    goto :goto_4

    :cond_13
    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v10, v0}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v14

    :goto_4
    return-object v14

    .line 71
    :cond_14
    iget-object v0, v10, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_15

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v10, v0}, Lcom/cq/popo/ChallengeStageAdapter;->observation(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    invoke-virtual {v0, v11}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    return-object v0

    .line 72
    :cond_15
    return-object v10

    .line 23
    :cond_16
    :goto_5
    return-object v10

    .line 22
    :cond_17
    :goto_6
    return-object v10
.end method
