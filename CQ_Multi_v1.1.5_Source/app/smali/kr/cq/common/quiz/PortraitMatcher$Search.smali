.class final Lkr/cq/common/quiz/PortraitMatcher$Search;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/PortraitMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Search"
.end annotation


# instance fields
.field private angle:I

.field private final best:[D

.field private final bestPoses:[Lkr/cq/common/quiz/PortraitMatcher$Seed;

.field private bottom:I

.field private final box:[I

.field private candidate:I

.field private channelRow:I

.field private coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

.field private da:I

.field private ds:I

.field private final edges:[D

.field private filtered:[I

.field private final finalChannels:[[D

.field private flip:I

.field private full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

.field private highpassRows:Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

.field private left:I

.field private final original:[I

.field private peak:D

.field private peakX:I

.field private peakY:I

.field private phase:I

.field private pixelsByChannel:[[I

.field private preparePart:I

.field private rawFull:Lkr/cq/common/quiz/PortraitMatcher$Samples;

.field private rawPixelsByChannel:[[I

.field private result:Lkr/cq/common/quiz/PortraitMatcher$Result;

.field private right:I

.field private scaleIndex:I

.field private seedIndex:I

.field private final seeds:[[Lkr/cq/common/quiz/PortraitMatcher$Seed;

.field private top:I

.field private transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

.field private x:I

.field private y:I


# direct methods
.method constructor <init>([I[I[D)V
    .locals 12

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    const/4 v0, 0x5

    new-array v0, v0, [D

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    .line 122
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x6

    aput v3, v1, v2

    const/4 v4, 0x0

    const/4 v5, 0x4

    aput v5, v1, v4

    const-class v6, Lkr/cq/common/quiz/PortraitMatcher$Seed;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seeds:[[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    .line 123
    new-array v1, v5, [D

    fill-array-data v1, :array_0

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    .line 124
    new-array v1, v0, [I

    aput v3, v1, v2

    aput v5, v1, v4

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[D

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->finalChannels:[[D

    .line 125
    new-array v1, v5, [Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iput-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bestPoses:[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    .line 126
    const/16 v1, -0x2d

    iput v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    const/4 v1, -0x1

    iput v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    iput v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    .line 133
    if-eqz p1, :cond_0

    array-length v1, p1

    const v3, 0x51000

    if-ne v1, v3, :cond_0

    if-eqz p2, :cond_0

    array-length v1, p2

    if-ne v1, v5, :cond_0

    if-eqz p3, :cond_0

    array-length v1, p3

    if-ne v1, v5, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v4

    .line 135
    :goto_0
    const/4 v3, 0x3

    if-eqz v1, :cond_2

    aget v1, p2, v4

    if-ltz v1, :cond_1

    aget v1, p2, v2

    if-ltz v1, :cond_1

    aget v1, p2, v0

    const/16 v6, 0x300

    if-ge v1, v6, :cond_1

    aget v1, p2, v3

    const/16 v6, 0x1b0

    if-ge v1, v6, :cond_1

    aget v1, p2, v4

    aget v6, p2, v0

    if-ge v1, v6, :cond_1

    aget v1, p2, v2

    aget v6, p2, v3

    if-ge v1, v6, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v4

    .line 137
    :cond_2
    :goto_1
    if-eqz v1, :cond_5

    move v6, v4

    :goto_2
    if-ge v6, v5, :cond_5

    aget-wide v7, p3, v6

    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v7

    if-eqz v7, :cond_4

    aget-wide v7, p3, v6

    const-wide v9, 0x4059400000000000L    # 101.0

    cmpl-double v7, v7, v9

    if-ltz v7, :cond_4

    aget-wide v7, p3, v6

    const-wide v9, 0x4084980000000000L    # 659.0

    cmpg-double v7, v7, v9

    if-gtz v7, :cond_4

    if-eqz v6, :cond_3

    aget-wide v7, p3, v6

    add-int/lit8 v9, v6, -0x1

    aget-wide v9, p3, v9

    cmpl-double v7, v7, v9

    if-lez v7, :cond_4

    :cond_3
    move v7, v2

    goto :goto_3

    :cond_4
    move v7, v4

    :goto_3
    and-int/2addr v1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 139
    :cond_5
    if-nez v1, :cond_6

    const/4 p1, 0x0

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->original:[I

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->box:[I

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->access$000()Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object p1

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    return-void

    .line 140
    :cond_6
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->original:[I

    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->box:[I

    .line 141
    iget-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    aget-wide v6, p3, v4

    aget-wide v8, p3, v2

    aget-wide v10, p3, v4

    sub-double/2addr v8, v10

    const-wide v10, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v8, v10

    sub-double/2addr v6, v8

    aput-wide v6, p1, v4

    .line 142
    iget-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    aget-wide v6, p3, v3

    aget-wide v3, p3, v3

    aget-wide v0, p3, v0

    sub-double/2addr v3, v0

    mul-double/2addr v3, v10

    add-double/2addr v6, v3

    aput-wide v6, p1, v5

    .line 143
    nop

    :goto_4
    if-ge v2, v5, :cond_7

    iget-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    add-int/lit8 p2, v2, -0x1

    aget-wide v0, p3, p2

    aget-wide v3, p3, v2

    add-double/2addr v0, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v3

    aput-wide v0, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 144
    :cond_7
    return-void

    :array_0
    .array-data 8
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
    .end array-data
.end method

.method private coarseBounds()V
    .locals 3

    .line 237
    iget-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minX:I

    rsub-int/lit8 v0, v0, 0x65

    iget-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-wide v1, v1, v2

    double-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    .line 238
    iget-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxX:I

    rsub-int v0, v0, 0x293

    iget-object v1, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    iget v2, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    add-int/lit8 v2, v2, 0x1

    aget-wide v1, v1, v2

    double-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->right:I

    .line 239
    iget-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minY:I

    rsub-int/lit8 v0, v0, 0x71

    const/16 v1, 0x8d

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->top:I

    iget-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxY:I

    rsub-int v0, v0, 0xcb

    const/16 v1, 0xb3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bottom:I

    .line 240
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->top:I

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peak:D

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakX:I

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->top:I

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakY:I

    .line 241
    return-void
.end method

.method private nextSeed()V
    .locals 2

    .line 242
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    const/4 v0, -0x1

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seedIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seedIndex:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seedIndex:I

    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    :cond_0
    return-void
.end method


# virtual methods
.method advance(J)Lkr/cq/common/quiz/PortraitMatcher$Result;
    .locals 29

    .line 147
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    if-eqz v3, :cond_0

    iget-object v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    return-object v0

    .line 148
    :cond_0
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    const/4 v4, 0x0

    if-gtz v3, :cond_1

    return-object v4

    .line 149
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const-wide/32 v7, 0xee6b280

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    add-long/2addr v5, v1

    .line 150
    :cond_2
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    cmp-long v1, v1, v5

    if-gez v1, :cond_26

    .line 151
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    const/4 v2, 0x1

    if-nez v1, :cond_4

    .line 152
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->highpassRows:Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

    if-nez v1, :cond_3

    new-instance v1, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->original:[I

    invoke-direct {v1, v3}, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;-><init>([I)V

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->highpassRows:Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

    .line 153
    :cond_3
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->highpassRows:Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

    invoke-virtual {v1}, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->step()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->highpassRows:Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

    iget-object v1, v1, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->out:[I

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->filtered:[I

    iput-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->highpassRows:Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;

    iput v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    goto :goto_0

    .line 154
    :cond_4
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    const/4 v3, 0x6

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-ne v1, v2, :cond_8

    .line 155
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->preparePart:I

    if-nez v1, :cond_7

    .line 156
    new-instance v1, Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->original:[I

    iget-object v10, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->box:[I

    invoke-direct {v1, v9, v10}, Lkr/cq/common/quiz/PortraitMatcher$Samples;-><init>([I[I)V

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawFull:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    new-instance v1, Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->filtered:[I

    iget-object v10, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->box:[I

    invoke-direct {v1, v9, v10}, Lkr/cq/common/quiz/PortraitMatcher$Samples;-><init>([I[I)V

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    .line 157
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget v1, v1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    if-gez v1, :cond_5

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->access$000()Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object v1

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    iget-object v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    return-object v0

    .line 158
    :cond_5
    new-instance v1, Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    invoke-direct {v1, v9, v4}, Lkr/cq/common/quiz/PortraitMatcher$Samples;-><init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$1;)V

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    .line 159
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget v1, v1, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    if-gez v1, :cond_6

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->access$000()Lkr/cq/common/quiz/PortraitMatcher$Result;

    move-result-object v1

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    iget-object v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    return-object v0

    .line 160
    :cond_6
    new-array v1, v8, [I

    const v9, 0x11100

    aput v9, v1, v2

    aput v3, v1, v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->pixelsByChannel:[[I

    .line 161
    new-array v1, v8, [I

    aput v9, v1, v2

    aput v3, v1, v7

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawPixelsByChannel:[[I

    iput v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->preparePart:I

    goto/16 :goto_0

    .line 163
    :cond_7
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->filtered:[I

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->pixelsByChannel:[[I

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->channelRow:I

    invoke-static {v1, v3, v7}, Lkr/cq/common/quiz/PortraitMatcher;->access$200([I[[II)V

    .line 164
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->original:[I

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawPixelsByChannel:[[I

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->channelRow:I

    invoke-static {v1, v3, v7}, Lkr/cq/common/quiz/PortraitMatcher;->access$200([I[[II)V

    .line 165
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->channelRow:I

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->channelRow:I

    const/16 v2, 0x5b

    if-ne v1, v2, :cond_2

    iput-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->filtered:[I

    iput v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    goto/16 :goto_0

    .line 167
    :cond_8
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    const/4 v10, 0x4

    if-ne v1, v8, :cond_16

    .line 168
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    if-nez v1, :cond_a

    .line 169
    new-instance v1, Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget-object v12, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    int-to-double v13, v11

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->access$300()[D

    move-result-object v11

    iget v15, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->scaleIndex:I

    aget-wide v15, v11, v15

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->flip:I

    if-eqz v11, :cond_9

    move/from16 v17, v2

    goto :goto_1

    :cond_9
    move/from16 v17, v7

    :goto_1
    move-object v11, v1

    invoke-direct/range {v11 .. v17}, Lkr/cq/common/quiz/PortraitMatcher$Transform;-><init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;DDZ)V

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    .line 170
    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarseBounds()V

    .line 172
    :cond_a
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bottom:I

    if-gt v1, v11, :cond_d

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->right:I

    if-gt v1, v11, :cond_d

    .line 173
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->pixelsByChannel:[[I

    iget-object v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget v2, v2, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    aget-object v1, v1, v2

    iget-object v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    add-int/lit8 v9, v9, -0x71

    mul-int/lit16 v9, v9, 0x300

    add-int/2addr v7, v9

    iget-object v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget v9, v9, Lkr/cq/common/quiz/PortraitMatcher$Samples;->primary:I

    invoke-static {v1, v2, v3, v7, v9}, Lkr/cq/common/quiz/PortraitMatcher;->access$400([ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;II)D

    move-result-wide v1

    .line 174
    iget-wide v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peak:D

    cmpl-double v3, v1, v9

    if-lez v3, :cond_b

    iput-wide v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peak:D

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakX:I

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakY:I

    .line 175
    :cond_b
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    add-int/2addr v1, v8

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->right:I

    if-le v1, v2, :cond_c

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    add-int/2addr v1, v8

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    .line 176
    :cond_c
    goto/16 :goto_0

    .line 177
    :cond_d
    iget-wide v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peak:D

    const-wide/16 v13, 0x0

    cmpl-double v1, v11, v13

    if-lez v1, :cond_12

    .line 178
    nop

    .line 179
    move v1, v10

    move-wide v11, v13

    move-wide v15, v11

    :goto_2
    if-ge v1, v3, :cond_f

    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v3, v3, Lkr/cq/common/quiz/PortraitMatcher$Samples;->usable:[Z

    aget-boolean v3, v3, v1

    if-eqz v3, :cond_e

    .line 180
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->pixelsByChannel:[[I

    aget-object v3, v3, v1

    iget-object v9, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarse:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakX:I

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakY:I

    add-int/lit8 v7, v7, -0x71

    mul-int/lit16 v7, v7, 0x300

    add-int/2addr v4, v7

    invoke-static {v3, v9, v8, v4, v1}, Lkr/cq/common/quiz/PortraitMatcher;->access$400([ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;II)D

    move-result-wide v3

    add-double/2addr v15, v3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr v11, v3

    .line 179
    :cond_e
    add-int/lit8 v1, v1, 0x1

    const/4 v3, 0x6

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x2

    goto :goto_2

    .line 182
    :cond_f
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seeds:[[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-object v1, v1, v3

    new-instance v3, Lkr/cq/common/quiz/PortraitMatcher$Seed;

    cmpl-double v4, v11, v13

    if-nez v4, :cond_10

    iget-wide v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peak:D

    move-wide/from16 v20, v7

    goto :goto_3

    :cond_10
    const-wide v7, 0x3fe6666666666666L    # 0.7

    iget-wide v13, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peak:D

    mul-double/2addr v13, v7

    const-wide v7, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v15, v7

    div-double/2addr v15, v11

    add-double/2addr v13, v15

    move-wide/from16 v20, v13

    :goto_3
    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakX:I

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->peakY:I

    iget v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    int-to-double v8, v8

    .line 183
    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->access$300()[D

    move-result-object v11

    iget v12, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->scaleIndex:I

    aget-wide v26, v11, v12

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->flip:I

    if-eqz v11, :cond_11

    move/from16 v28, v2

    goto :goto_4

    :cond_11
    const/16 v28, 0x0

    :goto_4
    move-object/from16 v19, v3

    move/from16 v22, v4

    move/from16 v23, v7

    move-wide/from16 v24, v8

    invoke-direct/range {v19 .. v28}, Lkr/cq/common/quiz/PortraitMatcher$Seed;-><init>(DIIDDZ)V

    .line 182
    invoke-static {v1, v3}, Lkr/cq/common/quiz/PortraitMatcher;->access$500([Lkr/cq/common/quiz/PortraitMatcher$Seed;Lkr/cq/common/quiz/PortraitMatcher$Seed;)V

    .line 185
    :cond_12
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    if-ge v1, v10, :cond_13

    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/PortraitMatcher$Search;->coarseBounds()V

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 187
    :cond_13
    const/4 v1, 0x0

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    const/4 v3, 0x0

    iput-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    .line 188
    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->scaleIndex:I

    add-int/2addr v3, v2

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->scaleIndex:I

    invoke-static {}, Lkr/cq/common/quiz/PortraitMatcher;->access$300()[D

    move-result-object v4

    array-length v4, v4

    if-ne v3, v4, :cond_14

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->scaleIndex:I

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    add-int/lit8 v1, v1, 0xf

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    .line 189
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    const/16 v3, 0x2d

    if-le v1, v3, :cond_14

    const/16 v1, -0x2d

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->angle:I

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->flip:I

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->flip:I

    .line 190
    :cond_14
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->flip:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_15

    const/4 v1, 0x3

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    const/4 v1, 0x0

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    :cond_15
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 193
    :cond_16
    const/4 v1, 0x3

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    if-ne v3, v1, :cond_1d

    .line 194
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    if-ne v1, v10, :cond_17

    iput v10, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    const/4 v1, 0x0

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    const/4 v1, 0x0

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    move-object v4, v1

    goto/16 :goto_0

    .line 195
    :cond_17
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seeds:[[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-object v1, v1, v3

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->seedIndex:I

    aget-object v1, v1, v3

    .line 196
    if-nez v1, :cond_18

    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/PortraitMatcher$Search;->nextSeed()V

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 197
    :cond_18
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    const-wide v7, 0x3fa3333333333333L    # 0.0375

    const-wide/high16 v9, 0x401e000000000000L    # 7.5

    if-nez v3, :cond_19

    .line 198
    new-instance v3, Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-wide v11, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->angle:D

    iget v13, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    int-to-double v13, v13

    mul-double/2addr v13, v9

    add-double v20, v11, v13

    iget-wide v11, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->scale:D

    iget v13, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    int-to-double v13, v13

    mul-double/2addr v13, v7

    add-double v22, v11, v13

    iget-boolean v11, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->mirror:Z

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move/from16 v24, v11

    invoke-direct/range {v18 .. v24}, Lkr/cq/common/quiz/PortraitMatcher$Transform;-><init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;DDZ)V

    iput-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    .line 199
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v3, v3, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minX:I

    rsub-int/lit8 v3, v3, 0x65

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-wide v11, v4, v11

    double-to-int v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->x:I

    const/4 v11, 0x2

    sub-int/2addr v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    .line 200
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v3, v3, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxX:I

    rsub-int v3, v3, 0x293

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->edges:[D

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    add-int/2addr v11, v2

    aget-wide v11, v4, v11

    double-to-int v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v4, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->x:I

    const/4 v11, 0x2

    add-int/2addr v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->right:I

    .line 201
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v3, v3, Lkr/cq/common/quiz/PortraitMatcher$Transform;->minY:I

    rsub-int/lit8 v3, v3, 0x71

    const/16 v4, 0x8d

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->y:I

    sub-int/2addr v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->top:I

    .line 202
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v3, v3, Lkr/cq/common/quiz/PortraitMatcher$Transform;->maxY:I

    rsub-int v3, v3, 0xcb

    const/16 v4, 0xb3

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v4, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->y:I

    add-int/2addr v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bottom:I

    .line 203
    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->top:I

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    .line 205
    :cond_19
    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bottom:I

    if-gt v3, v4, :cond_1c

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->right:I

    if-gt v3, v4, :cond_1c

    .line 206
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->pixelsByChannel:[[I

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-object v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget v12, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v13, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    add-int/lit8 v13, v13, -0x71

    mul-int/lit16 v13, v13, 0x300

    add-int/2addr v12, v13

    invoke-static {v3, v4, v11, v12}, Lkr/cq/common/quiz/PortraitMatcher;->access$600([[ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;I)[D

    move-result-object v3

    .line 207
    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->full:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    invoke-static {v3, v4}, Lkr/cq/common/quiz/PortraitMatcher;->access$700([DLkr/cq/common/quiz/PortraitMatcher$Samples;)D

    move-result-wide v19

    .line 208
    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-wide v11, v4, v11

    cmpl-double v4, v19, v11

    if-lez v4, :cond_1a

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aput-wide v19, v4, v11

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->finalChannels:[[D

    iget v11, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aput-object v3, v4, v11

    .line 209
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bestPoses:[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iget v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    new-instance v11, Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iget v12, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v13, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    iget-wide v14, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->angle:D

    iget v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    int-to-double v7, v2

    mul-double/2addr v7, v9

    add-double v23, v14, v7

    iget-wide v7, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->scale:D

    iget v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    int-to-double v9, v2

    const-wide v14, 0x3fa3333333333333L    # 0.0375

    mul-double/2addr v9, v14

    add-double v25, v7, v9

    iget-boolean v1, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->mirror:Z

    move-object/from16 v18, v11

    move/from16 v21, v12

    move/from16 v22, v13

    move/from16 v27, v1

    invoke-direct/range {v18 .. v27}, Lkr/cq/common/quiz/PortraitMatcher$Seed;-><init>(DIIDDZ)V

    aput-object v11, v3, v4

    .line 210
    :cond_1a
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->right:I

    if-le v1, v3, :cond_1b

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->left:I

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->x:I

    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->y:I

    .line 211
    :cond_1b
    goto/16 :goto_8

    .line 212
    :cond_1c
    const/4 v1, 0x0

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->transform:Lkr/cq/common/quiz/PortraitMatcher$Transform;

    .line 213
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    if-le v1, v2, :cond_25

    const/4 v1, -0x1

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->ds:I

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    add-int/2addr v3, v2

    iput v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    if-le v3, v2, :cond_25

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->da:I

    invoke-direct/range {p0 .. p0}, Lkr/cq/common/quiz/PortraitMatcher$Search;->nextSeed()V

    goto/16 :goto_8

    .line 215
    :cond_1d
    const/4 v1, 0x0

    iget v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->phase:I

    if-ne v2, v10, :cond_25

    .line 216
    iget v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    if-ge v2, v10, :cond_1f

    .line 217
    iget-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->bestPoses:[Lkr/cq/common/quiz/PortraitMatcher$Seed;

    iget v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-object v1, v1, v2

    .line 218
    if-eqz v1, :cond_1e

    .line 219
    new-instance v2, Lkr/cq/common/quiz/PortraitMatcher$Transform;

    iget-object v8, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawFull:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget-wide v9, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->angle:D

    iget-wide v11, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->scale:D

    iget-boolean v13, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->mirror:Z

    move-object v7, v2

    invoke-direct/range {v7 .. v13}, Lkr/cq/common/quiz/PortraitMatcher$Transform;-><init>(Lkr/cq/common/quiz/PortraitMatcher$Samples;DDZ)V

    .line 220
    iget-object v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawPixelsByChannel:[[I

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawFull:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    iget v7, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->x:I

    iget v1, v1, Lkr/cq/common/quiz/PortraitMatcher$Seed;->y:I

    add-int/lit8 v1, v1, -0x71

    mul-int/lit16 v1, v1, 0x300

    add-int/2addr v7, v1

    invoke-static {v3, v4, v2, v7}, Lkr/cq/common/quiz/PortraitMatcher;->access$600([[ILkr/cq/common/quiz/PortraitMatcher$Samples;Lkr/cq/common/quiz/PortraitMatcher$Transform;I)[D

    move-result-object v1

    .line 221
    iget-object v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->rawFull:Lkr/cq/common/quiz/PortraitMatcher$Samples;

    invoke-static {v1, v2}, Lkr/cq/common/quiz/PortraitMatcher;->access$700([DLkr/cq/common/quiz/PortraitMatcher$Samples;)D

    move-result-wide v2

    .line 222
    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aget-wide v7, v4, v7

    cmpl-double v4, v2, v7

    if-lez v4, :cond_1e

    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    iget v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aput-wide v2, v4, v7

    iget-object v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->finalChannels:[[D

    iget v3, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    aput-object v1, v2, v3

    .line 224
    :cond_1e
    iget v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->candidate:I

    .line 225
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 226
    :cond_1f
    const/4 v2, 0x1

    move v3, v1

    move v4, v2

    :goto_5
    if-ge v4, v10, :cond_21

    iget-object v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    aget-wide v5, v5, v4

    iget-object v7, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    aget-wide v7, v7, v3

    cmpl-double v5, v5, v7

    if-lez v5, :cond_20

    move v3, v4

    :cond_20
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 227
    :cond_21
    iget-object v4, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    aget-wide v4, v4, v3

    const-wide v6, 0x3fe199999999999aL    # 0.55

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_22

    move v4, v2

    goto :goto_6

    :cond_22
    move v4, v1

    .line 228
    :goto_6
    nop

    :goto_7
    if-ge v2, v10, :cond_24

    iget-object v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->finalChannels:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_23

    iget-object v5, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->finalChannels:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v2

    const-wide v7, -0x4036666666666666L    # -0.2

    cmpg-double v5, v5, v7

    if-gtz v5, :cond_23

    .line 229
    move v4, v1

    .line 228
    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 230
    :cond_24
    new-instance v1, Lkr/cq/common/quiz/PortraitMatcher$Result;

    iget-object v2, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->best:[D

    invoke-direct {v1, v2, v4}, Lkr/cq/common/quiz/PortraitMatcher$Result;-><init>([DZ)V

    iput-object v1, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    iget-object v0, v0, Lkr/cq/common/quiz/PortraitMatcher$Search;->result:Lkr/cq/common/quiz/PortraitMatcher$Result;

    return-object v0

    .line 215
    :cond_25
    :goto_8
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 234
    :cond_26
    const/4 v0, 0x0

    return-object v0
.end method
