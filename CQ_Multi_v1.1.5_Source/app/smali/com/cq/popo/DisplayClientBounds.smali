.class public final Lcom/cq/popo/DisplayClientBounds;
.super Ljava/lang/Object;
.source "DisplayClientBounds.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/DisplayClientBounds$Bar;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Ljava/util/List;)Landroid/graphics/Rect;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "Ljava/util/List<",
            "Lcom/cq/popo/DisplayClientBounds$Bar;",
            ">;)",
            "Landroid/graphics/Rect;"
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Lcom/cq/popo/PaneGeometry;->applicationBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 28
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_b

    if-nez p3, :cond_0

    goto/16 :goto_5

    .line 31
    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/4 v0, 0x4

    if-ge p2, v0, :cond_a

    .line 32
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 33
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/DisplayClientBounds$Bar;

    .line 34
    if-eqz v2, :cond_1

    invoke-static {v2}, Lcom/cq/popo/DisplayClientBounds$Bar;->access$000(Lcom/cq/popo/DisplayClientBounds$Bar;)I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    invoke-static {v2}, Lcom/cq/popo/DisplayClientBounds$Bar;->access$100(Lcom/cq/popo/DisplayClientBounds$Bar;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 35
    :cond_2
    invoke-static {v2}, Lcom/cq/popo/DisplayClientBounds$Bar;->access$100(Lcom/cq/popo/DisplayClientBounds$Bar;)Landroid/graphics/Rect;

    move-result-object v3

    .line 36
    const-string v4, "StatusBar"

    invoke-static {v2}, Lcom/cq/popo/DisplayClientBounds$Bar;->access$200(Lcom/cq/popo/DisplayClientBounds$Bar;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v2}, Lcom/cq/popo/DisplayClientBounds$Bar;->access$200(Lcom/cq/popo/DisplayClientBounds$Bar;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/cq/popo/DisplayClientBounds;->navigationTitle(Ljava/lang/String;)Z

    move-result v2

    .line 37
    if-nez v4, :cond_3

    if-nez v2, :cond_3

    goto :goto_1

    .line 38
    :cond_3
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 39
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-long v5, v5

    const-wide/16 v7, 0x4

    mul-long/2addr v5, v7

    int-to-long v9, v4

    cmp-long v4, v5, v9

    if-gez v4, :cond_5

    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v5, p1, Landroid/graphics/Rect;->left:I

    if-gt v4, v5, :cond_5

    iget v4, v3, Landroid/graphics/Rect;->right:I

    iget v5, p1, Landroid/graphics/Rect;->right:I

    if-lt v4, v5, :cond_5

    .line 40
    iget v4, v3, Landroid/graphics/Rect;->top:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    if-gt v4, v5, :cond_4

    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    if-le v4, v5, :cond_4

    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    if-ge v4, v5, :cond_4

    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    iput v4, p1, Landroid/graphics/Rect;->top:I

    goto :goto_2

    .line 41
    :cond_4
    if-eqz v2, :cond_5

    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    if-lt v4, v5, :cond_5

    iget v4, v3, Landroid/graphics/Rect;->top:I

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    if-ge v4, v5, :cond_5

    iget v4, v3, Landroid/graphics/Rect;->top:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    if-le v4, v5, :cond_5

    iget v4, v3, Landroid/graphics/Rect;->top:I

    iput v4, p1, Landroid/graphics/Rect;->bottom:I

    .line 43
    :cond_5
    :goto_2
    if-eqz v2, :cond_7

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-long v4, v2

    mul-long/2addr v4, v7

    cmp-long v2, v4, v9

    if-gez v2, :cond_7

    iget v2, v3, Landroid/graphics/Rect;->top:I

    iget v4, p1, Landroid/graphics/Rect;->top:I

    if-gt v2, v4, :cond_7

    iget v2, v3, Landroid/graphics/Rect;->bottom:I

    iget v4, p1, Landroid/graphics/Rect;->bottom:I

    if-lt v2, v4, :cond_7

    .line 44
    iget v2, v3, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Rect;->left:I

    if-gt v2, v4, :cond_6

    iget v2, v3, Landroid/graphics/Rect;->right:I

    iget v4, p1, Landroid/graphics/Rect;->left:I

    if-le v2, v4, :cond_6

    iget v2, v3, Landroid/graphics/Rect;->right:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    if-ge v2, v4, :cond_6

    iget v2, v3, Landroid/graphics/Rect;->right:I

    iput v2, p1, Landroid/graphics/Rect;->left:I

    goto :goto_3

    .line 45
    :cond_6
    iget v2, v3, Landroid/graphics/Rect;->right:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    if-lt v2, v4, :cond_7

    iget v2, v3, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    if-ge v2, v4, :cond_7

    iget v2, v3, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Rect;->left:I

    if-le v2, v4, :cond_7

    iget v2, v3, Landroid/graphics/Rect;->left:I

    iput v2, p1, Landroid/graphics/Rect;->right:I

    .line 47
    :cond_7
    :goto_3
    goto/16 :goto_1

    .line 48
    :cond_8
    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_4

    .line 31
    :cond_9
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_0

    .line 50
    :cond_a
    :goto_4
    return-object p1

    .line 28
    :cond_b
    :goto_5
    return-object p1
.end method

.method private static navigationTitle(Ljava/lang/String;)Z
    .locals 4

    .line 53
    const-string v0, "NavigationBar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 54
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x30

    if-lt v1, v3, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x39

    if-le v1, v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v2

    .line 55
    :cond_3
    const/4 p0, 0x1

    return p0
.end method
