.class public final Lcom/cq/popo/ShopViewportAdapter;
.super Ljava/lang/Object;
.source "ShopViewportAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/ShopViewportAdapter$Result;
    }
.end annotation


# instance fields
.field private final items:Lcom/cq/popo/ShopItemMatcher;

.field private final probe:Lcom/cq/popo/core/Recognizer;


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lcom/cq/popo/core/Recognizer;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-direct {v0, v1}, Lcom/cq/popo/core/Recognizer;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/cq/popo/ShopViewportAdapter;->probe:Lcom/cq/popo/core/Recognizer;

    .line 17
    new-instance v0, Lcom/cq/popo/ShopItemMatcher;

    invoke-direct {v0, p1}, Lcom/cq/popo/ShopItemMatcher;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/cq/popo/ShopViewportAdapter;->items:Lcom/cq/popo/ShopItemMatcher;

    .line 18
    return-void
.end method


# virtual methods
.method public inspect(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/ShopViewportAdapter$Result;
    .locals 9

    .line 33
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    iget-object v2, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v2, v3, :cond_0

    .line 34
    new-instance v2, Lcom/cq/popo/ShopViewportAdapter$Result;

    iget-object v3, p0, Lcom/cq/popo/ShopViewportAdapter;->items:Lcom/cq/popo/ShopItemMatcher;

    invoke-virtual {v3, p1, p2}, Lcom/cq/popo/ShopItemMatcher;->refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    invoke-direct {v2, p1, v0, v1}, Lcom/cq/popo/ShopViewportAdapter$Result;-><init>(Lcom/cq/popo/core/Observation;FLcom/cq/popo/ShopViewportAdapter$1;)V

    return-object v2

    .line 35
    :cond_0
    if-eqz p2, :cond_5

    iget-object v2, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq v2, v3, :cond_1

    iget-object v2, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-eq v2, v3, :cond_1

    iget-object v2, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v3, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 40
    :cond_1
    iget v2, p1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v2, v2

    const/high16 v3, 0x42d20000    # 105.0f

    mul-float/2addr v2, v3

    const v3, 0x44924000    # 1170.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 41
    iget-object v3, p1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    array-length v3, v3

    new-array v3, v3, [I

    .line 42
    const/high16 v4, -0x1000000

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    .line 43
    const/4 v4, 0x0

    :goto_0
    iget v5, p1, Lcom/cq/popo/core/RgbImage;->height:I

    if-ge v4, v5, :cond_2

    .line 44
    iget-object v5, p1, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v6, p1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v6, v4

    iget v7, p1, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v7, v4

    add-int/2addr v7, v2

    iget v8, p1, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v8, v2

    invoke-static {v5, v6, v3, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 43
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 45
    :cond_2
    new-instance v4, Lcom/cq/popo/core/RgbImage;

    iget v5, p1, Lcom/cq/popo/core/RgbImage;->width:I

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-direct {v4, v5, p1, v3}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    .line 46
    iget-object p1, p0, Lcom/cq/popo/ShopViewportAdapter;->probe:Lcom/cq/popo/core/Recognizer;

    invoke-virtual {p1, v4}, Lcom/cq/popo/core/Recognizer;->inspect(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    .line 47
    iget-object v3, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v5, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne v3, v5, :cond_3

    new-instance p2, Lcom/cq/popo/ShopViewportAdapter$Result;

    iget-object v0, p0, Lcom/cq/popo/ShopViewportAdapter;->items:Lcom/cq/popo/ShopItemMatcher;

    invoke-virtual {v0, v4, p1}, Lcom/cq/popo/ShopItemMatcher;->refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/cq/popo/ShopAvailabilityAdapter;->filter(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    int-to-float v0, v2

    invoke-direct {p2, p1, v0, v1}, Lcom/cq/popo/ShopViewportAdapter$Result;-><init>(Lcom/cq/popo/core/Observation;FLcom/cq/popo/ShopViewportAdapter$1;)V

    return-object p2

    .line 48
    :cond_3
    iget-object p1, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne p1, v2, :cond_4

    .line 50
    new-instance p1, Lcom/cq/popo/core/Observation;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p1, v2}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    .line 51
    iget v2, p2, Lcom/cq/popo/core/Observation;->width:F

    iput v2, p1, Lcom/cq/popo/core/Observation;->width:F

    iget p2, p2, Lcom/cq/popo/core/Observation;->height:F

    iput p2, p1, Lcom/cq/popo/core/Observation;->height:F

    .line 52
    new-instance p2, Lcom/cq/popo/ShopViewportAdapter$Result;

    invoke-direct {p2, p1, v0, v1}, Lcom/cq/popo/ShopViewportAdapter$Result;-><init>(Lcom/cq/popo/core/Observation;FLcom/cq/popo/ShopViewportAdapter$1;)V

    return-object p2

    .line 54
    :cond_4
    new-instance p1, Lcom/cq/popo/ShopViewportAdapter$Result;

    invoke-direct {p1, p2, v0, v1}, Lcom/cq/popo/ShopViewportAdapter$Result;-><init>(Lcom/cq/popo/core/Observation;FLcom/cq/popo/ShopViewportAdapter$1;)V

    return-object p1

    .line 36
    :cond_5
    :goto_1
    new-instance p1, Lcom/cq/popo/ShopViewportAdapter$Result;

    invoke-direct {p1, p2, v0, v1}, Lcom/cq/popo/ShopViewportAdapter$Result;-><init>(Lcom/cq/popo/core/Observation;FLcom/cq/popo/ShopViewportAdapter$1;)V

    return-object p1
.end method

.method public warmup(II)V
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/cq/popo/ShopViewportAdapter;->items:Lcom/cq/popo/ShopItemMatcher;

    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/ShopItemMatcher;->warmup(II)V

    invoke-static {p1, p2}, Lcom/cq/popo/ShopAvailabilityAdapter;->warmup(II)V

    return-void
.end method
