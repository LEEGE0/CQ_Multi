.class public final Lkr/cq/common/quiz/Frame;
.super Ljava/lang/Object;
.source "Frame.java"


# static fields
.field public static final HEIGHT:I = 0x1b0

.field public static final WIDTH:I = 0x300


# instance fields
.field public final landscape:Z

.field public final pixels:[I


# direct methods
.method public constructor <init>([I)V
    .locals 1

    .line 10
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lkr/cq/common/quiz/Frame;-><init>([IZ)V

    .line 11
    return-void
.end method

.method private constructor <init>([IZ)V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    if-eqz p1, :cond_0

    array-length v0, p1

    const v1, 0x51000

    if-ne v0, v1, :cond_0

    .line 17
    iput-object p1, p0, Lkr/cq/common/quiz/Frame;->pixels:[I

    .line 18
    iput-boolean p2, p0, Lkr/cq/common/quiz/Frame;->landscape:Z

    .line 19
    return-void

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "768x432 pixels required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static gray(I)I
    .locals 2

    .line 99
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

.method public static normalize([III)Lkr/cq/common/quiz/Frame;
    .locals 36

    .line 26
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 27
    nop

    .line 28
    nop

    .line 29
    const/4 v3, 0x1

    if-lt v1, v3, :cond_4

    if-lt v2, v3, :cond_4

    if-eqz v0, :cond_4

    int-to-long v4, v1

    int-to-long v6, v2

    mul-long/2addr v4, v6

    array-length v6, v0

    int-to-long v6, v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_4

    .line 32
    const v4, 0x51000

    const/4 v5, 0x0

    if-gt v1, v2, :cond_0

    .line 33
    new-instance v0, Lkr/cq/common/quiz/Frame;

    new-array v1, v4, [I

    invoke-direct {v0, v1, v5}, Lkr/cq/common/quiz/Frame;-><init>([IZ)V

    return-object v0

    .line 35
    :cond_0
    int-to-double v6, v1

    .line 36
    int-to-double v8, v2

    .line 37
    const-wide/high16 v10, 0x4030000000000000L    # 16.0

    mul-double v12, v8, v10

    const-wide/high16 v14, 0x4022000000000000L    # 9.0

    div-double/2addr v12, v14

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    .line 38
    mul-double/2addr v14, v12

    div-double/2addr v14, v10

    .line 39
    sub-double/2addr v6, v12

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v10

    .line 40
    sub-double/2addr v8, v14

    div-double/2addr v8, v10

    .line 41
    new-array v4, v4, [I

    .line 42
    move v10, v5

    .line 43
    :goto_0
    const/16 v11, 0x1b0

    if-ge v10, v11, :cond_3

    .line 44
    add-int/lit8 v11, v2, -0x1

    .line 45
    nop

    .line 46
    nop

    .line 47
    move-object/from16 v16, v4

    int-to-double v3, v11

    move-wide/from16 v17, v6

    int-to-double v5, v10

    const-wide/high16 v19, 0x3fe0000000000000L    # 0.5

    add-double v5, v5, v19

    mul-double/2addr v5, v14

    const-wide/high16 v21, 0x407b000000000000L    # 432.0

    div-double v5, v5, v21

    add-double/2addr v5, v8

    sub-double v5, v5, v19

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .line 48
    double-to-int v7, v3

    .line 49
    add-int/lit8 v5, v7, 0x1

    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 50
    nop

    .line 51
    move-wide/from16 v23, v8

    int-to-double v8, v7

    sub-double/2addr v3, v8

    .line 52
    const/4 v6, 0x0

    .line 53
    :goto_1
    const/16 v8, 0x300

    if-ge v6, v8, :cond_2

    .line 54
    add-int/lit8 v8, v1, -0x1

    .line 55
    nop

    .line 56
    nop

    .line 57
    move-wide/from16 v25, v14

    int-to-double v14, v8

    move v11, v10

    int-to-double v9, v6

    add-double v9, v9, v19

    mul-double/2addr v9, v12

    const-wide/high16 v27, 0x4088000000000000L    # 768.0

    div-double v9, v9, v27

    add-double v9, v17, v9

    sub-double v9, v9, v19

    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    const-wide/16 v14, 0x0

    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    .line 58
    double-to-int v14, v9

    .line 59
    add-int/lit8 v15, v14, 0x1

    invoke-static {v8, v15}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 60
    nop

    .line 61
    move-wide/from16 v27, v12

    int-to-double v12, v14

    sub-double/2addr v9, v12

    .line 62
    mul-int v12, v7, v1

    .line 63
    add-int v13, v12, v14

    aget v13, v0, v13

    .line 64
    add-int/2addr v12, v8

    aget v12, v0, v12

    .line 65
    mul-int v15, v5, v1

    .line 66
    add-int/2addr v14, v15

    aget v14, v0, v14

    .line 67
    add-int/2addr v15, v8

    aget v8, v0, v15

    .line 68
    nop

    .line 69
    const/high16 v15, -0x1000000

    const/4 v0, 0x0

    .line 70
    :goto_2
    const/16 v1, 0x10

    if-gt v0, v1, :cond_1

    .line 71
    const-wide/high16 v29, 0x3ff0000000000000L    # 1.0

    sub-double v31, v29, v9

    .line 72
    sub-double v29, v29, v3

    .line 73
    shr-int v1, v13, v0

    and-int/lit16 v1, v1, 0xff

    int-to-double v1, v1

    mul-double v1, v1, v31

    mul-double v1, v1, v29

    move/from16 v33, v5

    shr-int v5, v12, v0

    and-int/lit16 v5, v5, 0xff

    move/from16 v35, v12

    move/from16 v34, v13

    int-to-double v12, v5

    mul-double/2addr v12, v9

    mul-double v12, v12, v29

    add-double/2addr v1, v12

    shr-int v5, v14, v0

    and-int/lit16 v5, v5, 0xff

    int-to-double v12, v5

    mul-double v12, v12, v31

    mul-double/2addr v12, v3

    add-double/2addr v1, v12

    shr-int v5, v8, v0

    and-int/lit16 v5, v5, 0xff

    int-to-double v12, v5

    mul-double/2addr v12, v9

    mul-double/2addr v12, v3

    add-double/2addr v1, v12

    add-double v1, v1, v19

    double-to-int v1, v1

    shl-int/2addr v1, v0

    or-int/2addr v15, v1

    .line 74
    add-int/lit8 v0, v0, 0x8

    .line 75
    nop

    .line 76
    nop

    .line 77
    nop

    .line 78
    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v5, v33

    move/from16 v13, v34

    move/from16 v12, v35

    goto :goto_2

    .line 79
    :cond_1
    move/from16 v33, v5

    mul-int/lit16 v10, v11, 0x300

    add-int/2addr v10, v6

    aput v15, v16, v10

    .line 80
    add-int/lit8 v6, v6, 0x1

    .line 81
    nop

    .line 82
    nop

    .line 83
    nop

    .line 84
    nop

    .line 85
    nop

    .line 86
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move v10, v11

    move-wide/from16 v14, v25

    move-wide/from16 v12, v27

    goto/16 :goto_1

    .line 87
    :cond_2
    move v11, v10

    move-wide/from16 v27, v12

    move-wide/from16 v25, v14

    add-int/lit8 v10, v11, 0x1

    .line 88
    nop

    .line 89
    nop

    .line 90
    nop

    .line 91
    nop

    .line 92
    nop

    .line 93
    nop

    .line 94
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v4, v16

    move-wide/from16 v6, v17

    move-wide/from16 v8, v23

    const/4 v3, 0x1

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 95
    :cond_3
    move-object/from16 v16, v4

    new-instance v0, Lkr/cq/common/quiz/Frame;

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Lkr/cq/common/quiz/Frame;-><init>([I)V

    return-object v0

    .line 30
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid frame"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public copy()Lkr/cq/common/quiz/Frame;
    .locals 3

    .line 22
    new-instance v0, Lkr/cq/common/quiz/Frame;

    iget-object v1, p0, Lkr/cq/common/quiz/Frame;->pixels:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iget-boolean v2, p0, Lkr/cq/common/quiz/Frame;->landscape:Z

    invoke-direct {v0, v1, v2}, Lkr/cq/common/quiz/Frame;-><init>([IZ)V

    return-object v0
.end method
