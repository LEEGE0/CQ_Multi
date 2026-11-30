.class public final Lkr/cq/common/quiz/QuizVision;
.super Ljava/lang/Object;
.source "QuizVision.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/cq/common/quiz/QuizVision$Observation;,
        Lkr/cq/common/quiz/QuizVision$Match;
    }
.end annotation


# static fields
.field private static final UH:I = 0x5b

.field private static final UW:I = 0x22f

.field private static final UX:I = 0x65

.field private static final UY:I = 0x71

.field private static final W:I = 0x300


# instance fields
.field private appliedReset:J

.field private final completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

.field private pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

.field private referenceBox:[I

.field private referenceCenters:[D

.field private referenceConflict:Z

.field private referenceFrame:Lkr/cq/common/quiz/Frame;

.field private referenceHash:J

.field private final resetGeneration:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Lkr/cq/common/quiz/QuizFrameCache;

    invoke-direct {v0}, Lkr/cq/common/quiz/QuizFrameCache;-><init>()V

    iput-object v0, p0, Lkr/cq/common/quiz/QuizVision;->completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lkr/cq/common/quiz/QuizVision;->resetGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private static anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D
    .locals 18

    .line 268
    move-object/from16 v0, p1

    .line 269
    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    const/4 v4, -0x3

    .line 271
    :goto_0
    const/4 v5, 0x3

    if-le v4, v5, :cond_0

    .line 272
    return-wide v1

    .line 274
    :cond_0
    nop

    .line 275
    const/4 v6, -0x3

    :goto_1
    if-gt v6, v5, :cond_4

    .line 276
    nop

    .line 277
    nop

    .line 278
    nop

    .line 279
    nop

    .line 280
    const-wide/16 v8, 0x0

    move-wide v10, v8

    move-wide v12, v10

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_2
    iget v3, v0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->height:I

    if-ge v14, v3, :cond_2

    .line 281
    const/4 v3, 0x0

    .line 282
    :goto_3
    iget v5, v0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->width:I

    if-ge v3, v5, :cond_1

    .line 283
    nop

    .line 284
    iget v5, v0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->y:I

    add-int/2addr v5, v14

    add-int/2addr v5, v4

    mul-int/lit16 v5, v5, 0x300

    iget v7, v0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->x:I

    add-int/2addr v5, v7

    add-int/2addr v5, v3

    add-int/2addr v5, v6

    aget v5, p0, v5

    invoke-static {v5}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v5

    move v7, v4

    int-to-double v4, v5

    .line 285
    add-double/2addr v10, v4

    .line 286
    mul-double v16, v4, v4

    add-double v8, v8, v16

    .line 287
    move-wide/from16 v16, v8

    iget-object v8, v0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->centered:[D

    aget-wide v8, v8, v15

    mul-double/2addr v4, v8

    add-double/2addr v12, v4

    .line 288
    add-int/lit8 v3, v3, 0x2

    .line 289
    nop

    .line 290
    add-int/lit8 v15, v15, 0x1

    .line 291
    nop

    .line 292
    move v4, v7

    move-wide/from16 v8, v16

    const/4 v5, 0x3

    goto :goto_3

    .line 280
    :cond_1
    move v7, v4

    add-int/lit8 v14, v14, 0x2

    const/4 v5, 0x3

    goto :goto_2

    .line 294
    :cond_2
    move v7, v4

    .line 295
    mul-double/2addr v10, v10

    int-to-double v3, v15

    div-double/2addr v10, v3

    sub-double/2addr v8, v10

    .line 296
    mul-int/lit8 v15, v15, 0x19

    int-to-double v3, v15

    cmpl-double v3, v8, v3

    if-lez v3, :cond_3

    .line 297
    iget-wide v3, v0, Lkr/cq/common/quiz/QuizTemplates$Anchor;->energy:D

    mul-double/2addr v8, v3

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    div-double/2addr v12, v3

    invoke-static {v1, v2, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 299
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 300
    nop

    .line 275
    move v4, v7

    const/4 v5, 0x3

    goto :goto_1

    .line 302
    :cond_4
    move v7, v4

    add-int/lit8 v4, v7, 0x1

    .line 303
    goto :goto_0
.end method

.method private static centers(Lkr/cq/common/quiz/Frame;)[D
    .locals 22

    .line 308
    nop

    .line 309
    const v0, 0xc6b5

    new-array v1, v0, [Z

    .line 310
    new-array v2, v0, [I

    .line 311
    new-array v3, v0, [Z

    .line 312
    const/16 v4, 0x22f

    new-array v5, v4, [Z

    .line 313
    new-array v6, v0, [I

    .line 314
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    const/16 v9, 0x5b

    if-ge v8, v9, :cond_4

    .line 315
    move v9, v7

    :goto_1
    if-ge v9, v4, :cond_3

    .line 316
    move-object/from16 v11, p0

    iget-object v12, v11, Lkr/cq/common/quiz/Frame;->pixels:[I

    add-int/lit8 v13, v8, 0x71

    mul-int/lit16 v13, v13, 0x300

    add-int/2addr v13, v9

    add-int/lit8 v13, v13, 0x65

    aget v12, v12, v13

    .line 317
    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    .line 318
    shr-int/lit8 v14, v12, 0x8

    and-int/lit16 v14, v14, 0xff

    .line 319
    and-int/lit16 v15, v12, 0xff

    .line 320
    invoke-static {v12}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v12

    .line 321
    mul-int/lit16 v4, v8, 0x22f

    add-int/2addr v4, v9

    aput v12, v2, v4

    .line 322
    nop

    .line 323
    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v13, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    sub-int/2addr v10, v13

    const/16 v13, 0x1b

    if-le v10, v13, :cond_0

    const/16 v10, 0xda

    if-lt v12, v10, :cond_1

    :cond_0
    const/16 v10, 0x55

    if-ge v12, v10, :cond_2

    :cond_1
    const/4 v10, 0x1

    goto :goto_2

    :cond_2
    move v10, v7

    :goto_2
    aput-boolean v10, v1, v4

    .line 315
    add-int/lit8 v9, v9, 0x1

    const/16 v4, 0x22f

    goto :goto_1

    .line 314
    :cond_3
    move-object/from16 v11, p0

    add-int/lit8 v8, v8, 0x1

    const/16 v4, 0x22f

    goto :goto_0

    .line 327
    :cond_4
    invoke-static {v1}, Lkr/cq/common/quiz/QuizVision;->close([Z)[Z

    move-result-object v4

    .line 328
    move v8, v7

    :goto_3
    if-ge v8, v0, :cond_b

    .line 329
    aget-boolean v12, v4, v8

    if-eqz v12, :cond_a

    aget-boolean v12, v3, v8

    if-eqz v12, :cond_5

    .line 330
    goto/16 :goto_8

    .line 332
    :cond_5
    aput v8, v6, v7

    .line 333
    const/4 v12, 0x1

    aput-boolean v12, v3, v8

    .line 334
    nop

    .line 335
    nop

    .line 336
    nop

    .line 337
    nop

    .line 338
    nop

    .line 339
    move v0, v7

    move v13, v0

    move v15, v13

    const/4 v12, 0x1

    const/16 v14, 0x22f

    .line 340
    :goto_4
    if-ge v13, v12, :cond_9

    .line 341
    add-int/lit8 v19, v13, 0x1

    aget v13, v6, v13

    .line 342
    rem-int/lit16 v11, v13, 0x22f

    .line 343
    const/16 v10, 0x22f

    div-int/2addr v13, v10

    .line 344
    invoke-static {v14, v11}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 345
    invoke-static {v15, v11}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 346
    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 347
    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 348
    add-int/lit8 v10, v13, -0x1

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 349
    :goto_5
    add-int/lit8 v7, v13, 0x1

    move/from16 v20, v0

    const/16 v0, 0x5a

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-gt v10, v7, :cond_8

    .line 350
    add-int/lit8 v0, v11, -0x1

    const/4 v7, 0x0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 351
    :goto_6
    add-int/lit8 v7, v11, 0x1

    move/from16 v21, v9

    const/16 v9, 0x22e

    invoke-static {v9, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-gt v0, v7, :cond_7

    .line 352
    mul-int/lit16 v7, v10, 0x22f

    add-int/2addr v7, v0

    .line 353
    aget-boolean v9, v4, v7

    if-eqz v9, :cond_6

    aget-boolean v9, v3, v7

    if-nez v9, :cond_6

    .line 354
    const/4 v9, 0x1

    aput-boolean v9, v3, v7

    .line 355
    add-int/lit8 v9, v12, 0x1

    aput v7, v6, v12

    move v12, v9

    .line 351
    :cond_6
    add-int/lit8 v0, v0, 0x1

    move/from16 v9, v21

    goto :goto_6

    .line 349
    :cond_7
    add-int/lit8 v10, v10, 0x1

    move/from16 v0, v20

    move/from16 v9, v21

    const/4 v7, 0x0

    goto :goto_5

    .line 359
    :cond_8
    move/from16 v21, v9

    move/from16 v13, v19

    move/from16 v0, v20

    const/4 v7, 0x0

    goto :goto_4

    .line 360
    :cond_9
    const/16 v7, 0x64

    if-lt v12, v7, :cond_a

    sub-int v7, v15, v14

    const/16 v10, 0xb

    if-lt v7, v10, :cond_a

    sub-int v7, v0, v9

    const/16 v9, 0x18

    if-lt v7, v9, :cond_a

    const/16 v7, 0x30

    if-lt v0, v7, :cond_a

    .line 361
    add-int/lit8 v14, v14, -0x3

    const/4 v0, 0x0

    invoke-static {v0, v14}, Ljava/lang/Math;->max(II)I

    move-result v7

    :goto_7
    add-int/lit8 v0, v15, 0x3

    const/16 v9, 0x22e

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-gt v7, v0, :cond_a

    .line 362
    const/4 v0, 0x1

    aput-boolean v0, v5, v7

    .line 361
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 328
    :cond_a
    :goto_8
    add-int/lit8 v8, v8, 0x1

    const v0, 0xc6b5

    const/4 v7, 0x0

    const/16 v9, 0x5b

    goto/16 :goto_3

    .line 366
    :cond_b
    const v0, 0xc6b5

    new-array v0, v0, [D

    .line 367
    const/4 v12, 0x1

    :goto_9
    const/16 v3, 0x5a

    if-ge v12, v3, :cond_e

    .line 368
    const/4 v4, 0x1

    :goto_a
    const/16 v6, 0x22e

    if-ge v4, v6, :cond_d

    .line 369
    mul-int/lit16 v7, v12, 0x22f

    add-int/2addr v7, v4

    .line 370
    aget-boolean v8, v1, v7

    if-eqz v8, :cond_c

    .line 371
    add-int/lit16 v8, v7, -0x22f

    add-int/lit8 v9, v8, -0x1

    aget v9, v2, v9

    aget v10, v2, v8

    const/4 v11, 0x1

    add-int/2addr v8, v11

    aget v8, v2, v8

    .line 372
    add-int/lit8 v11, v7, -0x1

    aget v11, v2, v11

    add-int/lit8 v13, v7, 0x1

    aget v13, v2, v13

    .line 373
    add-int/lit16 v14, v7, 0x22f

    add-int/lit8 v15, v14, -0x1

    aget v15, v2, v15

    aget v17, v2, v14

    const/16 v16, 0x1

    add-int/lit8 v14, v14, 0x1

    aget v14, v2, v14

    .line 374
    neg-int v9, v9

    add-int v18, v9, v8

    mul-int/lit8 v11, v11, 0x2

    sub-int v18, v18, v11

    mul-int/lit8 v13, v13, 0x2

    add-int v18, v18, v13

    sub-int v18, v18, v15

    add-int v18, v18, v14

    .line 375
    mul-int/lit8 v10, v10, 0x2

    sub-int/2addr v9, v10

    sub-int/2addr v9, v8

    add-int/2addr v9, v15

    mul-int/lit8 v17, v17, 0x2

    add-int v9, v9, v17

    add-int/2addr v9, v14

    .line 376
    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(I)I

    move-result v8

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    add-int/2addr v8, v9

    const/16 v9, 0x15e

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    int-to-double v8, v8

    aput-wide v8, v0, v7

    goto :goto_b

    .line 370
    :cond_c
    const/16 v16, 0x1

    .line 368
    :goto_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 367
    :cond_d
    const/16 v16, 0x1

    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 380
    :cond_e
    const/16 v16, 0x1

    const-wide v1, 0x3fdccccccccccccdL    # 0.45

    invoke-static {v0, v5, v1, v2}, Lkr/cq/common/quiz/QuizVision;->peaks([D[ZD)[D

    move-result-object v1

    .line 381
    const-wide v2, 0x3fd6666666666666L    # 0.35

    invoke-static {v0, v5, v2, v3}, Lkr/cq/common/quiz/QuizVision;->peaks([D[ZD)[D

    move-result-object v2

    .line 382
    array-length v3, v1

    const/4 v4, 0x4

    if-eq v3, v4, :cond_f

    .line 383
    const/4 v0, 0x0

    new-array v0, v0, [D

    return-object v0

    .line 385
    :cond_f
    array-length v3, v2

    if-ne v3, v4, :cond_10

    move/from16 v12, v16

    goto :goto_c

    :cond_10
    const/4 v12, 0x0

    .line 386
    :goto_c
    if-eqz v12, :cond_12

    .line 387
    const/4 v3, 0x0

    :goto_d
    if-ge v3, v4, :cond_12

    .line 388
    aget-wide v5, v1, v3

    aget-wide v7, v2, v3

    sub-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x40297ae147ae147cL    # 12.740000000000002

    cmpl-double v5, v5, v7

    if-lez v5, :cond_11

    .line 389
    const/4 v12, 0x0

    .line 387
    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 393
    :cond_12
    if-nez v12, :cond_1d

    .line 394
    nop

    .line 395
    nop

    .line 396
    const-wide/16 v2, 0x0

    const-wide v5, 0x4081780000000000L    # 559.0

    move-wide v7, v2

    move/from16 v12, v16

    :goto_e
    if-ge v12, v4, :cond_13

    .line 397
    aget-wide v9, v1, v12

    add-int/lit8 v11, v12, -0x1

    aget-wide v13, v1, v11

    sub-double/2addr v9, v13

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    .line 398
    aget-wide v9, v1, v12

    aget-wide v13, v1, v11

    sub-double/2addr v9, v13

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 396
    add-int/lit8 v12, v12, 0x1

    goto :goto_e

    .line 400
    :cond_13
    const-wide v9, 0x3ffa666666666666L    # 1.65

    mul-double/2addr v5, v9

    cmpl-double v5, v7, v5

    if-lez v5, :cond_14

    .line 401
    const/4 v0, 0x0

    new-array v0, v0, [D

    return-object v0

    .line 403
    :cond_14
    const/4 v5, 0x0

    :goto_f
    if-ge v5, v4, :cond_1c

    .line 404
    nop

    .line 405
    nop

    .line 406
    const/16 v6, 0x20

    move-wide v8, v2

    const/4 v7, 0x0

    :goto_10
    const/16 v10, 0x56

    if-ge v6, v10, :cond_19

    .line 407
    nop

    .line 408
    aget-wide v10, v1, v5

    double-to-int v10, v10

    add-int/lit8 v10, v10, -0x65

    sub-int/2addr v10, v4

    move-wide v11, v2

    .line 409
    :goto_11
    aget-wide v13, v1, v5

    double-to-int v13, v13

    add-int/lit8 v13, v13, -0x65

    add-int/2addr v13, v4

    if-gt v10, v13, :cond_17

    .line 410
    if-ltz v10, :cond_15

    const/16 v13, 0x22f

    if-ge v10, v13, :cond_16

    .line 411
    mul-int/lit16 v14, v6, 0x22f

    add-int/2addr v14, v10

    aget-wide v14, v0, v14

    add-double/2addr v11, v14

    goto :goto_12

    .line 410
    :cond_15
    const/16 v13, 0x22f

    .line 409
    :cond_16
    :goto_12
    add-int/lit8 v10, v10, 0x1

    goto :goto_11

    .line 414
    :cond_17
    const/16 v13, 0x22f

    add-double/2addr v8, v11

    .line 415
    const-wide v14, 0x4062c00000000000L    # 150.0

    cmpl-double v10, v11, v14

    if-ltz v10, :cond_18

    add-int/lit8 v7, v7, 0x1

    .line 406
    :cond_18
    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    .line 420
    :cond_19
    const/16 v13, 0x22f

    const/16 v6, 0x12

    if-lt v7, v6, :cond_1b

    const-wide v6, 0x40c8420000000000L    # 12420.0

    cmpg-double v6, v8, v6

    if-gez v6, :cond_1a

    goto :goto_13

    .line 403
    :cond_1a
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 421
    :cond_1b
    :goto_13
    const/4 v0, 0x0

    new-array v0, v0, [D

    return-object v0

    .line 403
    :cond_1c
    const/4 v0, 0x0

    goto :goto_14

    .line 393
    :cond_1d
    const/4 v0, 0x0

    .line 425
    :goto_14
    aget-wide v2, v1, v0

    const-wide v5, 0x405d400000000000L    # 117.0

    cmpg-double v0, v2, v5

    if-ltz v0, :cond_21

    const/4 v0, 0x3

    aget-wide v2, v1, v0

    const-wide v5, 0x4084180000000000L    # 643.0

    cmpl-double v0, v2, v5

    if-lez v0, :cond_1e

    const/4 v0, 0x0

    goto :goto_16

    .line 428
    :cond_1e
    move/from16 v10, v16

    :goto_15
    if-ge v10, v4, :cond_20

    .line 429
    aget-wide v2, v1, v10

    add-int/lit8 v0, v10, -0x1

    aget-wide v5, v1, v0

    sub-double/2addr v2, v5

    const-wide v5, 0x404e07ae147ae148L    # 60.06

    cmpl-double v0, v2, v5

    if-lez v0, :cond_1f

    .line 430
    const/4 v0, 0x0

    new-array v0, v0, [D

    return-object v0

    .line 428
    :cond_1f
    const/4 v0, 0x0

    add-int/lit8 v10, v10, 0x1

    goto :goto_15

    .line 433
    :cond_20
    return-object v1

    .line 425
    :cond_21
    const/4 v0, 0x0

    .line 426
    :goto_16
    new-array v0, v0, [D

    return-object v0
.end method

.method private static channelScore([II[I[ZII[II)D
    .locals 29

    .line 678
    move/from16 v0, p4

    move/from16 v1, p5

    .line 679
    nop

    .line 680
    nop

    .line 681
    nop

    .line 682
    nop

    .line 683
    const/4 v4, 0x0

    move v5, v4

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    :goto_0
    if-ge v5, v0, :cond_1

    .line 684
    aget v14, p2, v5

    aget v14, p0, v14

    shr-int v14, v14, p1

    and-int/lit16 v14, v14, 0xff

    int-to-double v14, v14

    .line 685
    add-double/2addr v6, v14

    .line 686
    aget v16, p6, v5

    add-int v16, p7, v16

    aget v16, p0, v16

    shr-int v2, v16, p1

    and-int/lit16 v2, v2, 0xff

    int-to-double v2, v2

    .line 687
    add-double/2addr v10, v2

    .line 688
    aget-boolean v16, p3, v5

    if-eqz v16, :cond_0

    .line 689
    add-double/2addr v8, v14

    .line 690
    add-double/2addr v12, v2

    .line 683
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 693
    :cond_1
    int-to-double v2, v0

    .line 694
    div-double/2addr v6, v2

    .line 695
    int-to-double v14, v1

    .line 696
    div-double/2addr v8, v14

    .line 697
    div-double/2addr v10, v2

    .line 698
    div-double/2addr v12, v14

    .line 699
    nop

    .line 700
    nop

    .line 701
    nop

    .line 702
    nop

    .line 703
    nop

    .line 704
    nop

    .line 705
    move v1, v4

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    .line 706
    :goto_1
    if-ge v1, v0, :cond_3

    .line 707
    nop

    .line 708
    aget v16, p2, v1

    aget v16, p0, v16

    shr-int v0, v16, p1

    and-int/lit16 v0, v0, 0xff

    move-wide/from16 v23, v2

    int-to-double v2, v0

    sub-double/2addr v2, v6

    .line 709
    nop

    .line 710
    aget v0, p6, v1

    add-int v0, p7, v0

    aget v0, p0, v0

    shr-int v0, v0, p1

    and-int/lit16 v0, v0, 0xff

    move-wide/from16 v25, v6

    int-to-double v6, v0

    sub-double/2addr v6, v10

    .line 711
    mul-double v27, v2, v2

    add-double v17, v17, v27

    .line 712
    mul-double v27, v6, v6

    add-double v4, v4, v27

    .line 713
    mul-double/2addr v2, v6

    add-double/2addr v14, v2

    .line 714
    aget-boolean v0, p3, v1

    if-eqz v0, :cond_2

    .line 715
    aget v0, p2, v1

    aget v0, p0, v0

    shr-int v0, v0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-double v2, v0

    sub-double/2addr v2, v8

    .line 716
    aget v0, p6, v1

    add-int v0, p7, v0

    aget v0, p0, v0

    shr-int v0, v0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-double v6, v0

    sub-double/2addr v6, v12

    .line 717
    mul-double v27, v2, v2

    add-double v23, v23, v27

    .line 718
    mul-double v27, v6, v6

    add-double v19, v19, v27

    .line 719
    mul-double/2addr v2, v6

    add-double v21, v21, v2

    move-wide/from16 v2, v23

    goto :goto_2

    .line 714
    :cond_2
    move-wide/from16 v2, v23

    .line 721
    :goto_2
    nop

    .line 722
    add-int/lit8 v1, v1, 0x1

    .line 723
    nop

    .line 724
    nop

    .line 725
    move/from16 v0, p4

    move-wide/from16 v6, v25

    goto :goto_1

    .line 726
    :cond_3
    move-wide/from16 v23, v2

    .line 727
    mul-int/lit8 v0, p4, 0x19

    int-to-double v0, v0

    .line 728
    cmpg-double v2, v17, v0

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    if-gez v2, :cond_4

    .line 729
    return-wide v6

    .line 731
    :cond_4
    mul-int/lit8 v2, p5, 0x19

    int-to-double v2, v2

    .line 732
    cmpg-double v8, v23, v2

    if-gez v8, :cond_5

    .line 733
    return-wide v6

    .line 735
    :cond_5
    cmpg-double v0, v4, v0

    if-ltz v0, :cond_7

    cmpg-double v0, v19, v2

    if-gez v0, :cond_6

    goto :goto_3

    .line 738
    :cond_6
    const-wide v0, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v14, v0

    mul-double v4, v4, v17

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    div-double/2addr v14, v0

    const-wide v0, 0x3fe4cccccccccccdL    # 0.65

    mul-double v21, v21, v0

    mul-double v19, v19, v23

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    div-double v21, v21, v0

    add-double v14, v14, v21

    return-wide v14

    .line 736
    :cond_7
    :goto_3
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method private clearComparison()V
    .locals 2

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/cq/common/quiz/QuizVision;->pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

    iput-object v0, p0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    iput-object v0, p0, Lkr/cq/common/quiz/QuizVision;->referenceBox:[I

    iput-object v0, p0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lkr/cq/common/quiz/QuizVision;->referenceHash:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/cq/common/quiz/QuizVision;->referenceConflict:Z

    .line 25
    iget-object v0, p0, Lkr/cq/common/quiz/QuizVision;->completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

    invoke-virtual {v0}, Lkr/cq/common/quiz/QuizFrameCache;->clear()V

    .line 26
    return-void
.end method

.method private static close([Z)[Z
    .locals 12

    .line 438
    array-length v0, p0

    new-array v0, v0, [Z

    array-length v1, p0

    new-array v1, v1, [Z

    .line 439
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x22e

    const/16 v5, 0x5b

    const/16 v6, 0x22f

    const/4 v7, 0x1

    if-ge v3, v5, :cond_5

    move v5, v2

    :goto_1
    if-ge v5, v6, :cond_4

    .line 440
    mul-int/lit16 v8, v3, 0x22f

    add-int v9, v8, v5

    aget-boolean v10, p0, v9

    if-nez v10, :cond_3

    if-nez v5, :cond_0

    move v10, v2

    goto :goto_2

    :cond_0
    add-int/lit8 v10, v5, -0x1

    :goto_2
    add-int/2addr v10, v8

    aget-boolean v10, p0, v10

    if-nez v10, :cond_3

    if-ne v5, v4, :cond_1

    move v10, v5

    goto :goto_3

    :cond_1
    add-int/lit8 v10, v5, 0x1

    :goto_3
    add-int/2addr v8, v10

    aget-boolean v8, p0, v8

    if-eqz v8, :cond_2

    goto :goto_4

    :cond_2
    move v8, v2

    goto :goto_5

    :cond_3
    :goto_4
    move v8, v7

    :goto_5
    aput-boolean v8, v0, v9

    .line 439
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 442
    :cond_5
    move p0, v2

    :goto_6
    const/16 v3, 0x5a

    if-ge p0, v5, :cond_b

    move v8, v2

    :goto_7
    if-ge v8, v6, :cond_a

    .line 443
    mul-int/lit16 v9, p0, 0x22f

    add-int/2addr v9, v8

    aget-boolean v10, v0, v9

    if-nez v10, :cond_9

    if-nez p0, :cond_6

    move v10, v2

    goto :goto_8

    :cond_6
    add-int/lit8 v10, p0, -0x1

    :goto_8
    mul-int/2addr v10, v6

    add-int/2addr v10, v8

    aget-boolean v10, v0, v10

    if-nez v10, :cond_9

    if-ne p0, v3, :cond_7

    move v10, p0

    goto :goto_9

    :cond_7
    add-int/lit8 v10, p0, 0x1

    :goto_9
    mul-int/2addr v10, v6

    add-int/2addr v10, v8

    aget-boolean v10, v0, v10

    if-eqz v10, :cond_8

    goto :goto_a

    :cond_8
    move v10, v2

    goto :goto_b

    :cond_9
    :goto_a
    move v10, v7

    :goto_b
    aput-boolean v10, v1, v9

    .line 442
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_a
    add-int/lit8 p0, p0, 0x1

    goto :goto_6

    .line 445
    :cond_b
    move p0, v2

    :goto_c
    if-ge p0, v5, :cond_10

    move v8, v2

    :goto_d
    if-ge v8, v6, :cond_f

    .line 446
    mul-int/lit16 v9, p0, 0x22f

    add-int v10, v9, v8

    aget-boolean v11, v1, v10

    if-eqz v11, :cond_e

    if-nez v8, :cond_c

    move v11, v2

    goto :goto_e

    :cond_c
    add-int/lit8 v11, v8, -0x1

    :goto_e
    add-int/2addr v11, v9

    aget-boolean v11, v1, v11

    if-eqz v11, :cond_e

    if-ne v8, v4, :cond_d

    move v11, v8

    goto :goto_f

    :cond_d
    add-int/lit8 v11, v8, 0x1

    :goto_f
    add-int/2addr v9, v11

    aget-boolean v9, v1, v9

    if-eqz v9, :cond_e

    move v9, v7

    goto :goto_10

    :cond_e
    move v9, v2

    :goto_10
    aput-boolean v9, v0, v10

    .line 445
    add-int/lit8 v8, v8, 0x1

    goto :goto_d

    :cond_f
    add-int/lit8 p0, p0, 0x1

    goto :goto_c

    .line 448
    :cond_10
    move p0, v2

    :goto_11
    if-ge p0, v5, :cond_15

    move v4, v2

    :goto_12
    if-ge v4, v6, :cond_14

    .line 449
    mul-int/lit16 v8, p0, 0x22f

    add-int/2addr v8, v4

    aget-boolean v9, v0, v8

    if-eqz v9, :cond_13

    if-nez p0, :cond_11

    move v9, v2

    goto :goto_13

    :cond_11
    add-int/lit8 v9, p0, -0x1

    :goto_13
    mul-int/2addr v9, v6

    add-int/2addr v9, v4

    aget-boolean v9, v0, v9

    if-eqz v9, :cond_13

    if-ne p0, v3, :cond_12

    move v9, p0

    goto :goto_14

    :cond_12
    add-int/lit8 v9, p0, 0x1

    :goto_14
    mul-int/2addr v9, v6

    add-int/2addr v9, v4

    aget-boolean v9, v0, v9

    if-eqz v9, :cond_13

    move v9, v7

    goto :goto_15

    :cond_13
    move v9, v2

    :goto_15
    aput-boolean v9, v1, v8

    .line 448
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_14
    add-int/lit8 p0, p0, 0x1

    goto :goto_11

    .line 451
    :cond_15
    return-object v1
.end method

.method private static cyanConfirm([I)Z
    .locals 9

    .line 250
    nop

    .line 251
    nop

    .line 252
    const/4 v0, 0x0

    const/16 v1, 0x14c

    move v2, v0

    move v3, v2

    :goto_0
    const/16 v4, 0x171

    if-ge v1, v4, :cond_2

    .line 253
    const/16 v4, 0x144

    :goto_1
    const/16 v5, 0x1bc

    if-ge v4, v5, :cond_1

    .line 254
    mul-int/lit16 v5, v1, 0x300

    add-int/2addr v5, v4

    aget v5, p0, v5

    .line 255
    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    .line 256
    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xff

    .line 257
    and-int/lit16 v5, v5, 0xff

    .line 258
    add-int/lit8 v3, v3, 0x1

    .line 259
    const/16 v8, 0x82

    if-ge v6, v8, :cond_0

    const/16 v8, 0x7d

    if-le v7, v8, :cond_0

    const/16 v8, 0x96

    if-le v5, v8, :cond_0

    sub-int/2addr v5, v6

    const/16 v8, 0x23

    if-le v5, v8, :cond_0

    sub-int/2addr v7, v6

    const/16 v5, 0x1e

    if-le v7, v5, :cond_0

    .line 260
    add-int/lit8 v2, v2, 0x1

    .line 253
    :cond_0
    add-int/lit8 v4, v4, 0x3

    goto :goto_1

    .line 252
    :cond_1
    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    .line 264
    :cond_2
    int-to-double v1, v2

    int-to-double v3, v3

    const-wide v5, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v3, v5

    cmpl-double p0, v1, v3

    if-ltz p0, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static fullQuartet([D)Z
    .locals 5

    .line 191
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    aget-wide v0, p0, v2

    const-wide v3, 0x4060a00000000000L    # 133.0

    cmpl-double v0, v0, v3

    if-ltz v0, :cond_0

    const/4 v0, 0x3

    aget-wide v0, p0, v0

    const-wide v3, 0x4083a00000000000L    # 628.0

    cmpg-double p0, v0, v3

    if-gtz p0, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method private static hash([I[I)J
    .locals 18

    .line 625
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 626
    const/4 v2, 0x3

    aget v2, p1, v2

    const/4 v3, 0x1

    aget v4, p1, v3

    sub-int/2addr v2, v4

    add-int/2addr v2, v3

    int-to-double v4, v2

    const-wide v6, 0x3fe28f5c28f5c28fL    # 0.58

    mul-double/2addr v4, v6

    double-to-int v2, v4

    .line 627
    const/4 v4, 0x2

    aget v4, p1, v4

    const/4 v5, 0x0

    aget v6, p1, v5

    sub-int/2addr v4, v6

    add-int/2addr v4, v3

    .line 628
    nop

    .line 629
    move v6, v5

    move v7, v6

    :goto_0
    if-ge v6, v2, :cond_2

    .line 630
    move v8, v5

    .line 631
    :goto_1
    if-ge v8, v4, :cond_1

    .line 632
    int-to-double v9, v8

    add-int/lit8 v11, v4, -0x1

    int-to-double v11, v11

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double/2addr v11, v13

    sub-double/2addr v9, v11

    int-to-double v11, v4

    const-wide v15, 0x3fdeb851eb851eb8L    # 0.48

    mul-double/2addr v11, v15

    div-double/2addr v9, v11

    .line 633
    nop

    .line 634
    int-to-double v11, v6

    add-int/lit8 v15, v2, -0x1

    move-object/from16 v17, v1

    int-to-double v0, v15

    div-double/2addr v0, v13

    sub-double/2addr v11, v0

    int-to-double v0, v2

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v13

    div-double/2addr v11, v0

    .line 635
    mul-double/2addr v9, v9

    mul-double/2addr v11, v11

    add-double/2addr v9, v11

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, v9, v0

    if-gtz v0, :cond_0

    .line 636
    aget v0, p1, v3

    add-int/2addr v0, v6

    mul-int/lit16 v0, v0, 0x300

    aget v1, p1, v5

    add-int/2addr v0, v1

    add-int/2addr v0, v8

    aget v0, p0, v0

    div-int/lit8 v0, v0, 0x20

    .line 637
    aget v1, v17, v0

    add-int/2addr v1, v3

    aput v1, v17, v0

    .line 638
    add-int/lit8 v7, v7, 0x1

    .line 640
    :cond_0
    add-int/lit8 v8, v8, 0x1

    .line 641
    nop

    .line 642
    move-object/from16 v1, v17

    const/16 v0, 0x8

    goto :goto_1

    .line 629
    :cond_1
    move-object/from16 v17, v1

    add-int/lit8 v6, v6, 0x1

    const/16 v0, 0x8

    goto :goto_0

    .line 644
    :cond_2
    move-object/from16 v17, v1

    .line 645
    nop

    .line 646
    const-wide/16 v0, 0x0

    if-nez v7, :cond_3

    .line 647
    return-wide v0

    .line 649
    :cond_3
    move v2, v5

    :goto_2
    const/16 v3, 0x8

    if-ge v2, v3, :cond_5

    .line 650
    move v3, v5

    :goto_3
    aget v4, v17, v2

    int-to-double v8, v4

    const-wide/high16 v10, 0x4040000000000000L    # 32.0

    mul-double/2addr v8, v10

    int-to-double v10, v7

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v4, v8

    const/16 v6, 0x8

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 651
    mul-int/lit8 v4, v2, 0x8

    add-int/2addr v4, v3

    const-wide/16 v8, 0x1

    shl-long/2addr v8, v4

    or-long/2addr v0, v8

    .line 650
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 649
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 654
    :cond_5
    return-wide v0
.end method

.method private static match([I[I[I[D)Lkr/cq/common/quiz/QuizVision$Match;
    .locals 0

    .line 668
    invoke-static {p1, p2, p3}, Lkr/cq/common/quiz/PortraitMatcher;->match([I[I[D)Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p0

    .line 669
    new-instance p1, Lkr/cq/common/quiz/QuizVision$Match;

    iget-object p2, p0, Lkr/cq/common/quiz/PortraitMatcher$Result;->scores:[D

    iget-boolean p0, p0, Lkr/cq/common/quiz/PortraitMatcher$Result;->colorConsistent:Z

    invoke-direct {p1, p2, p0}, Lkr/cq/common/quiz/QuizVision$Match;-><init>([DZ)V

    return-object p1
.end method

.method private static match([I[I[I[DJ)Lkr/cq/common/quiz/QuizVision$Match;
    .locals 0

    .line 673
    invoke-static {p1, p2, p3, p4, p5}, Lkr/cq/common/quiz/PortraitMatcher;->match([I[I[DJ)Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p0

    .line 674
    new-instance p1, Lkr/cq/common/quiz/QuizVision$Match;

    iget-object p2, p0, Lkr/cq/common/quiz/PortraitMatcher$Result;->scores:[D

    iget-boolean p0, p0, Lkr/cq/common/quiz/PortraitMatcher$Result;->colorConsistent:Z

    invoke-direct {p1, p2, p0}, Lkr/cq/common/quiz/QuizVision$Match;-><init>([DZ)V

    return-object p1
.end method

.method private static none()Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 9

    .line 78
    new-instance v8, Lkr/cq/common/quiz/QuizVision$Observation;

    const/4 v0, 0x0

    new-array v3, v0, [D

    new-array v4, v0, [D

    const-wide/16 v5, 0x0

    const-string v7, "\ucc3d \uc5c6\uc74c"

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;)V

    return-object v8
.end method

.method private static patchSimilarity(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIIIIII)D
    .locals 10

    .line 224
    const/4 v9, 0x2

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lkr/cq/common/quiz/QuizVision;->patchSimilarity(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIIIIIII)D

    move-result-wide v0

    return-wide v0
.end method

.method private static patchSimilarity(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIIIIIII)D
    .locals 33

    .line 228
    move/from16 v0, p8

    .line 229
    neg-int v1, v0

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    move v4, v1

    :goto_0
    if-gt v4, v0, :cond_c

    move v5, v1

    :goto_1
    if-gt v5, v0, :cond_b

    .line 230
    nop

    .line 231
    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    :goto_2
    const/4 v15, 0x4

    if-ge v9, v15, :cond_9

    .line 232
    nop

    .line 233
    const/4 v6, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    :goto_3
    move/from16 v7, p5

    if-ge v15, v7, :cond_6

    const/4 v8, 0x0

    :goto_4
    move/from16 v0, p4

    if-ge v8, v0, :cond_5

    .line 234
    add-int v0, p2, v8

    move/from16 v26, v1

    add-int v1, p3, v15

    add-int v27, v0, p6

    add-int v7, v27, v5

    add-int v27, v1, p7

    move/from16 v28, v5

    add-int v5, v27, v4

    .line 235
    if-ltz v0, :cond_4

    move/from16 v27, v4

    const/16 v4, 0x300

    if-ge v0, v4, :cond_3

    if-ltz v7, :cond_3

    if-ge v7, v4, :cond_3

    if-ltz v1, :cond_3

    const/16 v4, 0x1b0

    if-ge v1, v4, :cond_3

    if-ltz v5, :cond_3

    if-lt v5, v4, :cond_0

    move-object/from16 v4, p0

    move-wide/from16 v29, v2

    goto :goto_7

    .line 236
    :cond_0
    move-object/from16 v4, p0

    move-wide/from16 v29, v2

    iget-object v2, v4, Lkr/cq/common/quiz/Frame;->pixels:[I

    mul-int/lit16 v1, v1, 0x300

    add-int/2addr v1, v0

    aget v0, v2, v1

    move-object/from16 v1, p1

    iget-object v2, v1, Lkr/cq/common/quiz/Frame;->pixels:[I

    mul-int/lit16 v5, v5, 0x300

    add-int/2addr v5, v7

    aget v2, v2, v5

    .line 237
    if-nez v9, :cond_1

    invoke-static {v0}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v0

    goto :goto_5

    :cond_1
    mul-int/lit8 v1, v9, 0x8

    rsub-int/lit8 v1, v1, 0x18

    ushr-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    :goto_5
    int-to-double v0, v0

    .line 238
    if-nez v9, :cond_2

    invoke-static {v2}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v2

    goto :goto_6

    :cond_2
    mul-int/lit8 v3, v9, 0x8

    rsub-int/lit8 v3, v3, 0x18

    ushr-int/2addr v2, v3

    and-int/lit16 v2, v2, 0xff

    :goto_6
    int-to-double v2, v2

    .line 239
    add-double v18, v18, v0

    add-double v22, v22, v2

    mul-double v31, v0, v0

    add-double v16, v16, v31

    mul-double v31, v2, v2

    add-double v20, v20, v31

    mul-double/2addr v0, v2

    add-double v24, v24, v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 235
    :cond_3
    move-object/from16 v4, p0

    move-wide/from16 v29, v2

    goto :goto_7

    :cond_4
    move-wide/from16 v29, v2

    move/from16 v27, v4

    move-object/from16 v4, p0

    .line 233
    :goto_7
    add-int v8, v8, p9

    move/from16 v7, p5

    move/from16 v0, p8

    move/from16 v1, v26

    move/from16 v4, v27

    move/from16 v5, v28

    move-wide/from16 v2, v29

    goto/16 :goto_4

    :cond_5
    move/from16 v26, v1

    move-wide/from16 v29, v2

    move/from16 v27, v4

    move/from16 v28, v5

    move-object/from16 v4, p0

    add-int v15, v15, p9

    move/from16 v0, p8

    move/from16 v4, v27

    goto/16 :goto_3

    .line 241
    :cond_6
    move/from16 v26, v1

    move-wide/from16 v29, v2

    move/from16 v27, v4

    move/from16 v28, v5

    move-object/from16 v4, p0

    mul-double v0, v18, v18

    int-to-double v2, v6

    div-double/2addr v0, v2

    sub-double v16, v16, v0

    mul-double v0, v22, v22

    div-double/2addr v0, v2

    sub-double v20, v20, v0

    .line 242
    mul-int/lit8 v6, v6, 0x19

    int-to-double v0, v6

    cmpl-double v5, v16, v0

    if-ltz v5, :cond_8

    cmpl-double v0, v20, v0

    if-ltz v0, :cond_8

    if-nez v9, :cond_7

    const-wide v0, 0x3fd999999999999aL    # 0.4

    goto :goto_8

    :cond_7
    const-wide v0, 0x3fc999999999999aL    # 0.2

    :goto_8
    mul-double v18, v18, v22

    div-double v18, v18, v2

    sub-double v24, v24, v18

    mul-double v24, v24, v0

    mul-double v16, v16, v20

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    div-double v24, v24, v2

    add-double v11, v11, v24

    add-double/2addr v13, v0

    add-int/lit8 v10, v10, 0x1

    .line 231
    :cond_8
    add-int/lit8 v9, v9, 0x1

    move/from16 v0, p8

    move/from16 v1, v26

    move/from16 v4, v27

    move/from16 v5, v28

    move-wide/from16 v2, v29

    goto/16 :goto_2

    .line 244
    :cond_9
    move/from16 v26, v1

    move-wide/from16 v29, v2

    move/from16 v27, v4

    move/from16 v28, v5

    move-object/from16 v4, p0

    const/4 v0, 0x3

    if-lt v10, v0, :cond_a

    div-double/2addr v11, v13

    move-wide/from16 v2, v29

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    goto :goto_9

    :cond_a
    move-wide/from16 v2, v29

    .line 229
    :goto_9
    add-int/lit8 v5, v28, 0x1

    move/from16 v0, p8

    move/from16 v1, v26

    move/from16 v4, v27

    goto/16 :goto_1

    :cond_b
    move/from16 v26, v1

    move/from16 v27, v4

    move-object/from16 v4, p0

    add-int/lit8 v0, v27, 0x1

    move v4, v0

    move/from16 v0, p8

    goto/16 :goto_0

    .line 246
    :cond_c
    return-wide v2
.end method

.method private static peaks([D[ZD)[D
    .locals 22

    .line 456
    nop

    .line 457
    const/16 v0, 0x22f

    new-array v1, v0, [D

    .line 458
    new-array v2, v0, [D

    .line 459
    const-wide v3, 0x4056c00000000000L    # 91.0

    mul-double v3, v3, p2

    double-to-int v3, v3

    .line 460
    nop

    .line 461
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/16 v6, 0x56

    if-ge v5, v0, :cond_1

    .line 462
    aget-boolean v7, p1, v5

    if-eqz v7, :cond_0

    .line 463
    move v7, v3

    :goto_1
    if-ge v7, v6, :cond_0

    .line 464
    aget-wide v8, v1, v5

    mul-int/lit16 v10, v7, 0x22f

    add-int/2addr v10, v5

    aget-wide v10, p0, v10

    add-double/2addr v8, v10

    aput-wide v8, v1, v5

    .line 463
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 461
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 468
    :cond_1
    nop

    .line 469
    const/4 v5, 0x4

    move v7, v5

    :goto_2
    const/16 v8, 0x22b

    if-ge v7, v8, :cond_3

    .line 470
    const/4 v8, -0x4

    :goto_3
    if-gt v8, v5, :cond_2

    .line 471
    aget-wide v9, v2, v7

    add-int v11, v7, v8

    aget-wide v11, v1, v11

    const-wide/high16 v13, 0x4022000000000000L    # 9.0

    div-double/2addr v11, v13

    add-double/2addr v9, v11

    aput-wide v9, v2, v7

    .line 470
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 469
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 474
    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 475
    move v7, v5

    :goto_4
    if-ge v7, v8, :cond_5

    .line 476
    aget-boolean v9, p1, v7

    if-eqz v9, :cond_4

    aget-wide v9, v2, v7

    rsub-int/lit8 v11, v3, 0x56

    mul-int/lit8 v11, v11, 0x1e

    int-to-double v11, v11

    cmpl-double v9, v9, v11

    if-lez v9, :cond_4

    aget-wide v9, v2, v7

    add-int/lit8 v11, v7, -0x1

    aget-wide v11, v2, v11

    cmpl-double v9, v9, v11

    if-ltz v9, :cond_4

    aget-wide v9, v2, v7

    add-int/lit8 v11, v7, 0x1

    aget-wide v11, v2, v11

    cmpl-double v9, v9, v11

    if-lez v9, :cond_4

    .line 477
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 475
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 480
    :cond_5
    new-instance v3, Lkr/cq/common/quiz/QuizVision$1;

    invoke-direct {v3, v2}, Lkr/cq/common/quiz/QuizVision$1;-><init>([D)V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 487
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 488
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 490
    :goto_5
    nop

    .line 491
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_13

    .line 492
    nop

    .line 505
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, v5, :cond_6

    .line 506
    new-array v0, v4, [D

    return-object v0

    .line 508
    :cond_6
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 509
    nop

    .line 510
    nop

    .line 511
    const-wide/high16 v8, -0x4010000000000000L    # -1.0

    const/4 v1, 0x0

    move v6, v4

    .line 513
    :goto_6
    add-int/lit8 v10, v6, 0x3

    .line 514
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-lt v10, v11, :cond_9

    .line 515
    nop

    .line 565
    if-nez v1, :cond_7

    .line 566
    new-array v0, v4, [D

    return-object v0

    .line 568
    :cond_7
    new-array v0, v5, [D

    .line 569
    nop

    :goto_7
    if-ge v4, v5, :cond_8

    .line 570
    aget v2, v1, v4

    add-int/lit8 v2, v2, 0x65

    int-to-double v2, v2

    aput-wide v2, v0, v4

    .line 569
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 572
    :cond_8
    return-object v0

    .line 517
    :cond_9
    new-array v11, v5, [I

    .line 518
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    aput v12, v11, v4

    .line 519
    add-int/lit8 v12, v6, 0x1

    .line 520
    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    aput v13, v11, v7

    .line 521
    add-int/lit8 v13, v6, 0x2

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    const/4 v14, 0x2

    aput v13, v11, v14

    .line 522
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const/4 v13, 0x3

    aput v10, v11, v13

    .line 523
    nop

    .line 524
    nop

    .line 525
    nop

    .line 526
    const-wide/16 v14, 0x0

    move v7, v0

    move v0, v4

    move v10, v0

    .line 527
    :goto_8
    if-ge v10, v5, :cond_b

    .line 528
    aget v16, v11, v10

    aget-wide v16, v2, v16

    add-double v14, v14, v16

    .line 529
    if-lez v10, :cond_a

    .line 530
    add-int/lit8 v16, v10, -0x1

    .line 531
    aget v17, v11, v10

    aget v18, v11, v16

    sub-int v5, v17, v18

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 532
    aget v5, v11, v10

    aget v16, v11, v16

    sub-int v5, v5, v16

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 534
    :cond_a
    add-int/lit8 v10, v10, 0x1

    .line 535
    const/4 v5, 0x4

    goto :goto_8

    .line 537
    :cond_b
    nop

    .line 538
    move-wide/from16 v16, v14

    int-to-double v13, v0

    .line 539
    const-wide v18, 0x404e07ae147ae148L    # 60.06

    cmpg-double v0, v13, v18

    if-gtz v0, :cond_11

    int-to-double v4, v7

    const-wide/high16 v18, 0x4000000000000000L    # 2.0

    mul-double v4, v4, v18

    cmpg-double v0, v13, v4

    if-gtz v0, :cond_11

    .line 540
    const-wide v13, 0x4042333333333333L    # 36.4

    if-lez v6, :cond_e

    .line 541
    add-int/lit8 v0, v6, -0x1

    .line 542
    const/4 v7, 0x0

    aget v10, v11, v7

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sub-int/2addr v10, v7

    int-to-double v4, v10

    cmpl-double v4, v4, v13

    if-gez v4, :cond_d

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-wide v4, v2, v0

    const/4 v7, 0x0

    aget v0, v11, v7

    aget-wide v20, v2, v0

    const-wide v18, 0x3fe70a3d70a3d70aL    # 0.72

    mul-double v20, v20, v18

    cmpg-double v0, v4, v20

    if-gtz v0, :cond_c

    goto :goto_9

    .line 545
    :cond_c
    const/4 v0, 0x1

    goto :goto_a

    .line 542
    :cond_d
    const/4 v7, 0x0

    .line 543
    :goto_9
    move v0, v7

    .line 547
    :goto_a
    goto :goto_b

    .line 548
    :cond_e
    const/4 v7, 0x0

    move v0, v7

    .line 550
    :goto_b
    add-int/lit8 v6, v6, 0x4

    .line 551
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v6, v4, :cond_f

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x3

    aget v10, v11, v5

    sub-int/2addr v4, v10

    move-wide/from16 v20, v8

    int-to-double v7, v4

    cmpg-double v4, v7, v13

    if-gez v4, :cond_10

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-wide v6, v2, v4

    aget v4, v11, v5

    aget-wide v4, v2, v4

    const-wide v8, 0x3fe70a3d70a3d70aL    # 0.72

    mul-double/2addr v4, v8

    cmpl-double v4, v6, v4

    if-lez v4, :cond_10

    .line 552
    const/4 v0, 0x1

    goto :goto_c

    .line 551
    :cond_f
    move-wide/from16 v20, v8

    .line 554
    :cond_10
    :goto_c
    if-nez v0, :cond_12

    cmpl-double v0, v16, v20

    if-lez v0, :cond_12

    .line 555
    nop

    .line 556
    move-object v1, v11

    move-wide/from16 v8, v16

    goto :goto_d

    .line 539
    :cond_11
    move-wide/from16 v20, v8

    .line 559
    :cond_12
    move-wide/from16 v8, v20

    :goto_d
    nop

    .line 560
    nop

    .line 561
    nop

    .line 562
    nop

    .line 563
    nop

    .line 564
    move v6, v12

    const/16 v0, 0x22f

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v7, 0x1

    goto/16 :goto_6

    .line 494
    :cond_13
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 495
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v7, 0x1

    .line 496
    :cond_14
    :goto_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    .line 497
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    int-to-double v5, v5

    const-wide v8, 0x4037347ae147ae15L    # 23.205000000000002

    cmpg-double v5, v5, v8

    if-gez v5, :cond_14

    .line 498
    const/4 v7, 0x0

    goto :goto_e

    .line 501
    :cond_15
    if-eqz v7, :cond_16

    .line 502
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 504
    :cond_16
    const/16 v0, 0x22f

    const/4 v4, 0x0

    const/4 v5, 0x4

    goto/16 :goto_5
.end method

.method private static quantile([IID)I
    .locals 6

    .line 614
    nop

    .line 615
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 616
    aget v2, p0, v0

    add-int/2addr v1, v2

    .line 617
    int-to-double v2, v1

    int-to-double v4, p1

    mul-double/2addr v4, p2

    cmpl-double v2, v2, v4

    if-ltz v2, :cond_0

    .line 618
    return v0

    .line 615
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 621
    :cond_1
    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method private static sameQuartet(Lkr/cq/common/quiz/Frame;[DLkr/cq/common/quiz/Frame;[D)Z
    .locals 13

    .line 210
    nop

    .line 211
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v1, v3, :cond_2

    .line 212
    aget-wide v3, p1, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    add-int/lit8 v3, v3, -0xc

    .line 213
    aget-wide v4, p3, v1

    aget-wide v6, p1, v1

    sub-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v10, v4

    .line 214
    if-nez v10, :cond_0

    add-int/lit8 v8, v3, 0x19

    const/16 v9, 0xb6

    const/16 v7, 0x8b

    move-object v4, p0

    move-object v5, p2

    move v6, v3

    invoke-static/range {v4 .. v9}, Lkr/cq/common/quiz/QuizVision;->sameRegion(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIII)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 215
    :cond_0
    const/4 v11, 0x0

    const/4 v12, 0x4

    const/16 v7, 0x8b

    const/16 v8, 0x19

    const/16 v9, 0x2b

    move-object v4, p0

    move-object v5, p2

    move v6, v3

    invoke-static/range {v4 .. v12}, Lkr/cq/common/quiz/QuizVision;->patchSimilarity(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIIIIII)D

    move-result-wide v3

    const-wide v5, 0x3fdccccccccccccdL    # 0.45

    cmpg-double v3, v3, v5

    if-gez v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 211
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 219
    :cond_2
    const/4 v1, 0x2

    if-ge v2, v1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static sameRegion(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIII)Z
    .locals 4

    .line 195
    nop

    :goto_0
    if-ge p3, p5, :cond_2

    move v0, p2

    :goto_1
    if-ge v0, p4, :cond_1

    .line 196
    iget-object v1, p0, Lkr/cq/common/quiz/Frame;->pixels:[I

    mul-int/lit16 v2, p3, 0x300

    add-int/2addr v2, v0

    aget v1, v1, v2

    iget-object v3, p1, Lkr/cq/common/quiz/Frame;->pixels:[I

    aget v2, v3, v2

    if-eq v1, v2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 195
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 197
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static sameTarget(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;[I[I)Z
    .locals 11

    .line 203
    const/16 v4, 0x15e

    const/16 v5, 0x159

    const/16 v2, 0x100

    const/16 v3, 0xfa

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lkr/cq/common/quiz/QuizVision;->sameRegion(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIII)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 204
    :cond_0
    const/4 v0, 0x0

    aget v4, p2, v0

    aget v5, p2, v1

    const/4 v2, 0x2

    aget v3, p2, v2

    aget v6, p2, v0

    sub-int/2addr v3, v6

    add-int/lit8 v6, v3, 0x1

    const/4 v3, 0x3

    aget v3, p2, v3

    aget v7, p2, v1

    sub-int/2addr v3, v7

    add-int/2addr v3, v1

    int-to-double v7, v3

    const-wide v9, 0x3fe28f5c28f5c28fL    # 0.58

    mul-double/2addr v7, v9

    double-to-int v7, v7

    aget v3, p3, v0

    aget v8, p3, v2

    add-int/2addr v3, v8

    aget v8, p2, v0

    aget v9, p2, v2

    add-int/2addr v8, v9

    sub-int/2addr v3, v8

    div-int/lit8 v8, v3, 0x2

    aget p3, p3, v1

    aget p2, p2, v1

    sub-int v9, p3, p2

    const/4 v10, 0x3

    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v2 .. v10}, Lkr/cq/common/quiz/QuizVision;->patchSimilarity(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIIIIII)D

    move-result-wide p0

    const-wide p2, 0x3fea8f5c28f5c28fL    # 0.83

    cmpl-double p0, p0, p2

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    return v1
.end method

.method private static targetBox([I)[I
    .locals 14

    .line 577
    const/16 v0, 0x300

    new-array v1, v0, [I

    .line 578
    const/16 v2, 0x1b0

    new-array v2, v2, [I

    .line 579
    nop

    .line 580
    const/4 v3, 0x0

    const/16 v4, 0xfe

    :goto_0
    const/16 v5, 0x155

    if-ge v4, v5, :cond_2

    .line 581
    const/16 v5, 0x104

    :goto_1
    const/16 v6, 0x159

    if-ge v5, v6, :cond_1

    .line 582
    mul-int/lit16 v6, v4, 0x300

    add-int/2addr v6, v5

    .line 583
    add-int/lit16 v7, v6, -0x300

    .line 584
    add-int/lit8 v8, v7, -0x1

    .line 585
    add-int/lit8 v9, v7, 0x1

    .line 586
    aget v10, p0, v8

    neg-int v10, v10

    aget v11, p0, v9

    add-int/2addr v10, v11

    add-int/lit8 v11, v6, -0x1

    aget v11, p0, v11

    mul-int/lit8 v11, v11, 0x2

    sub-int/2addr v10, v11

    add-int/lit8 v11, v6, 0x1

    aget v11, p0, v11

    mul-int/lit8 v11, v11, 0x2

    add-int/2addr v10, v11

    .line 587
    add-int/2addr v6, v0

    .line 588
    add-int/lit8 v11, v6, -0x1

    .line 589
    add-int/lit8 v12, v6, 0x1

    .line 590
    aget v13, p0, v11

    sub-int/2addr v10, v13

    aget v13, p0, v12

    add-int/2addr v10, v13

    .line 591
    aget v8, p0, v8

    neg-int v8, v8

    aget v7, p0, v7

    mul-int/lit8 v7, v7, 0x2

    sub-int/2addr v8, v7

    aget v7, p0, v9

    sub-int/2addr v8, v7

    aget v7, p0, v11

    add-int/2addr v8, v7

    aget v6, p0, v6

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v8, v6

    aget v6, p0, v12

    add-int/2addr v8, v6

    .line 592
    mul-int/2addr v10, v10

    mul-int/2addr v8, v8

    add-int/2addr v10, v8

    const/16 v6, 0x2710

    if-le v10, v6, :cond_0

    .line 593
    aget v6, v1, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v1, v5

    .line 594
    aget v6, v2, v4

    add-int/lit8 v6, v6, 0x1

    aput v6, v2, v4

    .line 595
    add-int/lit8 v3, v3, 0x1

    .line 581
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 580
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 599
    :cond_2
    const/16 p0, 0x2d

    const/4 v0, 0x0

    if-ge v3, p0, :cond_3

    .line 600
    return-object v0

    .line 602
    :cond_3
    const-wide v4, 0x3f947ae147ae147bL    # 0.02

    invoke-static {v1, v3, v4, v5}, Lkr/cq/common/quiz/QuizVision;->quantile([IID)I

    move-result p0

    add-int/lit8 p0, p0, -0x3

    .line 603
    const-wide v6, 0x3fef5c28f5c28f5cL    # 0.98

    invoke-static {v1, v3, v6, v7}, Lkr/cq/common/quiz/QuizVision;->quantile([IID)I

    move-result v1

    add-int/lit8 v1, v1, 0x3

    .line 604
    invoke-static {v2, v3, v4, v5}, Lkr/cq/common/quiz/QuizVision;->quantile([IID)I

    move-result v4

    add-int/lit8 v4, v4, -0x3

    .line 605
    invoke-static {v2, v3, v6, v7}, Lkr/cq/common/quiz/QuizVision;->quantile([IID)I

    move-result v2

    add-int/lit8 v2, v2, 0x3

    .line 606
    sub-int v3, v1, p0

    .line 607
    const/16 v5, 0xe

    if-lt v3, v5, :cond_5

    sub-int v5, v2, v4

    const/16 v6, 0x19

    if-lt v5, v6, :cond_5

    const/16 v6, 0x53

    if-gt v3, v6, :cond_5

    const/16 v3, 0x56

    if-le v5, v3, :cond_4

    goto :goto_2

    .line 610
    :cond_4
    filled-new-array {p0, v4, v1, v2}, [I

    move-result-object p0

    return-object p0

    .line 608
    :cond_5
    :goto_2
    return-object v0
.end method


# virtual methods
.method public containsQuiz(Lkr/cq/common/quiz/Frame;)Z
    .locals 4

    .line 82
    if-eqz p1, :cond_1

    iget-boolean v0, p1, Lkr/cq/common/quiz/Frame;->landscape:Z

    if-eqz v0, :cond_1

    iget-object v0, p1, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v1, Lkr/cq/common/quiz/QuizTemplates;->TITLE:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {v0, v1}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v0

    const-wide v2, 0x3fe70a3d70a3d70aL    # 0.72

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_1

    iget-object v0, p1, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v1, Lkr/cq/common/quiz/QuizTemplates;->SUCCESS:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {v0, v1}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v0

    const-wide v2, 0x3fe8f5c28f5c28f6L    # 0.78

    cmpl-double v0, v0, v2

    if-gez v0, :cond_0

    iget-object p1, p1, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v0, Lkr/cq/common/quiz/QuizTemplates;->QUESTION:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {p1, v0}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v0

    const-wide v2, 0x3fe3d70a3d70a3d7L    # 0.62

    cmpl-double p1, v0, v2

    if-ltz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public inspect(Lkr/cq/common/quiz/Frame;)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 2

    .line 86
    const-wide/32 v0, 0xee6b280

    invoke-virtual {p0, p1, v0, v1}, Lkr/cq/common/quiz/QuizVision;->inspect(Lkr/cq/common/quiz/Frame;J)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object p1

    return-object p1
.end method

.method public inspect(Lkr/cq/common/quiz/Frame;J)Lkr/cq/common/quiz/QuizVision$Observation;
    .locals 25

    .line 91
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->resetGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    .line 92
    iget-wide v3, v0, Lkr/cq/common/quiz/QuizVision;->appliedReset:J

    cmp-long v3, v3, v1

    if-eqz v3, :cond_0

    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    iput-wide v1, v0, Lkr/cq/common/quiz/QuizVision;->appliedReset:J

    .line 93
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    .line 94
    const-wide/32 v1, 0xee6b280

    move-wide/from16 v3, p2

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .line 95
    if-eqz v7, :cond_1e

    iget-boolean v1, v7, Lkr/cq/common/quiz/Frame;->landscape:Z

    if-eqz v1, :cond_1e

    iget-object v1, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v2, Lkr/cq/common/quiz/QuizTemplates;->TITLE:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {v1, v2}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v1

    const-wide v5, 0x3fe70a3d70a3d70aL    # 0.72

    cmpg-double v1, v1, v5

    if-gez v1, :cond_1

    goto/16 :goto_c

    .line 98
    :cond_1
    nop

    .line 99
    iget-object v1, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v2, Lkr/cq/common/quiz/QuizTemplates;->SUCCESS:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {v1, v2}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v1

    const-wide v5, 0x3fe8f5c28f5c28f6L    # 0.78

    cmpl-double v1, v1, v5

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ltz v1, :cond_3

    .line 100
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    iget-object v0, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v1, Lkr/cq/common/quiz/QuizTemplates;->RESULT_CONFIRM:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {v0, v1}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v0

    const-wide v2, 0x3fe999999999999aL    # 0.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_2

    iget-object v0, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    invoke-static {v0}, Lkr/cq/common/quiz/QuizVision;->cyanConfirm([I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v12, v13

    :goto_0
    invoke-static {v12}, Lkr/cq/common/quiz/QuizVision$Observation;->result(Z)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v0

    return-object v0

    .line 102
    :cond_3
    iget-object v1, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    sget-object v2, Lkr/cq/common/quiz/QuizTemplates;->QUESTION:Lkr/cq/common/quiz/QuizTemplates$Anchor;

    invoke-static {v1, v2}, Lkr/cq/common/quiz/QuizVision;->anchor([ILkr/cq/common/quiz/QuizTemplates$Anchor;)D

    move-result-wide v1

    const-wide v5, 0x3fe3d70a3d70a3d7L    # 0.62

    cmpg-double v1, v1, v5

    if-gez v1, :cond_4

    .line 103
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    invoke-static {}, Lkr/cq/common/quiz/QuizVision;->none()Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v0

    return-object v0

    .line 105
    :cond_4
    cmp-long v1, v10, v3

    if-nez v1, :cond_5

    iget-object v2, v0, Lkr/cq/common/quiz/QuizVision;->completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v2, v7, v3, v4}, Lkr/cq/common/quiz/QuizFrameCache;->get(Lkr/cq/common/quiz/Frame;J)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v2

    goto :goto_1

    :cond_5
    const/4 v2, 0x0

    .line 106
    :goto_1
    if-eqz v2, :cond_6

    iget v3, v2, Lkr/cq/common/quiz/QuizVision$Observation;->rank:I

    if-nez v3, :cond_6

    if-nez v1, :cond_6

    return-object v2

    .line 107
    :cond_6
    if-nez v1, :cond_7

    .line 108
    new-instance v1, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v2, v13, [D

    new-array v3, v13, [D

    const-string v21, "\ucd5c\uc2e0 \ud654\uba74 \u00b7 \uc6a9\uc0ac \uc7ac\ud655\uc778 \uc911"

    const/16 v22, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x0

    const-wide/16 v19, 0x0

    move-object v14, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-direct/range {v14 .. v22}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;Z)V

    .line 110
    iget-object v0, v0, Lkr/cq/common/quiz/QuizVision;->completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-virtual {v0, v7, v1, v2, v3}, Lkr/cq/common/quiz/QuizFrameCache;->put(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/QuizVision$Observation;J)V

    .line 111
    return-object v1

    .line 113
    :cond_7
    iget-object v1, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    array-length v1, v1

    .line 114
    new-array v14, v1, [I

    .line 115
    new-array v15, v1, [I

    .line 118
    const/16 v1, 0xf9

    :goto_2
    const/16 v2, 0x15a

    if-ge v1, v2, :cond_9

    const/16 v2, 0xff

    move v3, v2

    :goto_3
    const/16 v4, 0x15f

    if-ge v3, v4, :cond_8

    .line 119
    mul-int/lit16 v4, v1, 0x300

    add-int/2addr v4, v3

    .line 120
    iget-object v5, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    aget v5, v5, v4

    invoke-static {v5}, Lkr/cq/common/quiz/Frame;->gray(I)I

    move-result v5

    aput v5, v14, v4

    iget-object v5, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    aget v5, v5, v4

    ushr-int/lit8 v5, v5, 0x10

    and-int/2addr v5, v2

    aput v5, v15, v4

    .line 118
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 122
    :cond_9
    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    if-eqz v1, :cond_a

    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    const/16 v5, 0x294

    const/16 v6, 0xcc

    const/16 v3, 0x65

    const/16 v4, 0x71

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Lkr/cq/common/quiz/QuizVision;->sameRegion(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;IIII)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 123
    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    goto :goto_4

    :cond_a
    invoke-static/range {p1 .. p1}, Lkr/cq/common/quiz/QuizVision;->centers(Lkr/cq/common/quiz/Frame;)[D

    move-result-object v1

    .line 124
    :goto_4
    invoke-static {v14}, Lkr/cq/common/quiz/QuizVision;->targetBox([I)[I

    move-result-object v2

    .line 125
    if-nez v2, :cond_b

    .line 126
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    new-instance v0, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v2, v13, [D

    const-string v23, "\uc544\ub798 \uc6a9\uc0ac \ud655\uc778 \uc911"

    const/16 v24, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    move-object/from16 v16, v0

    move-object/from16 v19, v2

    move-object/from16 v20, v1

    invoke-direct/range {v16 .. v24}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;Z)V

    return-object v0

    .line 128
    :cond_b
    invoke-static {v15, v2}, Lkr/cq/common/quiz/QuizVision;->hash([I[I)J

    move-result-wide v14

    .line 129
    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    if-eqz v3, :cond_d

    .line 130
    iget-wide v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceHash:J

    xor-long/2addr v3, v14

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    const/16 v4, 0xa

    if-le v3, v4, :cond_c

    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    goto :goto_5

    .line 131
    :cond_c
    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    iget-object v4, v0, Lkr/cq/common/quiz/QuizVision;->referenceBox:[I

    invoke-static {v3, v7, v4, v2}, Lkr/cq/common/quiz/QuizVision;->sameTarget(Lkr/cq/common/quiz/Frame;Lkr/cq/common/quiz/Frame;[I[I)Z

    move-result v3

    if-nez v3, :cond_d

    .line 132
    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

    invoke-virtual {v1}, Lkr/cq/common/quiz/QuizFrameCache;->clear()V

    .line 133
    new-instance v1, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v6, v13, [D

    iget-object v7, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    const-string v10, "\uc544\ub798 \uc6a9\uc0ac \uc6c0\uc9c1\uc784 \uc7ac\ud655\uc778 \uc911"

    const/4 v11, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v3, v1

    move-wide v8, v14

    invoke-direct/range {v3 .. v11}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;Z)V

    return-object v1

    .line 138
    :cond_d
    :goto_5
    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

    if-eqz v3, :cond_e

    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    if-ne v1, v3, :cond_e

    iput-boolean v13, v0, Lkr/cq/common/quiz/QuizVision;->referenceConflict:Z

    goto :goto_6

    .line 139
    :cond_e
    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

    if-eqz v3, :cond_f

    invoke-static {v1}, Lkr/cq/common/quiz/QuizVision;->fullQuartet([D)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 140
    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    iget-object v4, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    invoke-static {v3, v4, v7, v1}, Lkr/cq/common/quiz/QuizVision;->sameQuartet(Lkr/cq/common/quiz/Frame;[DLkr/cq/common/quiz/Frame;[D)Z

    move-result v3

    xor-int/2addr v3, v12

    iput-boolean v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceConflict:Z

    .line 141
    iget-boolean v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceConflict:Z

    if-eqz v3, :cond_f

    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->completedAnswers:Lkr/cq/common/quiz/QuizFrameCache;

    invoke-virtual {v3}, Lkr/cq/common/quiz/QuizFrameCache;->clear()V

    .line 143
    :cond_f
    :goto_6
    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

    if-nez v3, :cond_11

    .line 144
    invoke-static {v1}, Lkr/cq/common/quiz/QuizVision;->fullQuartet([D)Z

    move-result v3

    if-nez v3, :cond_10

    .line 145
    new-instance v0, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v2, v13, [D

    const-string v23, "\uc704 \uc6a9\uc0ac 4\uba85 \ubd84\ub9ac \uc911"

    const/16 v17, 0x1

    const/16 v18, 0x0

    move-object/from16 v16, v0

    move-object/from16 v19, v2

    move-object/from16 v20, v1

    move-wide/from16 v21, v14

    invoke-direct/range {v16 .. v23}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;)V

    return-object v0

    .line 146
    :cond_10
    invoke-virtual/range {p1 .. p1}, Lkr/cq/common/quiz/Frame;->copy()Lkr/cq/common/quiz/Frame;

    move-result-object v3

    iput-object v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceFrame:Lkr/cq/common/quiz/Frame;

    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    iput-object v2, v0, Lkr/cq/common/quiz/QuizVision;->referenceBox:[I

    .line 147
    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    iput-wide v14, v0, Lkr/cq/common/quiz/QuizVision;->referenceHash:J

    .line 150
    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->referenceBox:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    aget v2, v1, v13

    const/4 v3, 0x2

    add-int/2addr v2, v3

    aput v2, v1, v13

    aget v2, v1, v3

    sub-int/2addr v2, v3

    aput v2, v1, v3

    .line 151
    iget-object v2, v7, Lkr/cq/common/quiz/Frame;->pixels:[I

    iget-object v3, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    invoke-static {v2, v1, v3}, Lkr/cq/common/quiz/PortraitMatcher;->start([I[I[D)Lkr/cq/common/quiz/PortraitMatcher$Search;

    move-result-object v1

    iput-object v1, v0, Lkr/cq/common/quiz/QuizVision;->pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

    .line 153
    :cond_11
    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->pendingSearch:Lkr/cq/common/quiz/PortraitMatcher$Search;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v8

    sub-long/2addr v10, v2

    invoke-virtual {v1, v10, v11}, Lkr/cq/common/quiz/PortraitMatcher$Search;->advance(J)Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object v1

    .line 154
    iget-object v10, v0, Lkr/cq/common/quiz/QuizVision;->referenceCenters:[D

    iget-wide v14, v0, Lkr/cq/common/quiz/QuizVision;->referenceHash:J

    .line 155
    if-nez v1, :cond_12

    new-instance v0, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v5, v13, [D

    const-string v9, "\uc6a9\uc0ac \ube44\uad50 \uacc4\uc18d \uc911"

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v2, v0

    move-object v6, v10

    move-wide v7, v14

    invoke-direct/range {v2 .. v9}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;)V

    return-object v0

    .line 156
    :cond_12
    new-instance v2, Lkr/cq/common/quiz/QuizVision$Match;

    iget-object v3, v1, Lkr/cq/common/quiz/PortraitMatcher$Result;->scores:[D

    iget-boolean v1, v1, Lkr/cq/common/quiz/PortraitMatcher$Result;->colorConsistent:Z

    invoke-direct {v2, v3, v1}, Lkr/cq/common/quiz/QuizVision$Match;-><init>([DZ)V

    .line 157
    iget-object v1, v0, Lkr/cq/common/quiz/QuizVision;->resetGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    iget-wide v5, v0, Lkr/cq/common/quiz/QuizVision;->appliedReset:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_13

    .line 158
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    new-instance v0, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v1, v13, [D

    new-array v2, v13, [D

    const-string v23, "\ucd5c\uc2e0 \ud034\uc988 \uc138\uc158 \ud655\uc778 \uc911"

    const/16 v24, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    move-object/from16 v16, v0

    move-object/from16 v19, v1

    move-object/from16 v20, v2

    invoke-direct/range {v16 .. v24}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;Z)V

    return-object v0

    .line 160
    :cond_13
    iget-object v1, v2, Lkr/cq/common/quiz/QuizVision$Match;->scores:[D

    .line 161
    nop

    .line 162
    move v11, v13

    :goto_7
    const/4 v3, 0x4

    if-ge v12, v3, :cond_15

    .line 163
    aget-wide v3, v1, v12

    aget-wide v5, v1, v11

    cmpl-double v3, v3, v5

    if-lez v3, :cond_14

    .line 164
    move v11, v12

    .line 162
    :cond_14
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    .line 167
    :cond_15
    nop

    .line 168
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    move-wide v7, v4

    move v4, v13

    :goto_8
    if-ge v4, v3, :cond_17

    .line 169
    if-eq v4, v11, :cond_16

    .line 170
    aget-wide v5, v1, v4

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    move-wide v7, v5

    .line 168
    :cond_16
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 173
    :cond_17
    aget-wide v3, v1, v11

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    cmpl-double v3, v3, v5

    if-ltz v3, :cond_18

    aget-wide v3, v1, v11

    sub-double/2addr v3, v7

    const-wide v5, 0x3fb70a3d70a3d70aL    # 0.09

    cmpl-double v3, v3, v5

    if-ltz v3, :cond_18

    .line 174
    rsub-int/lit8 v3, v11, 0x4

    move v12, v3

    goto :goto_9

    .line 176
    :cond_18
    move v12, v13

    :goto_9
    nop

    .line 177
    if-lez v12, :cond_19

    iget-boolean v2, v2, Lkr/cq/common/quiz/QuizVision$Match;->colorConsistent:Z

    if-nez v2, :cond_19

    .line 178
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    new-instance v0, Lkr/cq/common/quiz/QuizVision$Observation;

    const/4 v4, 0x0

    const-string v9, "\uc6a9\uc0ac \uc0c9\uc0c1 \uc7ac\ud655\uc778 \uc911"

    const/4 v3, 0x1

    move-object v2, v0

    move-object v5, v1

    move-object v6, v10

    move-wide v7, v14

    invoke-direct/range {v2 .. v9}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;)V

    return-object v0

    .line 180
    :cond_19
    new-instance v16, Lkr/cq/common/quiz/QuizVision$Observation;

    if-nez v12, :cond_1a

    const-string v2, "\uc6a9\uc0ac \ube44\uad50 \uc911"

    goto :goto_a

    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud6c4\ubcf4 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\ub4f1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_a
    move-object v9, v2

    const/4 v3, 0x1

    move-object/from16 v2, v16

    move v4, v12

    move-object v5, v1

    move-object v6, v10

    move-wide/from16 v17, v7

    move-wide v7, v14

    invoke-direct/range {v2 .. v9}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;)V

    .line 183
    if-eqz v12, :cond_1c

    aget-wide v2, v1, v11

    const-wide v4, 0x3fe28f5c28f5c28fL    # 0.58

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_1c

    aget-wide v1, v1, v11

    sub-double v1, v1, v17

    const-wide v3, 0x3fb999999999999aL    # 0.1

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1b

    goto :goto_b

    .line 184
    :cond_1b
    iget-boolean v0, v0, Lkr/cq/common/quiz/QuizVision;->referenceConflict:Z

    if-eqz v0, :cond_1d

    new-instance v0, Lkr/cq/common/quiz/QuizVision$Observation;

    new-array v5, v13, [D

    const-string v9, "\uc704 \uc6a9\uc0ac \uc21c\uc11c \uc7ac\ud655\uc778 \uc911"

    const/4 v1, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v2, v0

    move-object v6, v10

    move-wide v7, v14

    move v10, v1

    invoke-direct/range {v2 .. v10}, Lkr/cq/common/quiz/QuizVision$Observation;-><init>(ZI[D[DJLjava/lang/String;Z)V

    return-object v0

    .line 183
    :cond_1c
    :goto_b
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    .line 185
    :cond_1d
    return-object v16

    .line 96
    :cond_1e
    :goto_c
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/QuizVision;->clearComparison()V

    invoke-static {}, Lkr/cq/common/quiz/QuizVision;->none()Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 1

    .line 21
    iget-object v0, p0, Lkr/cq/common/quiz/QuizVision;->resetGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void
.end method
