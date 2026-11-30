.class public final Lcom/cq/popo/MultiGestureBroker;
.super Ljava/lang/Object;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/MultiGestureBroker$Flight;,
        Lcom/cq/popo/MultiGestureBroker$Batch;,
        Lcom/cq/popo/MultiGestureBroker$Request;,
        Lcom/cq/popo/MultiGestureBroker$Track;,
        Lcom/cq/popo/MultiGestureBroker$Update;
    }
.end annotation


# static fields
.field private static final BATCH_IDS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final CHUNK_MS:J = 0x168L

.field private static final COALESCE_MS:J = 0x8L

.field private static final MAX_PENDING:I = 0x20

.field private static final MAX_SOURCE_MS:J = 0x5dcL

.field private static final PAIR_MS:J = 0x78L

.field private static final SHORT_CHUNK_MS:J = 0x3cL

.field private static final SOURCE_IDS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final WATCHDOG_MS:J = 0x3e8L


# instance fields
.field private flight:Lcom/cq/popo/MultiGestureBroker$Flight;

.field private final lanes:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/cq/popo/PopoService;",
            "Ljava/util/ArrayDeque<",
            "Lcom/cq/popo/MultiGestureBroker$Request;",
            ">;>;"
        }
    .end annotation
.end field

.field private lastPane:Lcom/cq/popo/PopoService;

.field private final lock:Ljava/lang/Object;

.field private final main:Landroid/os/Handler;

.field private final preparing:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Request;",
            ">;"
        }
    .end annotation
.end field

.field private final pumpTask:Ljava/lang/Runnable;

.field private scheduled:Z

.field private final service:Lcom/cq/popo/MultiService;

.field private suspended:Z

