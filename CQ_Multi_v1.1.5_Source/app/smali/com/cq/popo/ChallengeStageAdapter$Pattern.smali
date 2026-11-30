.class final Lcom/cq/popo/ChallengeStageAdapter$Pattern;
.super Ljava/lang/Object;
.source "ChallengeStageAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ChallengeStageAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pattern"
.end annotation


# instance fields
.field final bg:[I

.field final bright:[I

.field final fg:[I

.field final glyphs:[[I

.field final image:Lcom/cq/popo/core/RgbImage;


# direct methods
.method constructor <init>(Lcom/cq/popo/core/RgbImage;)V
    .locals 16

    .line 179
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget-object v2, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    array-length v2, v2

    new-array v3, v2, [Z

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v5, v2, :cond_1

    iget-object v7, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v7, v7, v5

    invoke-static {v7}, Lcom/cq/popo/ChallengeStageAdapter;->access$000(I)Z

    move-result v7

    aput-boolean v7, v3, v5

    if-eqz v7, :cond_0

    add-int/lit8 v6, v6, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 180
    :cond_1
    new-array v5, v2, [Z

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    iget v9, v1, Lcom/cq/popo/core/RgbImage;->height:I

    const/4 v10, -0x1

    const/4 v11, 0x1

    if-ge v7, v9, :cond_7

    const/4 v9, 0x0

    :goto_2
    iget v12, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v9, v12, :cond_6

    iget v12, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v12, v7

    add-int/2addr v12, v9

    aget-boolean v12, v3, v12

    if-nez v12, :cond_5

    move v12, v10

    :goto_3
    if-gt v12, v11, :cond_4

    move v13, v10

    :goto_4
    if-gt v13, v11, :cond_3

    add-int v14, v9, v13

    add-int v15, v7, v12

    if-ltz v14, :cond_2

    iget v4, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v14, v4, :cond_2

    if-ltz v15, :cond_2

    iget v4, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v15, v4, :cond_2

    iget v4, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v4

    add-int/2addr v15, v14

    aget-boolean v4, v3, v15

    if-eqz v4, :cond_2

    iget v4, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v4, v7

    add-int/2addr v4, v9

    aput-boolean v11, v5, v4

    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_4
    iget v4, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v4, v7

    add-int/2addr v4, v9

    aget-boolean v4, v5, v4

    if-eqz v4, :cond_5

    add-int/lit8 v8, v8, 0x1

    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 181
    :cond_7
    invoke-static {v3, v6}, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->sample([ZI)[I

    move-result-object v4

    iput-object v4, v0, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->fg:[I

    invoke-static {v5, v8}, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->sample([ZI)[I

    move-result-object v4

    iput-object v4, v0, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bg:[I

    .line 182
    new-array v4, v2, [Z

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_5
    if-ge v5, v2, :cond_a

    iget-object v7, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v7, v7, v5

    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    shr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    and-int/lit16 v7, v7, 0xff

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v8, 0xa0

    if-le v7, v8, :cond_8

    move v7, v11

    goto :goto_6

    :cond_8
    const/4 v7, 0x0

    :goto_6
    aput-boolean v7, v4, v5

    if-eqz v7, :cond_9

    add-int/lit8 v6, v6, 0x1

    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_a
    invoke-static {v4, v6}, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->sample([ZI)[I

    move-result-object v2

    iput-object v2, v0, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->bright:[I

    .line 183
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 184
    move v5, v10

    const/4 v4, 0x0

    :goto_7
    iget v6, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-gt v4, v6, :cond_16

    iget v6, v1, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v4, v6, :cond_c

    const/4 v6, 0x0

    :goto_8
    iget v7, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v6, v7, :cond_c

    iget v7, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v7, v6

    add-int/2addr v7, v4

    aget-boolean v7, v3, v7

    if-eqz v7, :cond_b

    move v6, v11

    goto :goto_9

    :cond_b
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 185
    :cond_c
    const/4 v6, 0x0

    :goto_9
    if-eqz v6, :cond_d

    if-gez v5, :cond_d

    move v5, v4

    :cond_d
    if-nez v6, :cond_15

    if-ltz v5, :cond_15

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_a
    iget v8, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v6, v8, :cond_10

    move v8, v5

    :goto_b
    if-ge v8, v4, :cond_f

    iget v9, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v9, v6

    add-int/2addr v9, v8

    aget-boolean v9, v3, v9

    if-eqz v9, :cond_e

    add-int/lit8 v7, v7, 0x1

    :cond_e
    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    :cond_f
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_10
    new-array v6, v7, [I

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_c
    iget v12, v1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v8, v12, :cond_13

    move v12, v5

    :goto_d
    if-ge v12, v4, :cond_12

    iget v13, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v13, v8

    add-int/2addr v13, v12

    aget-boolean v13, v3, v13

    if-eqz v13, :cond_11

    add-int/lit8 v13, v9, 0x1

    iget v14, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v14, v8

    add-int/2addr v14, v12

    aput v14, v6, v9

    move v9, v13

    :cond_11
    add-int/lit8 v12, v12, 0x1

    goto :goto_d

    :cond_12
    add-int/lit8 v8, v8, 0x1

    goto :goto_c

    :cond_13
    const/16 v5, 0x8

    if-lt v7, v5, :cond_14

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    move v5, v10

    .line 184
    :cond_15
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 186
    :cond_16
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [[I

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, v0, Lcom/cq/popo/ChallengeStageAdapter$Pattern;->glyphs:[[I

    .line 187
    return-void
.end method

.method private static sample([ZI)[I
    .locals 6

    .line 188
    const/16 v0, 0x180

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v1, v0, [I

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    array-length v5, p0

    if-ge v2, v5, :cond_4

    aget-boolean v5, p0, v2

    if-eqz v5, :cond_3

    mul-int v5, v3, v0

    div-int/2addr v5, p1

    if-ne v5, v4, :cond_2

    add-int/lit8 v5, v4, 0x1

    aput v2, v1, v4

    if-ne v5, v0, :cond_1

    goto :goto_1

    :cond_1
    move v4, v5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-object v1
.end method
