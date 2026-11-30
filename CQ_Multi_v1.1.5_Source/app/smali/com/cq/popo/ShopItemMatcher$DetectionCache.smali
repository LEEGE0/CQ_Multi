.class final Lcom/cq/popo/ShopItemMatcher$DetectionCache;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopItemMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DetectionCache"
.end annotation


# instance fields
.field final bottom:I

.field final detections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Detection;",
            ">;"
        }
    .end annotation
.end field

.field final height:I

.field final left:I

.field final pixels:[I

.field final right:I

.field final screen:Lcom/cq/popo/core/Observation$Screen;

.field final top:I

.field final width:I


# direct methods
.method constructor <init>(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Screen;IIIILjava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/core/RgbImage;",
            "Lcom/cq/popo/core/Observation$Screen;",
            "IIII",
            "Ljava/util/List<",
            "Lcom/cq/popo/ShopItemMatcher$Detection;",
            ">;)V"
        }
    .end annotation

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput-object p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->screen:Lcom/cq/popo/core/Observation$Screen;

    iget p2, p1, Lcom/cq/popo/core/RgbImage;->width:I

    iput p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->width:I

    iget p2, p1, Lcom/cq/popo/core/RgbImage;->height:I

    iput p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->height:I

    iput p3, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->left:I

    iput p4, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->top:I

    iput p5, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->right:I

    iput p6, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->bottom:I

    .line 143
    sub-int/2addr p5, p3

    sub-int p2, p6, p4

    mul-int/2addr p2, p5

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->pixels:[I

    .line 144
    move p2, p4

    :goto_0
    if-ge p2, p6, :cond_0

    iget-object v0, p1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v1, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->width:I

    mul-int/2addr v1, p2

    add-int/2addr v1, p3

    iget-object v2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->pixels:[I

    sub-int v3, p2, p4

    mul-int/2addr v3, p5

    invoke-static {v0, v1, v2, v3, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 145
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->detections:Ljava/util/List;

    .line 146
    return-void
.end method


# virtual methods
.method matches(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation$Screen;IIII)Z
    .locals 5

    .line 148
    iget-object v0, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->screen:Lcom/cq/popo/core/Observation$Screen;

    const/4 v1, 0x0

    if-ne v0, p2, :cond_4

    iget p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->width:I

    iget v0, p1, Lcom/cq/popo/core/RgbImage;->width:I

    if-ne p2, v0, :cond_4

    iget p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->height:I

    iget v0, p1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ne p2, v0, :cond_4

    iget p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->left:I

    if-ne p2, p3, :cond_4

    iget p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->top:I

    if-ne p2, p4, :cond_4

    iget p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->right:I

    if-ne p2, p5, :cond_4

    iget p2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->bottom:I

    if-eq p2, p6, :cond_0

    goto :goto_2

    .line 149
    :cond_0
    move p2, v1

    :goto_0
    if-ge p4, p6, :cond_3

    move v0, p3

    :goto_1
    if-ge v0, p5, :cond_2

    iget-object v2, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->pixels:[I

    add-int/lit8 v3, p2, 0x1

    aget p2, v2, p2

    iget-object v2, p1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v4, p0, Lcom/cq/popo/ShopItemMatcher$DetectionCache;->width:I

    mul-int/2addr v4, p4

    add-int/2addr v4, v0

    aget v2, v2, v4

    if-eq p2, v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    move p2, v3

    goto :goto_1

    :cond_2
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 150
    :cond_3
    const/4 p1, 0x1

    return p1

    .line 148
    :cond_4
    :goto_2
    return v1
.end method
