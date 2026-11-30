.class final Lcom/cq/popo/ShopItemMatcher$FrameStats;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopItemMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrameStats"
.end annotation


# instance fields
.field final left:I

.field final squares:[J

.field final stride:I

.field final sums:[I

.field final top:I


# direct methods
.method constructor <init>(Lcom/cq/popo/core/RgbImage;IIII)V
    .locals 9

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput p2, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->left:I

    iput p3, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->top:I

    sub-int/2addr p4, p2

    const/4 v0, 0x1

    add-int/2addr p4, v0

    iput p4, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    sub-int/2addr p5, p3

    add-int/2addr p5, v0

    iget p4, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    mul-int/2addr p4, p5

    new-array p4, p4, [I

    iput-object p4, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    iget p4, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    mul-int/2addr p4, p5

    new-array p4, p4, [J

    iput-object p4, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    .line 220
    move p4, v0

    :goto_0
    if-ge p4, p5, :cond_1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move v4, v0

    :goto_1
    iget v5, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    if-ge v4, v5, :cond_0

    .line 221
    iget-object v5, p1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v6, p3, p4

    sub-int/2addr v6, v0

    iget v7, p1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v6, p2

    add-int/2addr v6, v4

    sub-int/2addr v6, v0

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/popo/ShopItemMatcher;->access$100(I)I

    move-result v5

    add-int/2addr v1, v5

    int-to-long v5, v5

    mul-long/2addr v5, v5

    add-long/2addr v2, v5

    iget v5, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    mul-int/2addr v5, p4

    add-int/2addr v5, v4

    iget-object v6, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    iget-object v7, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    iget v8, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    sub-int v8, v5, v8

    aget v7, v7, v8

    add-int/2addr v7, v1

    aput v7, v6, v5

    iget-object v6, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    iget-object v7, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    iget v8, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    sub-int v8, v5, v8

    aget-wide v7, v7, v8

    add-long/2addr v7, v2

    aput-wide v7, v6, v5

    .line 220
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 223
    :cond_1
    return-void
.end method


# virtual methods
.method uniform(IIII)Z
    .locals 8

    .line 225
    iget v0, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->top:I

    sub-int/2addr p2, v0

    iget v0, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    mul-int/2addr p2, v0

    add-int/2addr p2, p1

    iget p1, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->left:I

    sub-int/2addr p2, p1

    add-int p1, p2, p3

    iget v0, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->stride:I

    mul-int/2addr v0, p4

    add-int/2addr v0, p2

    add-int v1, v0, p3

    .line 226
    iget-object v2, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    aget v2, v2, v1

    iget-object v3, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    aget v3, v3, p1

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    aget v3, v3, v0

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->sums:[I

    aget v3, v3, p2

    add-int/2addr v2, v3

    int-to-long v2, v2

    iget-object v4, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    aget-wide v4, v4, v1

    iget-object v1, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    aget-wide v6, v1, p1

    sub-long/2addr v4, v6

    iget-object p1, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    aget-wide v0, p1, v0

    sub-long/2addr v4, v0

    iget-object p1, p0, Lcom/cq/popo/ShopItemMatcher$FrameStats;->squares:[J

    aget-wide p1, p1, p2

    add-long/2addr v4, p1

    int-to-long p1, p3

    int-to-long p3, p4

    mul-long/2addr p1, p3

    .line 227
    mul-long/2addr v4, p1

    mul-long/2addr v2, v2

    cmp-long p1, v4, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
