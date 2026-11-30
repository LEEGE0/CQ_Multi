.class final Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/PortraitMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HighpassRows"
.end annotation


# instance fields
.field channel:I

.field height:I

.field final input:[I

.field left:I

.field final out:[I

.field output:Z

.field region:I

.field row:I

.field stride:I

.field sum:[I

.field top:I

.field width:I


# direct methods
.method constructor <init>([I)V
    .locals 1

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 263
    const/16 v0, 0x65

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->left:I

    const/16 v0, 0x71

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->top:I

    const/16 v0, 0x22f

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->width:I

    const/16 v0, 0x5b

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->height:I

    const/16 v0, 0x230

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    .line 264
    const v0, 0xc940

    new-array v0, v0, [I

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    .line 266
    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->input:[I

    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->out:[I

    return-void
.end method


# virtual methods
.method step()Z
    .locals 12

    .line 268
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->channel:I

    mul-int/lit8 v0, v0, 0x8

    rsub-int/lit8 v0, v0, 0x10

    .line 269
    iget-boolean v1, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->output:Z

    const/16 v2, 0xff

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_0

    .line 270
    move v1, v3

    :goto_0
    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->width:I

    if-ge v1, v5, :cond_1

    .line 271
    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    add-int/2addr v5, v4

    iget v6, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    mul-int/2addr v5, v6

    add-int/2addr v5, v1

    add-int/2addr v5, v4

    .line 272
    iget-object v6, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget-object v7, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->input:[I

    iget v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->top:I

    iget v9, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    add-int/2addr v8, v9

    mul-int/lit16 v8, v8, 0x300

    iget v9, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->left:I

    add-int/2addr v8, v9

    add-int/2addr v8, v1

    aget v7, v7, v8

    ushr-int/2addr v7, v0

    and-int/2addr v7, v2

    iget-object v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    add-int/lit8 v9, v5, -0x1

    aget v8, v8, v9

    add-int/2addr v7, v8

    iget-object v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget v9, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    sub-int v9, v5, v9

    aget v8, v8, v9

    add-int/2addr v7, v8

    iget-object v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget v9, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    sub-int v9, v5, v9

    sub-int/2addr v9, v4

    aget v8, v8, v9

    sub-int/2addr v7, v8

    aput v7, v6, v5

    .line 270
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 275
    :cond_0
    iget v1, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    add-int/lit8 v1, v1, -0xa

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v5, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->height:I

    sub-int/2addr v5, v4

    iget v6, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    add-int/lit8 v6, v6, 0xa

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/2addr v5, v4

    .line 276
    move v6, v3

    :goto_1
    iget v7, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->width:I

    if-ge v6, v7, :cond_1

    .line 277
    add-int/lit8 v7, v6, -0xa

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->width:I

    sub-int/2addr v8, v4

    add-int/lit8 v9, v6, 0xa

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int/2addr v8, v4

    .line 278
    iget-object v9, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget v10, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    mul-int/2addr v10, v5

    add-int/2addr v10, v8

    aget v9, v9, v10

    iget-object v10, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget v11, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    mul-int/2addr v11, v1

    add-int/2addr v11, v8

    aget v10, v10, v11

    sub-int/2addr v9, v10

    iget-object v10, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget v11, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    mul-int/2addr v11, v5

    add-int/2addr v11, v7

    aget v10, v10, v11

    sub-int/2addr v9, v10

    iget-object v10, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    iget v11, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    mul-int/2addr v11, v1

    add-int/2addr v11, v7

    aget v10, v10, v11

    add-int/2addr v9, v10

    sub-int/2addr v8, v7

    sub-int v7, v5, v1

    mul-int/2addr v8, v7

    div-int/2addr v9, v8

    .line 279
    iget v7, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->top:I

    iget v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    add-int/2addr v7, v8

    mul-int/lit16 v7, v7, 0x300

    iget v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->left:I

    add-int/2addr v7, v8

    add-int/2addr v7, v6

    .line 280
    iget-object v8, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->input:[I

    aget v8, v8, v7

    ushr-int/2addr v8, v0

    and-int/2addr v8, v2

    sub-int/2addr v8, v9

    add-int/lit16 v8, v8, 0x80

    invoke-static {v2, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 281
    iget-object v9, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->out:[I

    iget-object v10, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->out:[I

    aget v10, v10, v7

    shl-int v11, v2, v0

    not-int v11, v11

    and-int/2addr v10, v11

    shl-int/2addr v8, v0

    or-int/2addr v8, v10

    aput v8, v9, v7

    .line 276
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 284
    :cond_1
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    add-int/2addr v0, v4

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    iget v1, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->height:I

    if-ne v0, v1, :cond_5

    .line 285
    iput v3, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->row:I

    .line 286
    iget-boolean v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->output:Z

    if-nez v0, :cond_2

    iput-boolean v4, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->output:Z

    goto :goto_2

    .line 288
    :cond_2
    iput-boolean v3, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->output:Z

    .line 289
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->channel:I

    add-int/2addr v0, v4

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->channel:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 290
    iput v3, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->channel:I

    .line 291
    iget v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->region:I

    add-int/2addr v0, v4

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->region:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    return v4

    .line 292
    :cond_3
    const/16 v0, 0x100

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->left:I

    const/16 v0, 0xfa

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->top:I

    const/16 v0, 0x5e

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->width:I

    const/16 v0, 0x5f

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->height:I

    iput v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->stride:I

    const/16 v0, 0x23a0

    new-array v0, v0, [I

    iput-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    goto :goto_2

    .line 293
    :cond_4
    iget-object v0, p0, Lkr/cq/common/quiz/PortraitMatcher$HighpassRows;->sum:[I

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([II)V

    .line 296
    :cond_5
    :goto_2
    return v3
.end method