.field private final transport:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/cq/popo/MultiGestureBroker;->SOURCE_IDS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/cq/popo/MultiGestureBroker;->BATCH_IDS:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>(Lcom/cq/popo/MultiService;Landroid/os/Handler;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->transport:Ljava/lang/Object;

    .line 25
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    .line 30
    new-instance v0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda3;-><init>(Lcom/cq/popo/MultiGestureBroker;)V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->pumpTask:Ljava/lang/Runnable;

    .line 33
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 34
    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker;->service:Lcom/cq/popo/MultiService;

    iput-object p2, p0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    .line 35
    return-void

    .line 33
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "broker owner and handler required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/cq/popo/MultiGestureBroker;)Landroid/os/Handler;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2, p3}, Lcom/cq/popo/MultiGestureBroker;->physicalBatchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V

    return-void
.end method

.method static synthetic access$200()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 18
    sget-object v0, Lcom/cq/popo/MultiGestureBroker;->BATCH_IDS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$300()I
    .locals 1

    .line 18
    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->limit()I

    move-result v0

    return v0
.end method

.method private addRelease(Lcom/cq/popo/MultiGestureBroker$Batch;Lcom/cq/popo/MultiGestureBroker$Request;Lcom/cq/popo/MultiGestureBroker$Track;)V
    .locals 9

    .line 242
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Batch;->releases:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Batch;->releases:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    :cond_0
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iget p2, p3, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    iget v0, p3, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    invoke-virtual {v2, p2, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 244
    iget-object v1, p3, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v5, 0x1

    const/4 v7, 0x0

    const-wide/16 v3, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;->continueStroke(Landroid/graphics/Path;JJZ)Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/cq/popo/MultiGestureBroker$Batch;->add(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)V

    .line 245
    iget-object p1, p1, Lcom/cq/popo/MultiGestureBroker$Batch;->updates:Ljava/util/List;

    new-instance p2, Lcom/cq/popo/MultiGestureBroker$Update;

    iget-wide v2, p3, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    iget-wide v4, p3, Lcom/cq/popo/MultiGestureBroker$Track;->delay:J

    iget v7, p3, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    iget v8, p3, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    const/4 v6, 0x0

    move-object v0, p2

    move-object v1, p3

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/MultiGestureBroker$Update;-><init>(Lcom/cq/popo/MultiGestureBroker$Track;JJLandroid/accessibilityservice/GestureDescription$StrokeDescription;FF)V

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    return-void
.end method

.method private addSegment(Lcom/cq/popo/MultiGestureBroker$Batch;Lcom/cq/popo/MultiGestureBroker$Request;Lcom/cq/popo/MultiGestureBroker$Track;Z)V
    .locals 22

    .line 221
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    iget-wide v2, v1, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    iget-wide v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    return-void

    .line 222
    :cond_0
    iget-wide v2, v1, Lcom/cq/popo/MultiGestureBroker$Track;->delay:J

    .line 223
    iget-object v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-nez v4, :cond_1

    if-eqz p4, :cond_1

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    move-wide v6, v2

    goto :goto_0

    .line 224
    :cond_1
    move-wide v6, v2

    :goto_0
    iget-wide v2, v0, Lcom/cq/popo/MultiGestureBroker$Batch;->duration:J

    sub-long v2, v6, v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .line 225
    iget-wide v2, v0, Lcom/cq/popo/MultiGestureBroker$Batch;->duration:J

    sub-long/2addr v2, v6

    .line 226
    cmp-long v4, v2, v4

    if-gtz v4, :cond_2

    iget-object v9, v0, Lcom/cq/popo/MultiGestureBroker$Batch;->updates:Ljava/util/List;

    new-instance v10, Lcom/cq/popo/MultiGestureBroker$Update;

    iget-wide v2, v1, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    iget-object v6, v1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iget v7, v1, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    iget v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    move-object v0, v10

    move-object/from16 v1, p3

    move-wide v4, v11

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/MultiGestureBroker$Update;-><init>(Lcom/cq/popo/MultiGestureBroker$Track;JJLandroid/accessibilityservice/GestureDescription$StrokeDescription;FF)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 227
    :cond_2
    iget-wide v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    iget-wide v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    sub-long/2addr v4, v8

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v17

    iget-wide v2, v1, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    add-long v2, v2, v17

    .line 228
    iget v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->pathLength:F

    iget-wide v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    long-to-float v5, v8

    mul-float/2addr v4, v5

    iget-wide v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    long-to-float v5, v8

    div-float/2addr v4, v5

    iget v5, v1, Lcom/cq/popo/MultiGestureBroker$Track;->pathLength:F

    long-to-float v8, v2

    mul-float/2addr v5, v8

    iget-wide v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    long-to-float v8, v8

    div-float/2addr v5, v8

    .line 229
    new-instance v14, Landroid/graphics/Path;

    invoke-direct {v14}, Landroid/graphics/Path;-><init>()V

    .line 230
    iget-object v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->measure:Landroid/graphics/PathMeasure;

    const/4 v15, 0x1

    invoke-virtual {v8, v4, v5, v14, v15}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    move-result v4

    if-nez v4, :cond_3

    iget v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    iget v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    invoke-virtual {v14, v4, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 231
    :cond_3
    iget v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    iget v8, v1, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    const/4 v9, 0x2

    new-array v13, v9, [F

    const/4 v10, 0x0

    aput v4, v13, v10

    aput v8, v13, v15

    iget-object v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->measure:Landroid/graphics/PathMeasure;

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v13, v8}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    .line 232
    iget-wide v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    cmp-long v4, v2, v4

    if-gez v4, :cond_4

    move/from16 v20, v15

    goto :goto_1

    :cond_4
    move/from16 v20, v10

    .line 233
    :goto_1
    iget-object v4, v1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-nez v4, :cond_5

    .line 234
    new-instance v16, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    move-object/from16 v4, v16

    move-object v5, v14

    move-object/from16 v21, v8

    move-wide/from16 v8, v17

    move v14, v10

    move/from16 v10, v20

    invoke-direct/range {v4 .. v10}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJZ)V

    move-object v8, v13

    move v4, v14

    move v5, v15

    goto :goto_2

    :cond_5
    move-object/from16 v21, v8

    move v4, v10

    iget-object v5, v1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v6, 0x0

    move-object v8, v13

    move-object v13, v5

    move v5, v15

    move-wide v15, v6

    move/from16 v19, v20

    invoke-virtual/range {v13 .. v19}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;->continueStroke(Landroid/graphics/Path;JJZ)Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    move-result-object v16

    :goto_2
    move-object/from16 v6, v16

    .line 238
    iget-object v7, v1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-eqz v7, :cond_7

    if-eqz v20, :cond_7

    iget v7, v1, Lcom/cq/popo/MultiGestureBroker$Track;->pathLength:F

    const/4 v9, 0x0

    cmpl-float v7, v7, v9

    if-lez v7, :cond_6

    goto :goto_3

    :cond_6
    move v15, v4

    goto :goto_4

    :cond_7
    :goto_3
    move v15, v5

    :goto_4
    invoke-virtual {v0, v6, v15}, Lcom/cq/popo/MultiGestureBroker$Batch;->add(Landroid/accessibilityservice/GestureDescription$StrokeDescription;Z)V

    iput-boolean v4, v0, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    invoke-virtual/range {p1 .. p2}, Lcom/cq/popo/MultiGestureBroker$Batch;->source(Lcom/cq/popo/MultiGestureBroker$Request;)V

    .line 239
    iget-object v9, v0, Lcom/cq/popo/MultiGestureBroker$Batch;->updates:Ljava/util/List;

    new-instance v10, Lcom/cq/popo/MultiGestureBroker$Update;

    if-eqz v20, :cond_8

    goto :goto_5

    :cond_8
    move-object/from16 v6, v21

    :goto_5
    aget v7, v8, v4

    aget v8, v8, v5

    move-object v0, v10

    move-object/from16 v1, p3

    move-wide v4, v11

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/MultiGestureBroker$Update;-><init>(Lcom/cq/popo/MultiGestureBroker$Track;JJLandroid/accessibilityservice/GestureDescription$StrokeDescription;FF)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    return-void
.end method

.method private advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V
    .locals 27

    .line 116
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v3, v1, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-object v0, v1, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-ne v0, v2, :cond_32

    iget-object v0, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    if-eqz v0, :cond_0

    goto/16 :goto_1a

    :cond_0
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    iget-object v3, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v5, v3, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v5, :cond_1

    invoke-direct {v1, v3}, Lcom/cq/popo/MultiGestureBroker;->valid(Lcom/cq/popo/MultiGestureBroker$Request;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-direct {v1, v3, v4}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    goto :goto_0

    .line 118
    :cond_2
    invoke-static/range {p1 .. p1}, Lcom/cq/popo/MultiGestureBroker;->hasNonRepeatPending(Lcom/cq/popo/MultiGestureBroker$Flight;)Z

    move-result v0

    .line 119
    iget-boolean v3, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->aborted:Z

    const/4 v5, 0x1

    if-nez v3, :cond_5

    if-nez v0, :cond_3

    invoke-static/range {p1 .. p1}, Lcom/cq/popo/MultiGestureBroker;->hasParticipatedRepeat(Lcom/cq/popo/MultiGestureBroker$Flight;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 120
    :cond_3
    invoke-direct/range {p0 .. p1}, Lcom/cq/popo/MultiGestureBroker;->joinOtherPane(Lcom/cq/popo/MultiGestureBroker$Flight;)Lcom/cq/popo/MultiGestureBroker$Request;

    move-result-object v0

    .line 121
    if-eqz v0, :cond_4

    iget-boolean v0, v0, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-eqz v0, :cond_4

    invoke-static/range {p1 .. p1}, Lcom/cq/popo/MultiGestureBroker;->hasParticipatedRepeat(Lcom/cq/popo/MultiGestureBroker$Flight;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v5

    goto :goto_1

    :cond_4
    move v0, v4

    goto :goto_1

    .line 123
    :cond_5
    move v0, v4

    :goto_1
    invoke-static/range {p1 .. p1}, Lcom/cq/popo/MultiGestureBroker;->hasNonRepeatPending(Lcom/cq/popo/MultiGestureBroker$Flight;)Z

    move-result v3

    .line 124
    if-nez v3, :cond_7

    if-nez v0, :cond_7

    .line 125
    iget-object v6, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_6
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v8, v7, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v8, :cond_6

    iget-boolean v8, v7, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-eqz v8, :cond_6

    iget-boolean v8, v7, Lcom/cq/popo/MultiGestureBroker$Request;->participated:Z

    if-eqz v8, :cond_6

    invoke-direct {v1, v7, v5}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    goto :goto_2

    .line 127
    :cond_7
    nop

    .line 128
    iget-object v6, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide/16 v7, 0x0

    move v11, v4

    move-wide v9, v7

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v13, v12, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v13, :cond_c

    .line 129
    iget-boolean v13, v12, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-eqz v13, :cond_a

    iget-boolean v11, v12, Lcom/cq/popo/MultiGestureBroker$Request;->participated:Z

    if-eqz v11, :cond_8

    if-nez v3, :cond_8

    if-eqz v0, :cond_9

    :cond_8
    iget-wide v11, v12, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    :cond_9
    move v11, v5

    move-object/from16 v16, v6

    goto :goto_5

    .line 130
    :cond_a
    iget-object v12, v12, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cq/popo/MultiGestureBroker$Track;

    iget-wide v14, v13, Lcom/cq/popo/MultiGestureBroker$Track;->delay:J

    move-object/from16 v16, v6

    iget-wide v5, v13, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    add-long/2addr v14, v5

    iget-wide v5, v13, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    sub-long/2addr v14, v5

    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    move-object/from16 v6, v16

    const/4 v5, 0x1

    goto :goto_4

    :cond_b
    move-object/from16 v16, v6

    goto :goto_5

    .line 128
    :cond_c
    move-object/from16 v16, v6

    :goto_5
    move-object/from16 v6, v16

    const/4 v5, 0x1

    goto :goto_3

    .line 135
    :cond_d
    const-wide/16 v5, 0x78

    if-eqz v0, :cond_e

    invoke-static {v9, v10, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 136
    :cond_e
    invoke-static/range {p1 .. p1}, Lcom/cq/popo/MultiGestureBroker;->hasHeld(Lcom/cq/popo/MultiGestureBroker$Flight;)Z

    move-result v0

    .line 137
    cmp-long v3, v9, v7

    if-nez v3, :cond_f

    if-nez v0, :cond_f

    invoke-direct/range {p0 .. p1}, Lcom/cq/popo/MultiGestureBroker;->finishFlight(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    return-void

    .line 142
    :cond_f
    if-nez v3, :cond_10

    const-wide/16 v9, 0x1

    goto :goto_7

    :cond_10
    if-eqz v11, :cond_11

    const-wide/16 v11, 0x168

    goto :goto_6

    :cond_11
    const-wide/16 v11, 0x3c

    :goto_6
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    .line 143
    :goto_7
    new-instance v3, Lcom/cq/popo/MultiGestureBroker$Batch;

    invoke-direct {v3, v9, v10}, Lcom/cq/popo/MultiGestureBroker$Batch;-><init>(J)V

    .line 146
    :try_start_1
    iget-object v11, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_12
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_15

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v13, v12, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_12

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cq/popo/MultiGestureBroker$Track;

    .line 147
    iget-boolean v15, v12, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-eqz v15, :cond_13

    iget-object v15, v14, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-eqz v15, :cond_14

    invoke-direct {v1, v3, v12, v14}, Lcom/cq/popo/MultiGestureBroker;->addRelease(Lcom/cq/popo/MultiGestureBroker$Batch;Lcom/cq/popo/MultiGestureBroker$Request;Lcom/cq/popo/MultiGestureBroker$Track;)V

    goto :goto_9

    .line 148
    :cond_13
    iget-boolean v15, v12, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-nez v15, :cond_14

    invoke-direct {v1, v3, v12, v14, v0}, Lcom/cq/popo/MultiGestureBroker;->addSegment(Lcom/cq/popo/MultiGestureBroker$Batch;Lcom/cq/popo/MultiGestureBroker$Request;Lcom/cq/popo/MultiGestureBroker$Track;Z)V

    .line 149
    :cond_14
    :goto_9
    goto :goto_8

    .line 150
    :cond_15
    iget-object v11, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v13, v12, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v13, :cond_1c

    iget-boolean v13, v12, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-eqz v13, :cond_1c

    .line 151
    iget-wide v13, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->elapsed:J

    iget-wide v7, v12, Lcom/cq/popo/MultiGestureBroker$Request;->joinedAt:J

    sub-long/2addr v13, v7

    rem-long/2addr v13, v5

    sub-long v7, v5, v13

    rem-long/2addr v7, v5

    .line 152
    nop

    :goto_b
    iget-wide v13, v12, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    add-long/2addr v13, v7

    cmp-long v13, v13, v9

    if-gtz v13, :cond_1b

    .line 153
    if-eqz v0, :cond_16

    const-wide/16 v13, 0x0

    cmp-long v15, v7, v13

    if-nez v15, :cond_17

    const/4 v15, 0x1

    goto :goto_c

    :cond_16
    const-wide/16 v13, 0x0

    :cond_17
    move v15, v4

    :goto_c
    int-to-long v13, v15

    add-long/2addr v13, v7

    .line 154
    iget-wide v4, v12, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    add-long/2addr v4, v13

    cmp-long v4, v4, v9

    if-gtz v4, :cond_1a

    iget v4, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->count:I

    iget-object v5, v12, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v4, v5

    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->limit()I

    move-result v5

    if-le v4, v5, :cond_18

    move/from16 v24, v0

    move-wide/from16 v25, v9

    const-wide/16 v4, 0x78

    goto :goto_e

    .line 155
    :cond_18
    iget-object v4, v12, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiGestureBroker$Track;

    new-instance v6, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    new-instance v15, Landroid/graphics/Path;

    move/from16 v24, v0

    iget-object v0, v5, Lcom/cq/popo/MultiGestureBroker$Track;->screen:Landroid/graphics/Path;

    invoke-direct {v15, v0}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    move-wide/from16 v25, v9

    iget-wide v9, v5, Lcom/cq/popo/MultiGestureBroker$Track;->start:J

    add-long v19, v13, v9

    iget-wide v9, v5, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    move-object/from16 v17, v6

    move-object/from16 v18, v15

    move-wide/from16 v21, v9

    invoke-direct/range {v17 .. v22}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v3, v6}, Lcom/cq/popo/MultiGestureBroker$Batch;->add(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)V

    move/from16 v0, v24

    move-wide/from16 v9, v25

    goto :goto_d

    .line 156
    :cond_19
    move/from16 v24, v0

    move-wide/from16 v25, v9

    invoke-virtual {v3, v12}, Lcom/cq/popo/MultiGestureBroker$Batch;->source(Lcom/cq/popo/MultiGestureBroker$Request;)V

    .line 152
    const-wide/16 v4, 0x78

    add-long/2addr v7, v4

    move-wide v5, v4

    move/from16 v0, v24

    move-wide/from16 v9, v25

    const/4 v4, 0x0

    goto :goto_b

    .line 154
    :cond_1a
    move/from16 v24, v0

    move-wide/from16 v25, v9

    const-wide/16 v4, 0x78

    goto :goto_e

    .line 152
    :cond_1b
    move/from16 v24, v0

    move-wide v4, v5

    move-wide/from16 v25, v9

    goto :goto_e

    .line 150
    :cond_1c
    move/from16 v24, v0

    move-wide v4, v5

    move-wide/from16 v25, v9

    :goto_e
    move-wide v5, v4

    move/from16 v0, v24

    move-wide/from16 v9, v25

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    goto/16 :goto_a

    .line 160
    :cond_1d
    move-wide/from16 v25, v9

    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-direct {v1, v4}, Lcom/cq/popo/MultiGestureBroker;->valid(Lcom/cq/popo/MultiGestureBroker$Request;)Z

    move-result v5

    if-nez v5, :cond_1e

    .line 161
    const/4 v3, 0x0

    invoke-direct {v1, v4, v3}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    invoke-direct/range {p0 .. p1}, Lcom/cq/popo/MultiGestureBroker;->advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    return-void

    .line 163
    :cond_1f
    iget v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->count:I

    if-lez v0, :cond_20

    iget-boolean v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->hasEvents:Z

    if-eqz v0, :cond_20

    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->builder:Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-virtual {v0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v0

    iput-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    .line 164
    :cond_20
    nop

    .line 165
    iget-object v4, v1, Lcom/cq/popo/MultiGestureBroker;->transport:Ljava/lang/Object;

    monitor-enter v4
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 166
    :try_start_2
    iget-object v5, v1, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 167
    :try_start_3
    iget-object v0, v1, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-ne v0, v2, :cond_31

    iget-object v0, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    if-eqz v0, :cond_21

    goto/16 :goto_18

    .line 168
    :cond_21
    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v6, 0x0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v7, v7, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    or-int/2addr v6, v7

    goto :goto_f

    .line 169
    :cond_22
    if-nez v6, :cond_23

    iput-object v3, v2, Lcom/cq/popo/MultiGestureBroker$Flight;->batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    .line 170
    :cond_23
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 171
    if-nez v6, :cond_25

    :try_start_4
    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    if-eqz v0, :cond_25

    .line 172
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    iget-wide v9, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->duration:J

    add-long/2addr v7, v9

    iput-wide v7, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->finishAt:J

    .line 173
    new-instance v0, Lcom/cq/popo/MultiGestureBroker$1;

    invoke-direct {v0, v1, v2, v3}, Lcom/cq/popo/MultiGestureBroker$1;-><init>(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 177
    :try_start_5
    iget-boolean v5, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    if-eqz v5, :cond_24

    iget-object v5, v1, Lcom/cq/popo/MultiGestureBroker;->service:Lcom/cq/popo/MultiService;

    iget-object v7, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    iget-object v8, v1, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    invoke-virtual {v5, v7, v0, v8}, Lcom/cq/popo/MultiService;->dispatchPhysicalCleanupGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v0

    goto :goto_10

    :cond_24
    iget-object v5, v1, Lcom/cq/popo/MultiGestureBroker;->service:Lcom/cq/popo/MultiService;

    iget-object v7, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    iget-object v8, v1, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    invoke-virtual {v5, v7, v0, v8}, Lcom/cq/popo/MultiService;->dispatchPhysicalGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v0
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 178
    :goto_10
    goto :goto_11

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    .line 179
    :goto_11
    goto :goto_12

    :cond_25
    if-nez v6, :cond_26

    const/4 v0, 0x1

    goto :goto_12

    :cond_26
    const/4 v0, 0x0

    .line 180
    :goto_12
    :try_start_6
    monitor-exit v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 181
    if-eqz v6, :cond_27

    :try_start_7
    invoke-direct/range {p0 .. p1}, Lcom/cq/popo/MultiGestureBroker;->advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    return-void

    .line 182
    :cond_27
    iget-object v4, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    if-eqz v4, :cond_29

    iget-object v4, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-gt v4, v5, :cond_28

    iget-boolean v4, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    if-nez v4, :cond_28

    if-nez v0, :cond_29

    :cond_28
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "batch="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->id:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " accepted="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " cleanup="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " strokes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->count:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " sources="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcom/cq/popo/MultiGestureBroker;->batchSources(Lcom/cq/popo/MultiGestureBroker$Batch;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/cq/popo/MultiGestureBroker;->trace(Ljava/lang/String;)V

    .line 183
    :cond_29
    if-nez v0, :cond_2a

    const-string v0, "physical-rejected"

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/cq/popo/MultiGestureBroker;->batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;ZLjava/lang/String;)V

    return-void

    .line 184
    :cond_2a
    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->updates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiGestureBroker$Update;

    iget-object v5, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    if-eqz v5, :cond_2b

    const/4 v5, 0x1

    goto :goto_14

    :cond_2b
    const/4 v5, 0x0

    :goto_14
    invoke-virtual {v4, v5}, Lcom/cq/popo/MultiGestureBroker$Update;->commit(Z)V

    goto :goto_13

    .line 185
    :cond_2c
    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    .line 186
    const/4 v5, 0x1

    iput-boolean v5, v0, Lcom/cq/popo/MultiGestureBroker$Request;->participated:Z

    .line 187
    iget-object v5, v1, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_2

    :try_start_8
    iget-boolean v6, v0, Lcom/cq/popo/MultiGestureBroker$Request;->accepted:Z

    if-nez v6, :cond_2d

    iget-boolean v6, v0, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v6, :cond_2d

    const/16 v23, 0x1

    goto :goto_16

    :cond_2d
    const/16 v23, 0x0

    :goto_16
    const/4 v6, 0x1

    iput-boolean v6, v0, Lcom/cq/popo/MultiGestureBroker$Request;->accepted:Z

    monitor-exit v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 190
    if-eqz v23, :cond_2e

    :try_start_9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "accepted batch="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v7, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->id:J

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/cq/popo/MultiGestureBroker;->sourceTrace(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/cq/popo/MultiGestureBroker$Request;->onActualAccepted:Ljava/lang/Runnable;
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_2

    if-eqz v5, :cond_2e

    :try_start_a
    iget-object v0, v0, Lcom/cq/popo/MultiGestureBroker$Request;->onActualAccepted:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_1

    goto :goto_17

    :catch_1
    move-exception v0

    .line 191
    :cond_2e
    :goto_17
    goto :goto_15

    .line 187
    :catchall_0
    move-exception v0

    :try_start_b
    monitor-exit v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :try_start_c
    throw v0

    .line 192
    :cond_2f
    iget-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->gesture:Landroid/accessibilityservice/GestureDescription;

    if-nez v0, :cond_30

    iget-object v0, v1, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    new-instance v4, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, v2, v3}, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V

    move-wide/from16 v9, v25

    invoke-virtual {v0, v4, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 193
    :cond_30
    move-wide/from16 v9, v25

    new-instance v0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda2;

    invoke-direct {v0, v1, v2, v3}, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda2;-><init>(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V

    iput-object v0, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->watchdog:Ljava/lang/Runnable;

    iget-object v0, v1, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    iget-object v3, v3, Lcom/cq/popo/MultiGestureBroker$Batch;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v4, 0x3e8

    add-long/2addr v9, v4

    invoke-virtual {v0, v3, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_2

    .line 194
    goto :goto_19

    .line 167
    :cond_31
    :goto_18
    :try_start_d
    monitor-exit v5
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :try_start_e
    monitor-exit v4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    return-void

    .line 170
    :catchall_1
    move-exception v0

    :try_start_f
    monitor-exit v5
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :try_start_10
    throw v0

    .line 180
    :catchall_2
    move-exception v0

    monitor-exit v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    :try_start_11
    throw v0
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_2

    .line 194
    :catch_2
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "gesture-exception-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v0}, Lcom/cq/popo/MultiGestureBroker;->failChain(Lcom/cq/popo/MultiGestureBroker$Flight;ZLjava/lang/String;)V

    .line 195
    :goto_19
    return-void

    .line 116
    :cond_32
    :goto_1a
    :try_start_12
    monitor-exit v3

    return-void

    :catchall_3
    move-exception v0

    monitor-exit v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    throw v0
.end method

.method private batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V
    .locals 1

    .line 259
    if-eqz p3, :cond_0

    const-string v0, "completed"

    goto :goto_0

    :cond_0
    const-string v0, "physical-cancelled"

    :goto_0
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/cq/popo/MultiGestureBroker;->batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;ZLjava/lang/String;)V

    return-void
.end method

.method private batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;ZLjava/lang/String;)V
    .locals 3

    .line 261
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 262
    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-ne v1, p1, :cond_5

    iget-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    if-eq v1, p2, :cond_0

    goto/16 :goto_1

    .line 263
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    iget-object v1, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->watchdog:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    iget-object v2, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 264
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    if-nez p3, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "batch="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-wide v0, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->id:J

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " failed reason="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " sources="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p2}, Lcom/cq/popo/MultiGestureBroker;->batchSources(Lcom/cq/popo/MultiGestureBroker$Batch;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/cq/popo/MultiGestureBroker;->trace(Ljava/lang/String;)V

    iget-boolean p2, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    invoke-direct {p0, p1, p2, p4}, Lcom/cq/popo/MultiGestureBroker;->failChain(Lcom/cq/popo/MultiGestureBroker$Flight;ZLjava/lang/String;)V

    return-void

    .line 266
    :cond_2
    iget-wide p3, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->elapsed:J

    iget-wide v0, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->duration:J

    add-long/2addr p3, v0

    iput-wide p3, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->elapsed:J

    .line 267
    iget-object p2, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean p4, p3, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez p4, :cond_3

    iget-boolean p4, p3, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-nez p4, :cond_3

    invoke-static {p3}, Lcom/cq/popo/MultiGestureBroker;->done(Lcom/cq/popo/MultiGestureBroker$Request;)Z

    move-result p4

    if-eqz p4, :cond_3

    const/4 p4, 0x1

    invoke-direct {p0, p3, p4}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    goto :goto_0

    .line 268
    :cond_4
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiGestureBroker;->advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    .line 269
    return-void

    .line 262
    :cond_5
    :goto_1
    :try_start_1
    monitor-exit v0

    return-void

    .line 264
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private static batchSources(Lcom/cq/popo/MultiGestureBroker$Batch;)Ljava/lang/String;
    .locals 7

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0x2c

    const/16 v4, 0x2f

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    iget-wide v5, v2, Lcom/cq/popo/MultiGestureBroker$Request;->id:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    iget v2, v2, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 316
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->releases:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v5, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    iget-wide v5, v2, Lcom/cq/popo/MultiGestureBroker$Request;->id:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v2, v2, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    iget v2, v2, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 317
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V
    .locals 1

    .line 302
    if-eqz p2, :cond_0

    const-string v0, "completed"

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->invalidReason:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "cancelled"

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->invalidReason:Ljava/lang/String;

    :goto_0
    invoke-direct {p0, p1, p2, v0}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;ZLjava/lang/String;)V

    return-void
.end method

.method private deliver(Lcom/cq/popo/MultiGestureBroker$Request;ZLjava/lang/String;)V
    .locals 1

    .line 304
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0, p1, p3}, Lcom/cq/popo/MultiGestureBroker;->markFinishedLocked(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/MultiGestureBroker;->postResult(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    .line 306
    return-void

    .line 304
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private static done(Lcom/cq/popo/MultiGestureBroker$Request;)Z
    .locals 5

    .line 282
    iget-object p0, p0, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Track;

    iget-wide v1, v0, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    iget-wide v3, v0, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    cmp-long v0, v1, v3

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private failChain(Lcom/cq/popo/MultiGestureBroker$Flight;ZLjava/lang/String;)V
    .locals 4

    .line 271
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-eq v1, p1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->aborted:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 272
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-direct {p0, v2, v3, p3}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;ZLjava/lang/String;)V

    goto :goto_0

    .line 273
    :cond_1
    if-eqz p2, :cond_4

    .line 274
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 275
    iget-object p3, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter p3

    :try_start_1
    iput-boolean v1, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-interface {p2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 276
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/popo/MultiGestureBroker$Request;

    const-string v0, "cleanup-failed"

    invoke-direct {p0, p3, v3, v0}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;ZLjava/lang/String;)V

    goto :goto_2

    :cond_3
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiGestureBroker;->finishFlight(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    .line 277
    goto :goto_3

    .line 275
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 277
    :cond_4
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiGestureBroker;->advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    .line 278
    :goto_3
    return-void

    .line 271
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method private finishFlight(Lcom/cq/popo/MultiGestureBroker$Flight;)V
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-eq v1, p1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    invoke-direct {p0}, Lcom/cq/popo/MultiGestureBroker;->scheduleLocked()V

    monitor-exit v0

    .line 281
    return-void

    .line 280
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static hasHeld(Lcom/cq/popo/MultiGestureBroker$Flight;)Z
    .locals 2

    .line 285
    iget-object p0, p0, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v0, v0, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/MultiGestureBroker$Track;

    iget-object v1, v1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static hasNonRepeatPending(Lcom/cq/popo/MultiGestureBroker$Flight;)Z
    .locals 2

    .line 283
    iget-object p0, p0, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v1, v0, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/cq/popo/MultiGestureBroker;->done(Lcom/cq/popo/MultiGestureBroker$Request;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static hasParticipatedRepeat(Lcom/cq/popo/MultiGestureBroker$Flight;)Z
    .locals 2

    .line 284
    iget-object p0, p0, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v1, v0, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    if-eqz v1, :cond_0

    iget-boolean v0, v0, Lcom/cq/popo/MultiGestureBroker$Request;->participated:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z
    .locals 0

    .line 301
    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->invalidReason:Ljava/lang/String;

    const/4 p0, 0x0

    return p0
.end method

.method private joinOtherPane(Lcom/cq/popo/MultiGestureBroker$Flight;)Lcom/cq/popo/MultiGestureBroker$Request;
    .locals 10

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 198
    iget-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiGestureBroker$Request;

    .line 199
    iget-boolean v5, v4, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v5, :cond_0

    iget-object v5, v4, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, v4, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    goto :goto_2

    .line 202
    :cond_0
    iget-object v4, v4, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiGestureBroker$Track;

    iget-object v5, v5, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    if-eqz v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 203
    :cond_2
    :goto_2
    goto :goto_0

    .line 204
    :cond_3
    nop

    .line 205
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 206
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/PopoService;

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 207
    iget-object v7, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayDeque;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v8, v8, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v8, v3

    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->limit()I

    move-result v9

    if-gt v8, v9, :cond_4

    .line 208
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v5}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 206
    :cond_6
    move-object v0, v6

    .line 211
    :goto_3
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 212
    if-nez v0, :cond_7

    return-object v6

    .line 213
    :cond_7
    invoke-direct {p0, v0}, Lcom/cq/popo/MultiGestureBroker;->valid(Lcom/cq/popo/MultiGestureBroker$Request;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-direct {p0, v0, v2}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    .line 214
    :cond_8
    iget-object v2, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 215
    :try_start_1
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 216
    iget-boolean v1, v0, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-nez v1, :cond_9

    iget-wide v3, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->elapsed:J

    iput-wide v3, v0, Lcom/cq/popo/MultiGestureBroker$Request;->joinedAt:J

    iget-object p1, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v2

    return-object v0

    .line 217
    :cond_9
    monitor-exit v2

    .line 218
    return-object v6

    .line 217
    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 211
    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method static synthetic lambda$postResult$4(ZLcom/cq/popo/MultiGestureBroker$Request;)V
    .locals 0

    .line 322
    if-eqz p0, :cond_0

    :try_start_0
    iget-object p0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->callback:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    iget-object p1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->original:Landroid/accessibilityservice/GestureDescription;

    invoke-virtual {p0, p1}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;->onCompleted(Landroid/accessibilityservice/GestureDescription;)V

    goto :goto_0

    :cond_0
    iget-object p0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->callback:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    iget-object p1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->original:Landroid/accessibilityservice/GestureDescription;

    invoke-virtual {p0, p1}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;->onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 323
    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static limit()I
    .locals 2

    .line 83
    const/16 v0, 0xa

    invoke-static {}, Landroid/accessibilityservice/GestureDescription;->getMaxStrokeCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private markFinishedLocked(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z
    .locals 1

    .line 308
    iget-boolean v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    iput-object p2, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finishedReason:Ljava/lang/String;

    return v0
.end method

.method private physicalBatchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V
    .locals 6

    .line 248
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-ne v1, p1, :cond_3

    iget-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Flight;->batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    if-ne v1, p2, :cond_3

    iget-boolean v1, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->physicalReported:Z

    if-eqz v1, :cond_0

    goto :goto_2

    .line 250
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->physicalReported:Z

    .line 251
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    const-wide/16 v0, 0x0

    if-eqz p3, :cond_1

    iget-wide v2, p2, Lcom/cq/popo/MultiGestureBroker$Batch;->finishAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_0

    :cond_1
    move-wide v2, v0

    .line 256
    :goto_0
    cmp-long v0, v2, v0

    if-lez v0, :cond_2

    iget-object p3, p0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    new-instance v0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda4;-><init>(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V

    invoke-virtual {p3, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 257
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/cq/popo/MultiGestureBroker;->batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V

    .line 258
    :goto_1
    return-void

    .line 249
    :cond_3
    :goto_2
    :try_start_1
    monitor-exit v0

    return-void

    .line 251
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private postResult(Lcom/cq/popo/MultiGestureBroker$Request;Z)V
    .locals 2

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_0

    const-string v1, "completed"

    goto :goto_0

    :cond_0
    const-string v1, "cancelled"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finishedReason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->sourceTrace(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)V

    .line 321
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->callback:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p1}, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;-><init>(ZLcom/cq/popo/MultiGestureBroker$Request;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 324
    :cond_1
    return-void
.end method

.method private pump()V
    .locals 10

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 91
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 92
    const/4 v2, 0x0

    :try_start_0
    iput-boolean v2, p0, Lcom/cq/popo/MultiGestureBroker;->scheduled:Z

    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-nez v3, :cond_b

    iget-boolean v3, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    if-eqz v3, :cond_0

    goto/16 :goto_4

    .line 93
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->lastPane:Lcom/cq/popo/PopoService;

    invoke-interface {v3, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    .line 94
    move v6, v2

    :goto_0
    if-ge v6, v5, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-ge v7, v8, :cond_2

    .line 95
    add-int/lit8 v7, v4, 0x1

    add-int/2addr v7, v6

    rem-int/2addr v7, v5

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/PopoService;

    iget-object v8, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v8, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayDeque;

    .line 96
    if-eqz v8, :cond_1

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    iget-object v8, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v8, v7}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 98
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v3, v3, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    iput-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->lastPane:Lcom/cq/popo/PopoService;

    :cond_3
    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 99
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 100
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 101
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v2

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cq/popo/MultiGestureBroker$Request;

    .line 102
    invoke-direct {p0, v4}, Lcom/cq/popo/MultiGestureBroker;->valid(Lcom/cq/popo/MultiGestureBroker$Request;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-direct {p0, v4, v2}, Lcom/cq/popo/MultiGestureBroker;->deliver(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    goto :goto_1

    .line 103
    :cond_4
    iget-object v5, v4, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v5, v3

    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->limit()I

    move-result v6

    if-le v5, v6, :cond_5

    iget-object v5, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v5

    :try_start_1
    invoke-direct {p0, v4}, Lcom/cq/popo/MultiGestureBroker;->requeueLocked(Lcom/cq/popo/MultiGestureBroker$Request;)V

    monitor-exit v5

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 104
    :cond_5
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, v4, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    .line 105
    goto :goto_1

    .line 106
    :cond_6
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_2
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Lcom/cq/popo/MultiGestureBroker;->scheduleLocked()V

    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    .line 107
    :cond_7
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->transport:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 108
    :try_start_4
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-boolean v5, v5, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    or-int/2addr v2, v5

    goto :goto_2

    .line 109
    :cond_8
    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-direct {p0, v2}, Lcom/cq/popo/MultiGestureBroker;->requeueLocked(Lcom/cq/popo/MultiGestureBroker$Request;)V

    goto :goto_3

    :cond_9
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Lcom/cq/popo/MultiGestureBroker;->scheduleLocked()V

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return-void

    .line 110
    :cond_a
    :try_start_6
    iget-object v2, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    new-instance v2, Lcom/cq/popo/MultiGestureBroker$Flight;

    invoke-direct {v2, v1}, Lcom/cq/popo/MultiGestureBroker$Flight;-><init>(Ljava/util/List;)V

    iput-object v2, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    .line 111
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 112
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    invoke-direct {p0, v0}, Lcom/cq/popo/MultiGestureBroker;->advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V

    .line 113
    return-void

    .line 111
    :catchall_2
    move-exception v1

    :try_start_8
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    throw v1

    :catchall_3
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    throw v1

    .line 92
    :cond_b
    :goto_4
    :try_start_a
    monitor-exit v1

    return-void

    .line 99
    :catchall_4
    move-exception v0

    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw v0
.end method

.method private static rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z
    .locals 2

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " slot="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p2, :cond_0

    move p2, p1

    goto :goto_0

    :cond_0
    iget p2, p2, Lcom/cq/popo/PopoService;->slot:I

    :goto_0
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " rejected reason="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cq/popo/MultiGestureBroker;->trace(Ljava/lang/String;)V

    return p1
.end method

.method private requeueLocked(Lcom/cq/popo/MultiGestureBroker$Request;)V
    .locals 3

    .line 86
    iget-boolean v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    iget-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayDeque;

    .line 87
    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    iget-object v2, p1, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 88
    return-void
.end method

.method private scheduleLocked()V
    .locals 4

    .line 84
    iget-boolean v0, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/MultiGestureBroker;->scheduled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/MultiGestureBroker;->scheduled:Z

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->pumpTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private static sourceTrace(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)V
    .locals 3

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    iget p0, p0, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cq/popo/MultiGestureBroker;->trace(Ljava/lang/String;)V

    return-void
.end method

.method private static trace(Ljava/lang/String;)V
    .locals 4

    .line 310
    sget-object v0, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-string v3, "broker"

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/cq/popo/MultiDiagnostics;->record(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private valid(Lcom/cq/popo/MultiGestureBroker$Request;)Z
    .locals 4

    .line 287
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-eqz v1, :cond_0

    const-string v1, "finished"

    invoke-static {p1, v1}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0

    return p1

    :cond_0
    iget-boolean v1, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    if-eqz v1, :cond_1

    const-string v1, "suspended"

    invoke-static {p1, v1}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0

    return p1

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 290
    :try_start_1
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->generation()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/cq/popo/MultiGestureBroker$Request;->generation:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    const-string v0, "generation"

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 291
    :cond_2
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->geometry:Lcom/cq/popo/PaneGeometry;

    iget-object v1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v1}, Lcom/cq/popo/PopoService;->geometry()Lcom/cq/popo/PaneGeometry;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cq/popo/PaneGeometry;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "geometry"

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 292
    :cond_3
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->physicalAllowed()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "physical"

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 293
    :cond_4
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->current:Lcom/cq/duel/TouchController$Guard;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->current:Lcom/cq/duel/TouchController$Guard;

    invoke-interface {v0}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "sourceguard"

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 294
    :cond_5
    iget-object v0, p1, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/MultiGestureBroker$Track;

    .line 295
    iget-object v2, p1, Lcom/cq/popo/MultiGestureBroker$Request;->geometry:Lcom/cq/popo/PaneGeometry;

    iget-object v3, v1, Lcom/cq/popo/MultiGestureBroker$Track;->canonical:Landroid/graphics/Path;

    invoke-virtual {v2, v3}, Lcom/cq/popo/PaneGeometry;->containsCanonicalPath(Landroid/graphics/Path;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v0, "pathblocked"

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 296
    :cond_6
    iget-object v2, p1, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    iget-object v1, v1, Lcom/cq/popo/MultiGestureBroker$Track;->canonical:Landroid/graphics/Path;

    invoke-virtual {v2, v1}, Lcom/cq/popo/PopoService;->isSafePath(Landroid/graphics/Path;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v0, "pathblocked"

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 297
    :cond_7
    goto :goto_0

    .line 298
    :cond_8
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-boolean v1, p1, Lcom/cq/popo/MultiGestureBroker$Request;->finished:Z

    if-eqz v1, :cond_9

    const-string v1, "finished"

    invoke-static {p1, v1}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    :cond_9
    iget-boolean v1, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    if-eqz v1, :cond_a

    const-string v1, "suspended"

    invoke-static {p1, v1}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    :cond_a
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    .line 299
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "guard-exception-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/cq/popo/MultiGestureBroker;->invalid(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 287
    :catchall_1
    move-exception p1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method


# virtual methods
.method public cancel(Lcom/cq/popo/PopoService;)V
    .locals 7

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 63
    iget-object v2, p0, Lcom/cq/popo/MultiGestureBroker;->transport:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 64
    :try_start_1
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayDeque;

    if-eqz v4, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 65
    :cond_0
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v6, v5, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    if-ne v6, p1, :cond_1

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 66
    :cond_2
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    iget-object v4, v4, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiGestureBroker$Request;

    iget-object v6, v5, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    if-ne v6, p1, :cond_3

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 67
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    const-string v4, "pane-cancel"

    invoke-direct {p0, v0, v4}, Lcom/cq/popo/MultiGestureBroker;->markFinishedLocked(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 68
    :cond_6
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 69
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/MultiGestureBroker$Request;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/cq/popo/MultiGestureBroker;->postResult(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    goto :goto_3

    .line 70
    :cond_7
    return-void

    .line 68
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1

    :catchall_1
    move-exception p1

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method synthetic lambda$advance$1$com-cq-popo-MultiGestureBroker(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 1

    .line 192
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/cq/popo/MultiGestureBroker;->batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V

    return-void
.end method

.method synthetic lambda$advance$2$com-cq-popo-MultiGestureBroker(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 2

    .line 193
    const/4 v0, 0x0

    const-string v1, "watchdog"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/cq/popo/MultiGestureBroker;->batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$0$com-cq-popo-MultiGestureBroker()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/cq/popo/MultiGestureBroker;->pump()V

    return-void
.end method

.method synthetic lambda$physicalBatchResult$3$com-cq-popo-MultiGestureBroker(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 1

    .line 256
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/cq/popo/MultiGestureBroker;->batchResult(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V

    return-void
.end method

.method public ready()Z
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public reset()Z
    .locals 4

    .line 60
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker;->transport:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return v3

    :cond_0
    :try_start_3
    iput-boolean v3, p0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    invoke-direct {p0}, Lcom/cq/popo/MultiGestureBroker;->scheduleLocked()V

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v2

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v2

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v1
.end method

.method public stopAll()V
    .locals 7

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    iget-object v2, p0, Lcom/cq/popo/MultiGestureBroker;->transport:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 75
    :try_start_1
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayDeque;

    invoke-interface {v0, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    .line 76
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->preparing:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 77
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    const/4 v5, 0x1

    iput-boolean v5, v4, Lcom/cq/popo/MultiGestureBroker$Flight;->aborted:Z

    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->flight:Lcom/cq/popo/MultiGestureBroker$Flight;

    iget-object v4, v4, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 78
    :cond_1
    iget-object v4, p0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    iget-object v5, p0, Lcom/cq/popo/MultiGestureBroker;->pumpTask:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/cq/popo/MultiGestureBroker;->scheduled:Z

    .line 79
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cq/popo/MultiGestureBroker$Request;

    const-string v6, "stopped"

    invoke-direct {p0, v5, v6}, Lcom/cq/popo/MultiGestureBroker;->markFinishedLocked(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 80
    :cond_3
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 81
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-direct {p0, v1, v4}, Lcom/cq/popo/MultiGestureBroker;->postResult(Lcom/cq/popo/MultiGestureBroker$Request;Z)V

    goto :goto_2

    .line 82
    :cond_4
    return-void

    .line 80
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public submit(Lcom/cq/popo/PopoService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z
    .locals 16

    .line 40
    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move/from16 v12, p7

    sget-object v1, Lcom/cq/popo/MultiGestureBroker;->SOURCE_IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v13

    .line 41
    if-eqz v11, :cond_9

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 44
    :cond_0
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Landroid/accessibilityservice/GestureDescription;->getStrokeCount()I

    move-result v1

    const/4 v15, 0x1

    if-lt v1, v15, :cond_8

    invoke-virtual/range {p2 .. p2}, Landroid/accessibilityservice/GestureDescription;->getStrokeCount()I

    move-result v1

    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->limit()I

    move-result v2

    if-le v1, v2, :cond_1

    goto/16 :goto_2

    .line 45
    :cond_1
    new-instance v10, Lcom/cq/popo/MultiGestureBroker$Request;

    if-nez p4, :cond_2

    iget-object v1, v0, Lcom/cq/popo/MultiGestureBroker;->main:Landroid/os/Handler;

    move-object v7, v1

    goto :goto_0

    :cond_2
    move-object/from16 v7, p4

    :goto_0
    move-object v1, v10

    move-wide v2, v13

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object v15, v10

    move/from16 v10, p7

    invoke-direct/range {v1 .. v10}, Lcom/cq/popo/MultiGestureBroker$Request;-><init>(JLcom/cq/popo/PopoService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)V

    .line 46
    iget-object v1, v15, Lcom/cq/popo/MultiGestureBroker$Request;->geometry:Lcom/cq/popo/PaneGeometry;

    if-eqz v1, :cond_7

    iget-wide v1, v15, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_7

    iget-wide v1, v15, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    const-wide/16 v3, 0x5dc

    cmp-long v1, v1, v3

    if-gtz v1, :cond_7

    iget-wide v1, v15, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    .line 47
    invoke-static {}, Landroid/accessibilityservice/GestureDescription;->getMaxGestureDuration()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-gtz v1, :cond_7

    if-eqz v12, :cond_3

    iget-wide v1, v15, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v3, 0x78

    cmp-long v1, v1, v3

    if-lez v1, :cond_3

    goto/16 :goto_1

    .line 48
    :cond_3
    nop

    .line 49
    iget-object v1, v0, Lcom/cq/popo/MultiGestureBroker;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 50
    :try_start_1
    iget-boolean v2, v0, Lcom/cq/popo/MultiGestureBroker;->suspended:Z

    if-eqz v2, :cond_4

    const-string v0, "suspended"

    invoke-static {v13, v14, v11, v0}, Lcom/cq/popo/MultiGestureBroker;->rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z

    move-result v0

    monitor-exit v1

    return v0

    .line 51
    :cond_4
    iget-object v2, v0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayDeque;

    .line 52
    if-nez v2, :cond_5

    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iget-object v3, v0, Lcom/cq/popo/MultiGestureBroker;->lanes:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v11, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_5
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    const/16 v4, 0x20

    if-lt v3, v4, :cond_6

    const-string v0, "queue-full"

    invoke-static {v13, v14, v11, v0}, Lcom/cq/popo/MultiGestureBroker;->rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z

    move-result v0

    monitor-exit v1

    return v0

    .line 54
    :cond_6
    invoke-virtual {v2, v15}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queued repeat="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " duration="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v15, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " strokes="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v15, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " generation="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v15, Lcom/cq/popo/MultiGestureBroker$Request;->generation:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Lcom/cq/popo/MultiGestureBroker;->sourceTrace(Lcom/cq/popo/MultiGestureBroker$Request;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/cq/popo/MultiGestureBroker;->scheduleLocked()V

    .line 55
    monitor-exit v1

    .line 56
    const/4 v0, 0x1

    return v0

    .line 55
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 47
    :cond_7
    :goto_1
    :try_start_2
    const-string v0, "source-duration"

    invoke-static {v13, v14, v11, v0}, Lcom/cq/popo/MultiGestureBroker;->rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 44
    :cond_8
    :goto_2
    const-string v0, "stroke-count"

    invoke-static {v13, v14, v11, v0}, Lcom/cq/popo/MultiGestureBroker;->rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    .line 48
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "source-invalid-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v14, v11, v0}, Lcom/cq/popo/MultiGestureBroker;->rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 41
    :cond_9
    :goto_3
    const-string v0, "missing-source"

    invoke-static {v13, v14, v11, v0}, Lcom/cq/popo/MultiGestureBroker;->rejected(JLcom/cq/popo/PopoService;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
