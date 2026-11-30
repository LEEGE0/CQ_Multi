.class final Lkr/cq/common/quiz/PortraitMatcher$Samples;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/PortraitMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Samples"
.end annotation


# instance fields
.field centered:[[D

.field energy:[D

.field inner:[Z

.field innerCentered:[[D

.field innerEnergy:[D

.field inside:I

.field n:I

.field primary:I

.field usable:[Z

.field value:[[D

.field x:[D

.field y:[D


# direct methods
.method private constructor <init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;)V
    .locals 9

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/16 v0, 0x50

    iget v1, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    .line 51
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    new-array v0, v0, [D

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->x:[D

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    new-array v0, v0, [D

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    new-array v0, v0, [Z

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v0, 0x0

    const/4 v3, 0x6

    aput v3, v1, v0

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[D

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    .line 52
    move v1, v0

    :goto_0
    iget v4, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    if-ge v1, v4, :cond_2

    .line 53
    iget v4, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    mul-int/2addr v4, v1

    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    div-int/2addr v4, v5

    .line 54
    iget-object v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->x:[D

    iget-object v6, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->x:[D

    aget-wide v6, v6, v4

    aput-wide v6, v5, v1

    iget-object v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    iget-object v6, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    aget-wide v6, v6, v4

    aput-wide v6, v5, v1

    iget-object v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    iget-object v6, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    aget-boolean v6, v6, v4

    aput-boolean v6, v5, v1

    .line 55
    iget-object v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    aget-boolean v5, v5, v1

    if-eqz v5, :cond_0

    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    add-int/2addr v5, v2

    iput v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    .line 56
    :cond_0
    move v5, v0

    :goto_1
    if-ge v5, v3, :cond_1

    iget-object v6, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v6, v6, v5

    iget-object v7, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v7, v7, v5

    aget-wide v7, v7, v4

    aput-wide v7, v6, v1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 52
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 58
    :cond_2
    invoke-direct {p0}, Lkr/cq/common/quiz/PortraitMatcher$Samples;->prepare()V

    .line 60
    iget-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    iget v1, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    iget p1, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    iput p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    .line 61
    :cond_3
    return-void
.end method

.method synthetic constructor <init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$1;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lkr/cq/common/quiz/PortraitMatcher$Samples;-><init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;)V

    return-void
.end method

.method constructor <init>([I[I)V
    .locals 25

    .line 30
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v1, 0x2

    aget v2, p2, v1

    const/4 v3, 0x0

    aget v4, p2, v3

    sub-int/2addr v2, v4

    const/4 v4, 0x1

    add-int/2addr v2, v4

    const/4 v5, 0x3

    aget v6, p2, v5

    aget v7, p2, v4

    sub-int/2addr v6, v7

    add-int/2addr v6, v4

    int-to-double v6, v6

    const-wide v8, 0x3fe28f5c28f5c28fL    # 0.58

    mul-double/2addr v6, v8

    double-to-int v6, v6

    .line 32
    mul-int v7, v2, v6

    .line 33
    new-array v8, v7, [D

    iput-object v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->x:[D

    new-array v8, v7, [D

    iput-object v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    new-array v8, v7, [Z

    iput-object v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    .line 34
    new-array v8, v1, [I

    aput v7, v8, v4

    const/4 v7, 0x6

    aput v7, v8, v3

    sget-object v7, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[D

    iput-object v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    .line 35
    move v7, v3

    :goto_0
    if-ge v7, v6, :cond_4

    move v8, v3

    :goto_1
    if-ge v8, v2, :cond_3

    .line 36
    int-to-double v9, v8

    add-int/lit8 v11, v2, -0x1

    int-to-double v11, v11

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double/2addr v11, v13

    sub-double/2addr v9, v11

    int-to-double v11, v7

    add-int/lit8 v15, v6, -0x1

    int-to-double v3, v15

    div-double/2addr v3, v13

    sub-double/2addr v11, v3

    .line 37
    mul-double v3, v9, v9

    mul-int v13, v2, v2

    int-to-double v13, v13

    const-wide v16, 0x3fe0a3d70a3d70a4L    # 0.52

    mul-double v18, v13, v16

    mul-double v18, v18, v16

    div-double v16, v3, v18

    mul-double v18, v11, v11

    mul-int v15, v6, v6

    move/from16 v20, v6

    int-to-double v5, v15

    const-wide v21, 0x3fe1eb851eb851ecL    # 0.56

    mul-double v23, v5, v21

    mul-double v23, v23, v21

    div-double v21, v18, v23

    add-double v16, v16, v21

    const-wide/high16 v21, 0x3ff0000000000000L    # 1.0

    cmpl-double v15, v16, v21

    if-lez v15, :cond_0

    move v11, v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x3

    goto/16 :goto_4

    .line 38
    :cond_0
    iget-object v15, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->x:[D

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aput-wide v9, v15, v1

    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->y:[D

    iget v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aput-wide v11, v1, v9

    .line 39
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    iget v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    const-wide v10, 0x3fd70a3d70a3d70aL    # 0.36

    mul-double/2addr v13, v10

    mul-double/2addr v13, v10

    div-double/2addr v3, v13

    const-wide v10, 0x3fdc28f5c28f5c29L    # 0.44

    mul-double/2addr v5, v10

    mul-double/2addr v5, v10

    div-double v18, v18, v5

    add-double v3, v3, v18

    cmpg-double v3, v3, v21

    if-gtz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_2

    :cond_1
    const/4 v3, 0x0

    :goto_2
    aput-boolean v3, v1, v9

    .line 40
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aget-boolean v1, v1, v3

    if-eqz v1, :cond_2

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    goto :goto_3

    :cond_2
    const/4 v3, 0x1

    .line 41
    :goto_3
    aget v1, p2, v3

    add-int/2addr v1, v7

    mul-int/lit16 v1, v1, 0x300

    const/4 v3, 0x0

    aget v4, p2, v3

    add-int/2addr v1, v4

    add-int/2addr v1, v8

    aget v1, p1, v1

    .line 42
    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v4, v4, v3

    iget v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    invoke-static {v1}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v6

    int-to-double v9, v6

    aput-wide v9, v4, v5

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    iget v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    ushr-int/lit8 v6, v1, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-double v9, v6

    aput-wide v9, v4, v5

    .line 43
    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v5, 0x2

    aget-object v4, v4, v5

    iget v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    ushr-int/lit8 v6, v1, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-double v9, v6

    aput-wide v9, v4, v5

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v5, 0x3

    aget-object v4, v4, v5

    iget v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    and-int/lit16 v1, v1, 0xff

    int-to-double v9, v1

    aput-wide v9, v4, v5

    .line 44
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v4, 0x4

    aget-object v1, v1, v4

    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    iget-object v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v6, 0x2

    aget-object v5, v5, v6

    iget v6, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aget-wide v5, v5, v6

    iget-object v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v10, 0x1

    aget-object v9, v9, v10

    iget v10, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aget-wide v9, v9, v10

    sub-double/2addr v5, v9

    aput-wide v5, v1, v4

    .line 45
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v4, 0x5

    aget-object v1, v1, v4

    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    iget-object v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v6, 0x3

    aget-object v5, v5, v6

    iget v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aget-wide v9, v5, v9

    iget-object v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    const/4 v11, 0x2

    aget-object v5, v5, v11

    iget v12, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    aget-wide v12, v5, v12

    sub-double/2addr v9, v12

    aput-wide v9, v1, v4

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    const/4 v4, 0x1

    add-int/2addr v1, v4

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    .line 35
    :goto_4
    add-int/lit8 v8, v8, 0x2

    move v5, v6

    move v1, v11

    move/from16 v6, v20

    goto/16 :goto_1

    :cond_3
    move v11, v1

    move/from16 v20, v6

    move v6, v5

    add-int/lit8 v7, v7, 0x2

    move/from16 v6, v20

    goto/16 :goto_0

    .line 47
    :cond_4
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/PortraitMatcher$Samples;->prepare()V

    .line 48
    return-void
.end method

.method private prepare()V
    .locals 14

    .line 63
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x0

    const/4 v4, 0x6

    aput v4, v2, v0

    sget-object v5, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[D

    iput-object v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->centered:[[D

    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    new-array v1, v1, [I

    aput v2, v1, v3

    aput v4, v1, v0

    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[D

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerCentered:[[D

    .line 64
    new-array v1, v4, [D

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->energy:[D

    new-array v1, v4, [D

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerEnergy:[D

    new-array v1, v4, [Z

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    .line 65
    const/4 v1, -0x1

    iput v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    .line 66
    move v1, v0

    :goto_0
    if-ge v1, v4, :cond_9

    .line 67
    nop

    .line 68
    const-wide/16 v5, 0x0

    move v2, v0

    move-wide v7, v5

    move-wide v9, v7

    :goto_1
    iget v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    if-ge v2, v11, :cond_1

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v11, v11, v1

    aget-wide v11, v11, v2

    add-double/2addr v7, v11

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    aget-boolean v11, v11, v2

    if-eqz v11, :cond_0

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v11, v11, v1

    aget-wide v11, v11, v2

    add-double/2addr v9, v11

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 69
    :cond_1
    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    if-nez v2, :cond_2

    move-wide v7, v5

    goto :goto_2

    :cond_2
    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    int-to-double v11, v2

    div-double/2addr v7, v11

    :goto_2
    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    int-to-double v5, v2

    div-double v5, v9, v5

    .line 70
    :goto_3
    move v2, v0

    :goto_4
    iget v9, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    if-ge v2, v9, :cond_5

    .line 71
    iget-object v9, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v9, v9, v1

    aget-wide v9, v9, v2

    sub-double/2addr v9, v7

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->centered:[[D

    aget-object v11, v11, v1

    aput-wide v9, v11, v2

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->energy:[D

    aget-wide v12, v11, v1

    mul-double/2addr v9, v9

    add-double/2addr v12, v9

    aput-wide v12, v11, v1

    .line 72
    iget-object v9, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    aget-boolean v9, v9, v2

    if-eqz v9, :cond_4

    iget-object v9, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->value:[[D

    aget-object v9, v9, v1

    aget-wide v9, v9, v2

    sub-double/2addr v9, v5

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerCentered:[[D

    aget-object v11, v11, v1

    aput-wide v9, v11, v2

    iget-object v11, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerEnergy:[D

    aget-wide v12, v11, v1

    mul-double/2addr v9, v9

    add-double/2addr v12, v9

    aput-wide v12, v11, v1

    .line 70
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 74
    :cond_5
    iget-object v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    const/16 v6, 0x1e

    if-lt v5, v6, :cond_6

    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    const/16 v6, 0xf

    if-lt v5, v6, :cond_6

    iget-object v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->energy:[D

    aget-wide v5, v5, v1

    iget v7, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    mul-int/lit8 v7, v7, 0x19

    int-to-double v7, v7

    cmpl-double v5, v5, v7

    if-ltz v5, :cond_6

    iget-object v5, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerEnergy:[D

    aget-wide v5, v5, v1

    iget v7, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    mul-int/lit8 v7, v7, 0x19

    int-to-double v7, v7

    cmpl-double v5, v5, v7

    if-ltz v5, :cond_6

    move v5, v3

    goto :goto_5

    :cond_6
    move v5, v0

    :goto_5
    aput-boolean v5, v2, v1

    .line 75
    const/4 v2, 0x4

    if-ge v1, v2, :cond_8

    iget-object v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_8

    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    if-ltz v2, :cond_7

    iget-object v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->energy:[D

    aget-wide v5, v2, v1

    iget-object v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->energy:[D

    iget v7, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    aget-wide v7, v2, v7

    cmpl-double v2, v5, v7

    if-lez v2, :cond_8

    :cond_7
    iput v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    .line 66
    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 78
    :cond_9
    iget-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_a

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    .line 79
    :cond_a
    return-void
.end method
