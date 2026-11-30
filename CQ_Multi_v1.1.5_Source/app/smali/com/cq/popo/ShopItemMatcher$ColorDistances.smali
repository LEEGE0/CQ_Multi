.class final Lcom/cq/popo/ShopItemMatcher$ColorDistances;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopItemMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ColorDistances"
.end annotation


# instance fields
.field final left:I

.field final top:I

.field final values:[S

.field final width:I


# direct methods
.method constructor <init>(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/ShopItemMatcher$Pattern;IIII)V
    .locals 16

    .line 255
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 256
    iput v3, v0, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->left:I

    iput v4, v0, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->top:I

    iput v5, v0, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->width:I

    mul-int v7, v5, v6

    .line 258
    iget-object v8, v2, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    array-length v8, v8

    mul-int/2addr v8, v7

    new-array v8, v8, [S

    iput-object v8, v0, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->values:[S

    .line 259
    const/4 v9, 0x0

    :goto_0
    iget-object v10, v2, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    array-length v10, v10

    if-ge v9, v10, :cond_2

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v6, :cond_1

    const/4 v11, 0x0

    :goto_2
    if-ge v11, v5, :cond_0

    .line 260
    iget-object v12, v0, Lcom/cq/popo/ShopItemMatcher$ColorDistances;->values:[S

    mul-int v13, v9, v7

    mul-int v14, v10, v5

    add-int/2addr v13, v14

    add-int/2addr v13, v11

    iget-object v14, v1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v15, v4, v10

    iget v8, v1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v15, v8

    add-int/2addr v15, v3

    add-int/2addr v15, v11

    aget v8, v14, v15

    iget-object v14, v2, Lcom/cq/popo/ShopItemMatcher$Pattern;->centers:[I

    aget v14, v14, v9

    invoke-static {v8, v14}, Lcom/cq/popo/ShopItemMatcher;->access$300(II)I

    move-result v8

    int-to-short v8, v8

    aput-short v8, v12, v13

    .line 259
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 261
    :cond_2
    return-void
.end method
