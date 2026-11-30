.class final Lkr/cq/common/quiz/PortraitMatcher;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/cq/common/quiz/PortraitMatcher$Samples;,
        Lkr/cq/common/quiz/PortraitMatcher$Transform;,
        Lkr/cq/common/quiz/PortraitMatcher$Seed;,
        Lkr/cq/common/quiz/PortraitMatcher$Result;,
        Lkr/cq/common/quiz/PortraitMatcher$Search;,
        Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;
    }
.end annotation


# static fields
.field private static final BOTTOM:I = 0xcc

.field private static final CHANNELS:I = 0x6

.field private static final COARSE_SAMPLES:I = 0x50

.field private static final KEEP:I = 0x6

.field private static final MAX_SEARCH_NS:J = 0xee6b280L

.field private static final SCALES:[D

.field private static final TOP:I = 0x71

.field private static final W:I = 0x300


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    const/16 v0, 0xa

    new-array v0, v0, [D

    fill-array-data v0, :array_0

    sput-object v0, Lkr/cq/common/quiz/PortraitMatcher;->SCALES:[D

    return-void

    :array_0
    .array-data 8
        0x3fe4cccccccccccdL    # 0.65
        0x3fe7333333333333L    # 0.725
        0x3fe999999999999aL    # 0.8
        0x3fec000000000000L    # 0.875
        0x3fee666666666666L    # 0.95
        0x3ff0000000000000L    # 1.0
        0x3ff0666666666666L    # 1.025
        0x3ff199999999999aL    # 1.1
        0x3ff2cccccccccccdL    # 1.175
        0x3ff4000000000000L    # 1.25
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lkr/cq/common/quiz/PortraitMatcher$Result;
    .locals 1

    .line 5
    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->unavailable()Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200([I[[II)V
    .locals 0

    .line 5
    invoke-static {p0, p1, p2}, Lkr/cq/common/quiz/PortraitMatcher;->fillChannelRow([I[[II)V

    return-void
.end method

.method static synthetic access$300()[D
    .locals 1

    .line 5
    sget-object v0, Lkr/cq/common/quiz/PortraitMatcher;->SCALES:[D

    return-object v0
.end method

.method static synthetic access$400([ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;II)D
    .locals 0

    .line 5
    invoke-static {p0, p1, p2, p3, p4}, Lkr/cq/common/quiz/PortraitMatcher;->correlation([ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;II)D

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$500([Lkr/cq/common/quiz/PortraitMatcher$Seed;Lkr/cq/common/quiz/PortraitMatcher$Seed;)V
    .locals 0

    .line 5
    invoke-static {p0, p1}, Lkr/cq/common/quiz/PortraitMatcher;->keep([Lkr/cq/common/quiz/PortraitMatcher$Seed;Lkr/cq/common/quiz/PortraitMatcher$Seed;)V

    return-void
.end method

.method static synthetic access$600([[ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;I)[D
    .locals 0

    .line 5
    invoke-static {p0, p1, p2, p3}, Lkr/cq/common/quiz/PortraitMatcher;->scoreChannels([[ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;I)[D

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700([DLkr/cq/common/quiz/PortraitMatcher$Samples;)D
    .locals 0

    .line 5
    invoke-static {p0, p1}, Lkr/cq/common/quiz/PortraitMatcher;->weightedScore([DLkr/cq/common/quiz/PortraitMatcher$Samples;)D

    move-result-wide p0

    return-wide p0
.end method

.method private static channels([I)[[I
    .locals 10

    .line 328
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const v3, 0x11100

    aput v3, v1, v2

    const/4 v4, 0x0

    const/4 v5, 0x6

    aput v5, v1, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    .line 329
    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    .line 330
    const v6, 0x15300

    add-int/2addr v6, v5

    aget v6, p0, v6

    .line 331
    aget-object v7, v1, v4

    invoke-static {v6}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v8

    aput v8, v7, v5

    aget-object v7, v1, v2

    ushr-int/lit8 v8, v6, 0x10

    and-int/lit16 v8, v8, 0xff

    aput v8, v7, v5

    .line 332
    aget-object v7, v1, v0

    ushr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    aput v8, v7, v5

    const/4 v7, 0x3

    aget-object v8, v1, v7

    and-int/lit16 v6, v6, 0xff

    aput v6, v8, v5

    .line 333
    const/4 v6, 0x4

    aget-object v6, v1, v6

    aget-object v8, v1, v0

    aget v8, v8, v5

    aget-object v9, v1, v2

    aget v9, v9, v5

    sub-int/2addr v8, v9

    aput v8, v6, v5

    .line 334
    const/4 v6, 0x5

    aget-object v6, v1, v6

    aget-object v7, v1, v7

    aget v7, v7, v5

    aget-object v8, v1, v0

    aget v8, v8, v5

    sub-int/2addr v7, v8

    aput v7, v6, v5

    .line 329
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 336
    :cond_0
    return-object v1
.end method

.method private static correlation([ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;II)D
    .locals 20

    .line 315
    move-object/from16 v0, p1

    .line 316
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    move-wide v7, v5

    move-wide v9, v7

    move-wide v11, v9

    move v13, v3

    move-wide v3, v11

    :goto_0
    iget v14, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    if-ge v13, v14, :cond_1

    .line 317
    move-object/from16 v14, p2

    iget-object v15, v14, Lkr/cq/common/quiz/PortraitMatcher$Transform;->offsets:[I

    aget v15, v15, v13

    add-int v15, p3, v15

    aget v15, p0, v15

    .line 318
    int-to-double v14, v15

    add-double/2addr v3, v14

    mul-double v16, v14, v14

    add-double v1, v1, v16

    move-wide/from16 v18, v1

    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->centered:[[D

    aget-object v1, v1, p4

    aget-wide v1, v1, v13

    mul-double/2addr v1, v14

    add-double/2addr v9, v1

    .line 319
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inner:[Z

    aget-boolean v1, v1, v13

    if-eqz v1, :cond_0

    add-double/2addr v7, v14

    add-double v5, v5, v16

    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerCentered:[[D

    aget-object v1, v1, p4

    aget-wide v1, v1, v13

    mul-double/2addr v1, v14

    add-double/2addr v11, v1

    .line 316
    :cond_0
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v1, v18

    goto :goto_0

    .line 321
    :cond_1
    mul-double/2addr v3, v3

    iget v13, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    int-to-double v13, v13

    div-double/2addr v3, v13

    sub-double/2addr v1, v3

    mul-double/2addr v7, v7

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    int-to-double v3, v3

    div-double/2addr v7, v3

    sub-double/2addr v5, v7

    .line 322
    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->n:I

    mul-int/lit8 v3, v3, 0x19

    int-to-double v3, v3

    cmpg-double v3, v1, v3

    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    if-ltz v3, :cond_3

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->inside:I

    mul-int/lit8 v3, v3, 0x19

    int-to-double v3, v3

    cmpg-double v3, v5, v3

    if-gez v3, :cond_2

    goto :goto_1

    .line 323
    :cond_2
    const-wide v3, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v9, v3

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->energy:[D

    aget-wide v3, v3, p4

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    div-double/2addr v9, v1

    const-wide v1, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v11, v1

    iget-object v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Samples;->innerEnergy:[D

    aget-wide v0, v0, p4

    mul-double/2addr v5, v0

    .line 324
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    div-double/2addr v11, v0

    add-double/2addr v9, v11

    .line 325
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0

    .line 322
    :cond_3
    :goto_1
    return-wide v7
.end method

.method private static fillChannelRow([I[[II)V
    .locals 8

    .line 300
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x300

    if-ge v1, v2, :cond_0

    .line 301
    mul-int/lit16 v3, p2, 0x300

    add-int/2addr v3, v1

    add-int/lit8 v4, p2, 0x71

    mul-int/2addr v4, v2

    add-int/2addr v4, v1

    aget v2, p0, v4

    .line 302
    aget-object v4, p1, v0

    invoke-static {v2}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v5

    aput v5, v4, v3

    const/4 v4, 0x1

    aget-object v5, p1, v4

    ushr-int/lit8 v6, v2, 0x10

    and-int/lit16 v6, v6, 0xff

    aput v6, v5, v3

    const/4 v5, 0x2

    aget-object v6, p1, v5

    ushr-int/lit8 v7, v2, 0x8

    and-int/lit16 v7, v7, 0xff

    aput v7, v6, v3

    .line 303
    const/4 v6, 0x3

    aget-object v7, p1, v6

    and-int/lit16 v2, v2, 0xff

    aput v2, v7, v3

    const/4 v2, 0x4

    aget-object v2, p1, v2

    aget-object v7, p1, v5

    aget v7, v7, v3

    aget-object v4, p1, v4

    aget v4, v4, v3

    sub-int/2addr v7, v4

    aput v7, v2, v3

    const/4 v2, 0x5

    aget-object v2, p1, v2

    aget-object v4, p1, v6

    aget v4, v4, v3

    aget-object v5, p1, v5

    aget v5, v5, v3

    sub-int/2addr v4, v5

    aput v4, v2, v3

    .line 300
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 305
    :cond_0
    return-void
.end method

.method private static highpass([II)[I
    .locals 8

    .line 340
    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 341
    const/16 v5, 0x294

    const/16 v6, 0xcc

    const/16 v3, 0x65

    const/16 v4, 0x71

    move-object v1, p0

    move-object v2, v0

    move v7, p1

    invoke-static/range {v1 .. v7}, Lkr/cq/common/quiz/PortraitMatcher;->highpassRegion([I[IIIIII)V

    .line 342
    const/16 v5, 0x15e

    const/16 v6, 0x159

    const/16 v3, 0x100

    const/16 v4, 0xfa

    invoke-static/range {v1 .. v7}, Lkr/cq/common/quiz/PortraitMatcher;->highpassRegion([I[IIIIII)V

    .line 343
    return-object v0
.end method

.method private static highpassRegion([I[IIIIII)V
    .locals 17

    .line 346
    sub-int v0, p4, p2

    sub-int v1, p5, p3

    add-int/lit8 v2, v0, 0x1

    .line 347
    add-int/lit8 v3, v1, 0x1

    mul-int/2addr v3, v2

    new-array v3, v3, [I

    .line 348
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x3

    if-ge v5, v6, :cond_4

    .line 349
    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    .line 350
    mul-int/lit8 v6, v5, 0x8

    rsub-int/lit8 v6, v6, 0x10

    .line 351
    move v7, v4

    :goto_1
    const/16 v8, 0xff

    if-ge v7, v1, :cond_1

    move v9, v4

    :goto_2
    if-ge v9, v0, :cond_0

    .line 352
    add-int/lit8 v10, v7, 0x1

    mul-int/2addr v10, v2

    add-int/2addr v10, v9

    add-int/lit8 v10, v10, 0x1

    .line 353
    add-int v11, p3, v7

    mul-int/lit16 v11, v11, 0x300

    add-int v11, v11, p2

    add-int/2addr v11, v9

    aget v11, p0, v11

    ushr-int/2addr v11, v6

    and-int/2addr v11, v8

    add-int/lit8 v12, v10, -0x1

    aget v12, v3, v12

    add-int/2addr v11, v12

    sub-int v12, v10, v2

    aget v13, v3, v12

    add-int/2addr v11, v13

    add-int/lit8 v12, v12, -0x1

    aget v12, v3, v12

    sub-int/2addr v11, v12

    aput v11, v3, v10

    .line 351
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 355
    :cond_1
    move v7, v4

    :goto_3
    if-ge v7, v1, :cond_3

    move v9, v4

    :goto_4
    if-ge v9, v0, :cond_2

    .line 356
    sub-int v10, v9, p6

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int/lit8 v11, v0, -0x1

    add-int v12, v9, p6

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    .line 357
    sub-int v12, v7, p6

    invoke-static {v4, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    add-int/lit8 v13, v1, -0x1

    add-int v14, v7, p6

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    add-int/lit8 v13, v13, 0x1

    .line 358
    sub-int v14, v11, v10

    sub-int v15, v13, v12

    mul-int/2addr v14, v15

    add-int v15, p3, v7

    mul-int/lit16 v15, v15, 0x300

    add-int v15, v15, p2

    add-int/2addr v15, v9

    .line 359
    mul-int/2addr v13, v2

    add-int v16, v13, v11

    aget v16, v3, v16

    mul-int/2addr v12, v2

    add-int/2addr v11, v12

    aget v11, v3, v11

    sub-int v16, v16, v11

    add-int/2addr v13, v10

    aget v11, v3, v13

    sub-int v16, v16, v11

    add-int/2addr v12, v10

    aget v10, v3, v12

    add-int v16, v16, v10

    div-int v16, v16, v14

    .line 360
    aget v10, p0, v15

    ushr-int/2addr v10, v6

    and-int/2addr v10, v8

    sub-int v10, v10, v16

    add-int/lit16 v10, v10, 0x80

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 361
    aget v11, p1, v15

    shl-int v12, v8, v6

    not-int v12, v12

    and-int/2addr v11, v12

    shl-int/2addr v10, v6

    or-int/2addr v10, v11

    aput v10, p1, v15

    .line 355
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 348
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 364
    :cond_4
    return-void
.end method

.method private static keep([Lkr/cq/common/quiz/PortraitMatcher$Seed;Lkr/cq/common/quiz/PortraitMatcher$Seed;)V
    .locals 5

    .line 308
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_3

    aget-object v1, p0, v0

    if-eqz v1, :cond_1

    iget-wide v1, p1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->score:D

    aget-object v3, p0, v0

    iget-wide v3, v3, Lkr/cq/common/quiz/PortraitMatcher$Seed;->score:D

    cmpl-double v1, v1, v3

    if-lez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 309
    :cond_1
    :goto_1
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    :goto_2
    if-le v1, v0, :cond_2

    add-int/lit8 v2, v1, -0x1

    aget-object v2, p0, v2

    aput-object v2, p0, v1

    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 310
    :cond_2
    aput-object p1, p0, v0

    return-void

    .line 312
    :cond_3
    return-void
.end method

.method static match([I[I[D)Lkr/cq/common/quiz/PortraitMatcher$Result;
    .locals 2

    .line 97
    const-wide/32 v0, 0xee6b280

    invoke-static {p0, p1, p2, v0, v1}, Lkr/cq/common/quiz/PortraitMatcher;->match([I[I[DJ)Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p0

    return-object p0
.end method

.method static match([I[I[DJ)Lkr/cq/common/quiz/PortraitMatcher$Result;
    .locals 2

    .line 101
    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-gtz v0, :cond_0

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->unavailable()Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p0

    return-object p0

    .line 102
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 103
    invoke-static {p0, p1, p2}, Lkr/cq/common/quiz/PortraitMatcher;->start([I[I[D)Lkr/cq/common/quiz/PortraitMatcher$Search;

    move-result-object p0

    .line 104
    const-wide/32 p1, 0xee6b280

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p3

    sub-long/2addr p3, v0

    sub-long/2addr p1, p3

    invoke-virtual {p0, p1, p2}, Lkr/cq/common/quiz/PortraitMatcher$Search;->advance(J)Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p0

    .line 105
    if-nez p0, :cond_1

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->unavailable()Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static scoreChannels([[ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;I)[D
    .locals 5

    .line 246
    const/4 v0, 0x6

    new-array v1, v0, [D

    .line 247
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    iget-object v3, p1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_0

    aget-object v3, p0, v2

    invoke-static {v3, p1, p2, p3, v2}, Lkr/cq/common/quiz/PortraitMatcher;->correlation([ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;II)D

    move-result-wide v3

    goto :goto_1

    :cond_0
    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    :goto_1
    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 248
    :cond_1
    return-object v1
.end method

.method static start([I[I[D)Lkr/cq/common/quiz/PortraitMatcher$Search;
    .locals 1

    .line 111
    new-instance v0, Lkr/cq/common/quiz/PortraitMatcher$Search;

    invoke-direct {v0, p0, p1, p2}, Lkr/cq/common/quiz/PortraitMatcher$Search;-><init>([I[I[D)V

    return-object v0
.end method

.method private static unavailable()Lkr/cq/common/quiz/PortraitMatcher$Result;
    .locals 3

    .line 108
    new-instance v0, Lkr/cq/common/quiz/PortraitMatcher$Result;

    const/4 v1, 0x4

    new-array v1, v1, [D

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lkr/cq/common/quiz/PortraitMatcher$Result;-><init>([DZ)V

    return-object v0

    nop

    :array_0
    .array-data 8
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
    .end array-data
.end method

.method private static weightedScore([DLkr/cq/common/quiz/PortraitMatcher$Samples;)D
    .locals 16

    .line 251
    nop

    .line 252
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v3, v0

    move-wide v5, v3

    move-wide v7, v5

    move-wide v9, v7

    :goto_0
    const/4 v11, 0x6

    if-ge v2, v11, :cond_3

    move-object/from16 v11, p1

    iget-object v12, v11, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    aget-boolean v12, v12, v2

    if-eqz v12, :cond_2

    .line 253
    const/4 v12, 0x4

    if-ge v2, v12, :cond_1

    if-nez v2, :cond_0

    const-wide v12, 0x3fd999999999999aL    # 0.4

    goto :goto_1

    :cond_0
    const-wide v12, 0x3fc999999999999aL    # 0.2

    :goto_1
    aget-wide v14, p0, v2

    mul-double/2addr v14, v12

    add-double/2addr v5, v14

    add-double/2addr v3, v12

    goto :goto_2

    .line 254
    :cond_1
    aget-wide v12, p0, v2

    add-double/2addr v9, v12

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    add-double/2addr v7, v12

    .line 252
    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 256
    :cond_3
    cmpl-double v2, v3, v0

    if-nez v2, :cond_4

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    goto :goto_3

    :cond_4
    div-double v2, v5, v3

    .line 257
    :goto_3
    cmpl-double v0, v7, v0

    if-lez v0, :cond_5

    const-wide v0, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v2, v0

    const-wide v0, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v9, v0

    div-double/2addr v9, v7

    add-double/2addr v2, v9

    :cond_5
    return-wide v2
.end method
