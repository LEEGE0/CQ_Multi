.class final Lcom/cq/popo/ShopAvailabilityAdapter$Variant;
.super Ljava/lang/Object;
.source "ShopAvailabilityAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopAvailabilityAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Variant"
.end annotation


# instance fields
.field final anchor:[I

.field final buckets:[I

.field final height:I

.field final ink:[Z

.field final width:I

.field final xs:[I

.field final ys:[I


# direct methods
.method constructor <init>(II)V
    .locals 17

    .line 122
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput v1, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->width:I

    iput v2, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->height:I

    .line 124
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 125
    const/4 v9, 0x0

    :goto_0
    if-ge v9, v2, :cond_4

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v1, :cond_3

    .line 126
    int-to-float v12, v11

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v12, v13

    const/high16 v14, 0x42d20000    # 105.0f

    mul-float/2addr v12, v14

    int-to-float v14, v1

    div-float/2addr v12, v14

    float-to-int v12, v12

    const/16 v14, 0x68

    invoke-static {v14, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    int-to-float v15, v9

    add-float/2addr v15, v13

    const/high16 v13, 0x41c00000    # 24.0f

    mul-float/2addr v15, v13

    int-to-float v13, v2

    div-float/2addr v15, v13

    float-to-int v13, v15

    const/16 v15, 0x17

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {}, Lcom/cq/popo/ShopAvailabilityAdapter;->access$000()[Ljava/lang/String;

    move-result-object v16

    aget-object v8, v16, v13

    invoke-virtual {v8, v12}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v10, 0x20

    if-ne v8, v10, :cond_0

    goto/16 :goto_3

    .line 127
    :cond_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v3, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v4, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    mul-int/lit8 v15, v11, 0x5

    div-int/2addr v15, v1

    const/4 v14, 0x4

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v14, 0x23

    if-ne v8, v14, :cond_1

    const/4 v14, 0x1

    goto :goto_2

    :cond_1
    const/4 v14, 0x0

    :goto_2
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    if-lez v12, :cond_2

    if-lez v13, :cond_2

    const/16 v14, 0x68

    if-ge v12, v14, :cond_2

    const/16 v14, 0x17

    if-ge v13, v14, :cond_2

    invoke-static {}, Lcom/cq/popo/ShopAvailabilityAdapter;->access$000()[Ljava/lang/String;

    move-result-object v14

    aget-object v14, v14, v13

    add-int/lit8 v15, v12, -0x1

    invoke-virtual {v14, v15}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v14, v8, :cond_2

    invoke-static {}, Lcom/cq/popo/ShopAvailabilityAdapter;->access$000()[Ljava/lang/String;

    move-result-object v14

    aget-object v14, v14, v13

    add-int/lit8 v15, v12, 0x1

    invoke-virtual {v14, v15}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v14, v8, :cond_2

    invoke-static {}, Lcom/cq/popo/ShopAvailabilityAdapter;->access$000()[Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v15, v13, -0x1

    aget-object v14, v14, v15

    invoke-virtual {v14, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v14, v8, :cond_2

    invoke-static {}, Lcom/cq/popo/ShopAvailabilityAdapter;->access$000()[Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    aget-object v13, v14, v13

    invoke-virtual {v13, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-ne v12, v8, :cond_2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    :cond_2
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 131
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->xs:[I

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ys:[I

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->buckets:[I

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Z

    iput-object v1, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ink:[Z

    .line 132
    const/4 v1, 0x0

    :goto_4
    iget-object v2, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->xs:[I

    array-length v2, v2

    if-ge v1, v2, :cond_5

    iget-object v2, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->xs:[I

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v2, v1

    iget-object v2, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ys:[I

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v2, v1

    iget-object v2, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->buckets:[I

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v2, v1

    iget-object v2, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ink:[Z

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    aput-boolean v8, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 135
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->ink:[Z

    aget-boolean v5, v5, v4

    if-eqz v5, :cond_6

    move-object v5, v1

    goto :goto_6

    :cond_6
    move-object v5, v2

    :goto_6
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 136
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x6

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/lit8 v4, v3, 0x2

    new-array v4, v4, [I

    iput-object v4, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->anchor:[I

    const/4 v8, 0x0

    :goto_7
    if-ge v8, v3, :cond_8

    iget-object v4, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->anchor:[I

    mul-int/lit8 v5, v8, 0x2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    mul-int/2addr v6, v8

    div-int/2addr v6, v3

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v4, v5

    iget-object v4, v0, Lcom/cq/popo/ShopAvailabilityAdapter$Variant;->anchor:[I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    mul-int/2addr v7, v8

    div-int/2addr v7, v3

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v4, v5

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 137
    :cond_8
    return-void
.end method
