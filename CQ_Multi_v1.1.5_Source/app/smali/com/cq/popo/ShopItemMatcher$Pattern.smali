.class final Lcom/cq/popo/ShopItemMatcher$Pattern;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopItemMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pattern"
.end annotation


# instance fields
.field final centers:[I

.field final image:Lcom/cq/popo/core/RgbImage;

.field final mask:[Z

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/cq/popo/core/RgbImage;)V
    .locals 8

    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    iput-object p1, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->image:Lcom/cq/popo/core/RgbImage;

    iget-object v0, p2, Lcom/cq/popo/core/RgbImage;->pixels:[I

    array-length v0, v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 242
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    array-length v3, v3

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    iget-object v4, p2, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v4, v4, v2

    invoke-static {p1, v4}, Lcom/cq/popo/ShopItemMatcher;->access$200(Ljava/lang/String;I)Z

    move-result v4

    aput-boolean v4, v3, v2

    iget-object v3, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->mask:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_0

    iget-object v3, p2, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v3, v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 243
    :cond_1
    const/16 p1, 0x10

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    iget-object p1, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    array-length p1, p1

    if-nez p1, :cond_2

    return-void

    .line 244
    :cond_2
    iget-object p1, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aput p2, p1, v1

    .line 246
    const/4 p1, 0x1

    :goto_1
    iget-object p2, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    array-length p2, p2

    if-ge p1, p2, :cond_6

    .line 247
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 248
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, -0x1

    :cond_3
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x3e7

    move v6, v1

    :goto_3
    if-ge v6, p1, :cond_4

    iget-object v7, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    aget v7, v7, v6

    invoke-static {v4, v7}, Lcom/cq/popo/ShopItemMatcher;->access$300(II)I

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_4
    if-le v5, v3, :cond_3

    move p2, v4

    move v3, v5

    goto :goto_2

    .line 249
    :cond_5
    iget-object v2, p0, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    aput p2, v2, p1

    .line 246
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 251
    :cond_6
    return-void
.end method
