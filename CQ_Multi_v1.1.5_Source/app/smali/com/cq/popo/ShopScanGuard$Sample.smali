.class final Lcom/cq/popo/ShopScanGuard$Sample;
.super Ljava/lang/Object;
.source "ShopScanGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopScanGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sample"
.end annotation


# static fields
.field static final BANDS:I = 0x4

.field static final COLS:I = 0x80

.field static final MAX_SHIFT:I = 0x30

.field static final ROWS:I = 0x20


# instance fields
.field final bands:[[F

.field final height:I

.field final width:I


# direct methods
.method constructor <init>([[FII)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard$Sample;->bands:[[F

    iput p2, p0, Lcom/cq/popo/ShopScanGuard$Sample;->width:I

    iput p3, p0, Lcom/cq/popo/ShopScanGuard$Sample;->height:I

    return-void
.end method


# virtual methods
.method compatible(Lcom/cq/popo/ShopScanGuard$Sample;)Z
    .locals 2

    .line 46
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/cq/popo/ShopScanGuard$Sample;->width:I

    iget v1, p0, Lcom/cq/popo/ShopScanGuard$Sample;->width:I

    if-ne v0, v1, :cond_0

    iget p1, p1, Lcom/cq/popo/ShopScanGuard$Sample;->height:I

    iget v0, p0, Lcom/cq/popo/ShopScanGuard$Sample;->height:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method error(Lcom/cq/popo/ShopScanGuard$Sample;I)D
    .locals 8

    .line 49
    nop

    .line 50
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x4

    if-ge v3, v5, :cond_3

    move v5, v2

    :goto_1
    const/16 v6, 0x80

    if-ge v5, v6, :cond_2

    .line 51
    add-int v7, v5, p2

    if-ltz v7, :cond_1

    if-lt v7, v6, :cond_0

    goto :goto_2

    .line 52
    :cond_0
    iget-object v6, p0, Lcom/cq/popo/ShopScanGuard$Sample;->bands:[[F

    aget-object v6, v6, v3

    aget v6, v6, v7

    iget-object v7, p1, Lcom/cq/popo/ShopScanGuard$Sample;->bands:[[F

    aget-object v7, v7, v3

    aget v7, v7, v5

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    float-to-double v6, v6

    add-double/2addr v0, v6

    add-int/lit8 v4, v4, 0x1

    .line 50
    :cond_1
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 54
    :cond_3
    if-nez v4, :cond_4

    const-wide p1, 0x406fe00000000000L    # 255.0

    goto :goto_3

    :cond_4
    int-to-double p1, v4

    div-double p1, v0, p1

    :goto_3
    return-wide p1
.end method

.method stationary(Lcom/cq/popo/ShopScanGuard$Sample;)Z
    .locals 11

    .line 58
    invoke-virtual {p0, p1}, Lcom/cq/popo/ShopScanGuard$Sample;->compatible(Lcom/cq/popo/ShopScanGuard$Sample;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 59
    :cond_0
    invoke-virtual {p0, p1, v1}, Lcom/cq/popo/ShopScanGuard$Sample;->error(Lcom/cq/popo/ShopScanGuard$Sample;I)D

    move-result-wide v2

    .line 60
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    cmpg-double v0, v2, v4

    const/4 v4, 0x1

    if-gtz v0, :cond_1

    return v4

    .line 61
    :cond_1
    nop

    .line 62
    const-wide v5, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v0, 0x2

    :goto_0
    const/16 v7, 0x30

    if-gt v0, v7, :cond_2

    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/ShopScanGuard$Sample;->error(Lcom/cq/popo/ShopScanGuard$Sample;I)D

    move-result-wide v7

    neg-int v9, v0

    invoke-virtual {p0, p1, v9}, Lcom/cq/popo/ShopScanGuard$Sample;->error(Lcom/cq/popo/ShopScanGuard$Sample;I)D

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 67
    :cond_2
    const-wide/high16 v7, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v2, v7

    cmpl-double p1, v5, v2

    if-ltz p1, :cond_3

    move v1, v4

    :cond_3
    return v1
.end method
