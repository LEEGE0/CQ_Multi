.class final Lcom/cq/popo/ShopScrollGuard$Sample;
.super Ljava/lang/Object;
.source "ShopScrollGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopScrollGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sample"
.end annotation


# static fields
.field static final COLS:I = 0xa0

.field static final ROWS:I = 0x30


# instance fields
.field final gray:[I

.field final height:I

.field final offset:F

.field final width:I


# direct methods
.method constructor <init>([IIIF)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->gray:[I

    iput p2, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->width:I

    iput p3, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->height:I

    iput p4, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->offset:F

    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/ShopScrollGuard$Sample;Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Lcom/cq/popo/ShopScrollGuard$Sample;->displacement(Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I

    move-result p0

    return p0
.end method

.method private displacement(Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I
    .locals 10

    .line 50
    invoke-virtual {p0, p1}, Lcom/cq/popo/ShopScrollGuard$Sample;->compatible(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0, p1}, Lcom/cq/popo/ShopScrollGuard$Sample;->stable(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 53
    :cond_0
    if-eqz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    .line 54
    :goto_0
    nop

    :goto_1
    const/16 v0, 0x64

    if-gt p3, v0, :cond_5

    .line 55
    mul-int v0, p3, p2

    .line 56
    move v2, v1

    move v3, v2

    :goto_2
    const/4 v4, 0x4

    if-ge v2, v4, :cond_3

    .line 57
    invoke-virtual {p0, p1, v1, v2}, Lcom/cq/popo/ShopScrollGuard$Sample;->error(Lcom/cq/popo/ShopScrollGuard$Sample;II)D

    move-result-wide v4

    invoke-virtual {p0, p1, v0, v2}, Lcom/cq/popo/ShopScrollGuard$Sample;->error(Lcom/cq/popo/ShopScrollGuard$Sample;II)D

    move-result-wide v6

    .line 58
    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    cmpl-double v8, v4, v8

    if-lez v8, :cond_2

    const-wide/high16 v8, 0x402c000000000000L    # 14.0

    cmpg-double v8, v6, v8

    if-gez v8, :cond_2

    const-wide v8, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v4, v8

    cmpg-double v4, v6, v4

    if-gez v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    .line 56
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 60
    :cond_3
    const/4 v0, 0x3

    if-lt v3, v0, :cond_4

    return p3

    .line 54
    :cond_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 62
    :cond_5
    return v1

    .line 50
    :cond_6
    :goto_3
    return v1
.end method


# virtual methods
.method compatible(Lcom/cq/popo/ShopScrollGuard$Sample;)Z
    .locals 2

    .line 33
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->width:I

    iget v1, p1, Lcom/cq/popo/ShopScrollGuard$Sample;->width:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->height:I

    iget v1, p1, Lcom/cq/popo/ShopScrollGuard$Sample;->height:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->offset:F

    iget p1, p1, Lcom/cq/popo/ShopScrollGuard$Sample;->offset:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method error(Lcom/cq/popo/ShopScrollGuard$Sample;II)D
    .locals 9

    .line 35
    nop

    .line 37
    mul-int/lit8 v0, p3, 0x30

    div-int/lit8 v0, v0, 0x4

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, p3, 0x1

    mul-int/lit8 v4, v4, 0x30

    div-int/lit8 v4, v4, 0x4

    if-ge v0, v4, :cond_3

    const/4 v4, 0x6

    move v5, v4

    :goto_1
    const/16 v6, 0x9a

    if-ge v5, v6, :cond_2

    .line 38
    add-int v7, v5, p2

    if-lt v7, v4, :cond_1

    if-lt v7, v6, :cond_0

    goto :goto_2

    .line 39
    :cond_0
    iget-object v6, p0, Lcom/cq/popo/ShopScrollGuard$Sample;->gray:[I

    mul-int/lit16 v8, v0, 0xa0

    add-int/2addr v7, v8

    aget v6, v6, v7

    iget-object v7, p1, Lcom/cq/popo/ShopScrollGuard$Sample;->gray:[I

    add-int/2addr v8, v5

    aget v7, v7, v8

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v1, v6

    add-int/lit8 v3, v3, 0x1

    .line 37
    :cond_1
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 41
    :cond_3
    if-nez v3, :cond_4

    const-wide p1, 0x406fe00000000000L    # 255.0

    goto :goto_3

    :cond_4
    long-to-double p1, v1

    int-to-double v0, v3

    div-double/2addr p1, v0

    :goto_3
    return-wide p1
.end method

.method stable(Lcom/cq/popo/ShopScrollGuard$Sample;)Z
    .locals 6

    .line 44
    invoke-virtual {p0, p1}, Lcom/cq/popo/ShopScrollGuard$Sample;->compatible(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 45
    :cond_0
    move v0, v1

    :goto_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_2

    invoke-virtual {p0, p1, v1, v0}, Lcom/cq/popo/ShopScrollGuard$Sample;->error(Lcom/cq/popo/ShopScrollGuard$Sample;II)D

    move-result-wide v2

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 46
    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method translated(Lcom/cq/popo/ShopScrollGuard$Sample;Z)Z
    .locals 1

    .line 48
    const/4 v0, 0x3

    invoke-direct {p0, p1, p2, v0}, Lcom/cq/popo/ShopScrollGuard$Sample;->displacement(Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
