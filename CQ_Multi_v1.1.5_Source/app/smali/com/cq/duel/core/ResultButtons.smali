.class public final Lcom/cq/duel/core/ResultButtons;
.super Ljava/lang/Object;
.source "ResultButtons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/ResultButtons$State;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static classify(Lcom/cq/duel/core/Pixels;)Lcom/cq/duel/core/ResultButtons$State;
    .locals 10

    .line 8
    if-eqz p0, :cond_4

    iget v0, p0, Lcom/cq/duel/core/Pixels;->width:I

    const/16 v1, 0x492

    if-ne v0, v1, :cond_4

    iget v0, p0, Lcom/cq/duel/core/Pixels;->height:I

    const/16 v1, 0x21c

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    array-length v0, v0

    const v1, 0x9a3f8

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    const/16 v6, 0x1dc

    const/4 v7, 0x0

    const/16 v3, 0x18d

    const/16 v4, 0x1ad

    const/16 v5, 0x22c

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/cq/duel/core/ResultButtons;->coverage(Lcom/cq/duel/core/Pixels;IIIII)D

    move-result-wide v0

    .line 10
    const-wide v2, 0x3fe199999999999aL    # 0.55

    cmpg-double v0, v0, v2

    if-gez v0, :cond_1

    sget-object p0, Lcom/cq/duel/core/ResultButtons$State;->WAIT:Lcom/cq/duel/core/ResultButtons$State;

    return-object p0

    .line 11
    :cond_1
    const/16 v8, 0x1dc

    const/4 v9, 0x1

    const/16 v5, 0x260

    const/16 v6, 0x1ad

    const/16 v7, 0x30d

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lcom/cq/duel/core/ResultButtons;->coverage(Lcom/cq/duel/core/Pixels;IIIII)D

    move-result-wide v0

    .line 12
    const/4 v9, 0x2

    invoke-static/range {v4 .. v9}, Lcom/cq/duel/core/ResultButtons;->coverage(Lcom/cq/duel/core/Pixels;IIIII)D

    move-result-wide v4

    .line 13
    cmpl-double p0, v0, v2

    if-ltz p0, :cond_2

    const-wide v2, 0x3fd3333333333333L    # 0.3

    cmpg-double p0, v4, v2

    if-gez p0, :cond_2

    sget-object p0, Lcom/cq/duel/core/ResultButtons$State;->READY:Lcom/cq/duel/core/ResultButtons$State;

    return-object p0

    .line 14
    :cond_2
    const-wide v2, 0x3fe999999999999aL    # 0.8

    cmpl-double p0, v4, v2

    if-ltz p0, :cond_3

    const-wide v2, 0x3fa999999999999aL    # 0.05

    cmpg-double p0, v0, v2

    if-gez p0, :cond_3

    sget-object p0, Lcom/cq/duel/core/ResultButtons$State;->EMPTY:Lcom/cq/duel/core/ResultButtons$State;

    return-object p0

    .line 15
    :cond_3
    sget-object p0, Lcom/cq/duel/core/ResultButtons$State;->WAIT:Lcom/cq/duel/core/ResultButtons$State;

    return-object p0

    .line 8
    :cond_4
    :goto_0
    sget-object p0, Lcom/cq/duel/core/ResultButtons$State;->WAIT:Lcom/cq/duel/core/ResultButtons$State;

    return-object p0
.end method

.method private static coverage(Lcom/cq/duel/core/Pixels;IIIII)D
    .locals 17

    .line 18
    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    sub-int v4, v1, p1

    sub-int v5, v2, p2

    mul-int/2addr v4, v5

    .line 19
    const/4 v5, 0x0

    move/from16 v6, p2

    move v7, v5

    :goto_0
    if-ge v6, v2, :cond_7

    move/from16 v8, p1

    :goto_1
    if-ge v8, v1, :cond_6

    .line 20
    iget-object v9, v0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v10, v0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v10, v6

    add-int/2addr v10, v8

    aget v9, v9, v10

    shr-int/lit8 v10, v9, 0x10

    and-int/lit16 v10, v10, 0xff

    shr-int/lit8 v11, v9, 0x8

    and-int/lit16 v11, v11, 0xff

    and-int/lit16 v9, v9, 0xff

    .line 22
    const/4 v12, 0x1

    if-nez v3, :cond_1

    const/16 v13, 0x82

    if-le v11, v13, :cond_0

    int-to-double v13, v11

    int-to-double v10, v10

    const-wide v15, 0x3ff1eb851eb851ecL    # 1.12

    mul-double/2addr v10, v15

    cmpl-double v10, v13, v10

    if-lez v10, :cond_0

    int-to-double v9, v9

    const-wide v15, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v9, v15

    cmpl-double v9, v13, v9

    if-lez v9, :cond_0

    goto :goto_2

    :cond_0
    move v12, v5

    goto :goto_2

    .line 23
    :cond_1
    if-ne v3, v12, :cond_3

    const/16 v13, 0x78

    if-le v11, v13, :cond_2

    if-le v9, v13, :cond_2

    int-to-double v13, v11

    int-to-double v10, v10

    const-wide/high16 v15, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v10, v15

    cmpl-double v13, v13, v10

    if-lez v13, :cond_2

    int-to-double v13, v9

    cmpl-double v9, v13, v10

    if-lez v9, :cond_2

    goto :goto_2

    :cond_2
    move v12, v5

    goto :goto_2

    .line 24
    :cond_3
    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v10, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    add-int/2addr v10, v11

    add-int/2addr v10, v9

    div-int/lit8 v10, v10, 0x3

    sub-int/2addr v13, v14

    const/16 v9, 0x1c

    if-ge v13, v9, :cond_4

    const/16 v9, 0x5a

    if-le v10, v9, :cond_4

    const/16 v9, 0xdc

    if-ge v10, v9, :cond_4

    goto :goto_2

    :cond_4
    move v12, v5

    .line 25
    :goto_2
    if-eqz v12, :cond_5

    add-int/lit8 v7, v7, 0x1

    .line 19
    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 27
    :cond_7
    int-to-double v0, v7

    int-to-double v2, v4

    div-double/2addr v0, v2

    return-wide v0
.end method
