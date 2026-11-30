.class public final Lcom/cq/popo/core/Recognizer;
.super Ljava/lang/Object;
.source "Recognizer.java"


# instance fields
.field private frame:Lcom/cq/popo/core/RgbImage;

.field private lastTrustedTimer:Lcom/cq/popo/core/Observation$Point;

.field private final templates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/RgbImage;",
            ">;)V"
        }
    .end annotation

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/core/Recognizer;->templates:Ljava/util/Map;

    return-void
.end method

.method private addProducts(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 129
    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v0, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v0, v0

    const-wide v2, 0x3fe11eb851eb851fL    # 0.535

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iget-object v1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v1, v1

    const-wide v3, 0x3fef5c28f5c28f5cL    # 0.98

    mul-double/2addr v1, v3

    double-to-int v1, v1

    .line 130
    iget-object v2, p0, Lcom/cq/popo/core/Recognizer;->templates:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Lcom/cq/popo/core/RgbImage;

    if-nez v4, :cond_0

    return-void

    .line 131
    :cond_0
    move-object v2, p0

    move-object v3, p1

    move-object v5, p3

    move v6, v0

    move v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/cq/popo/core/Recognizer;->collectProducts(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V

    .line 132
    iget-object p2, p0, Lcom/cq/popo/core/Recognizer;->templates:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "_icon"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Lcom/cq/popo/core/RgbImage;

    .line 133
    if-eqz v4, :cond_1

    move-object v2, p0

    move-object v3, p1

    move-object v5, p3

    move v6, v0

    move v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/cq/popo/core/Recognizer;->collectProductIcons(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V

    .line 134
    :cond_1
    iget-object p1, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    new-instance p2, Lcom/cq/popo/core/Recognizer$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/cq/popo/core/Recognizer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 135
    return-void
.end method

.method private collectProductIcons(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V
    .locals 9

    .line 137
    sub-int v0, p5, p4

    iget v1, p2, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v0, v1, :cond_0

    return-void

    .line 138
    :cond_0
    iget-object v2, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v0, v2, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v0, v0

    const-wide v3, 0x3fd51eb851eb851fL    # 0.33

    mul-double/2addr v0, v3

    double-to-int v5, v0

    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v0, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v0, v0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v3

    double-to-int v7, v0

    const v8, 0x3f70a3d7    # 0.94f

    move-object v3, p2

    move v4, p4

    move v6, p5

    invoke-static/range {v2 .. v8}, Lcom/cq/popo/core/Matcher;->find(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/RgbImage;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    .line 139
    if-nez v0, :cond_1

    return-void

    .line 140
    :cond_1
    iget v6, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/core/Recognizer;->collectProductIcons(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V

    .line 141
    invoke-virtual {v0}, Lcom/cq/popo/core/Matcher$Match;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object p4

    .line 142
    iget-object v1, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 143
    if-nez v2, :cond_3

    iget v1, p4, Lcom/cq/popo/core/Observation$Point;->x:F

    float-to-double v1, v1

    iget-object v3, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v3, v3

    const-wide v5, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v3, v5

    cmpl-double v1, v1, v3

    if-lez v1, :cond_3

    iget v1, p4, Lcom/cq/popo/core/Observation$Point;->x:F

    float-to-double v1, v1

    iget-object v3, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v3, v3, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v3, v3

    const-wide v5, 0x3feeb851eb851eb8L    # 0.96

    mul-double/2addr v3, v5

    cmpg-double v1, v1, v3

    if-gez v1, :cond_3

    iget-object v1, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    new-instance v2, Lcom/cq/popo/core/Observation$Product;

    iget v3, p4, Lcom/cq/popo/core/Observation$Point;->x:F

    iget p4, p4, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-direct {v2, p3, v3, p4}, Lcom/cq/popo/core/Observation$Product;-><init>(Ljava/lang/String;FF)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_3
    iget p4, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    iget v0, p2, Lcom/cq/popo/core/RgbImage;->width:I

    add-int v5, p4, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/core/Recognizer;->collectProductIcons(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V

    .line 145
    return-void

    .line 142
    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/core/Observation$Product;

    iget-object v4, v3, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v3, v3, Lcom/cq/popo/core/Observation$Product;->x:F

    iget v4, p4, Lcom/cq/popo/core/Observation$Point;->x:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x42200000    # 40.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0
.end method

.method private collectProducts(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V
    .locals 9

    .line 147
    sub-int v0, p5, p4

    iget v1, p2, Lcom/cq/popo/core/RgbImage;->width:I

    if-ge v0, v1, :cond_0

    return-void

    .line 148
    :cond_0
    iget-object v2, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v0, v2, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v0, v0

    const-wide v3, 0x3fcccccccccccccdL    # 0.225

    mul-double/2addr v0, v3

    double-to-int v5, v0

    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v0, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v0, v0

    const-wide v3, 0x3fd353f7ced91687L    # 0.302

    mul-double/2addr v0, v3

    double-to-int v7, v0

    const-string v0, "key"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x3f6b851f    # 0.92f

    goto :goto_0

    :cond_1
    const v0, 0x3f666666    # 0.9f

    :goto_0
    move v8, v0

    move-object v3, p2

    move v4, p4

    move v6, p5

    invoke-static/range {v2 .. v8}, Lcom/cq/popo/core/Matcher;->find(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/RgbImage;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    .line 149
    if-nez v0, :cond_2

    return-void

    .line 150
    :cond_2
    iget v6, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/core/Recognizer;->collectProducts(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V

    .line 151
    iget p4, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    int-to-float p4, p4

    iget v1, v0, Lcom/cq/popo/core/Matcher$Match;->width:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr p4, v1

    .line 152
    float-to-double v3, p4

    iget-object v1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v5, v1

    const-wide v7, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v5, v7

    cmpl-double v1, v3, v5

    if-lez v1, :cond_3

    iget-object v1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v1, v1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v5, v1

    const-wide v7, 0x3feeb851eb851eb8L    # 0.96

    mul-double/2addr v5, v7

    cmpg-double v1, v3, v5

    if-gez v1, :cond_3

    iget-object v1, p1, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    new-instance v3, Lcom/cq/popo/core/Observation$Product;

    iget v4, v0, Lcom/cq/popo/core/Matcher$Match;->y:I

    int-to-float v4, v4

    iget v5, v0, Lcom/cq/popo/core/Matcher$Match;->height:I

    int-to-float v5, v5

    div-float/2addr v5, v2

    add-float/2addr v4, v5

    const/high16 v2, 0x423c0000    # 47.0f

    add-float/2addr v4, v2

    invoke-direct {v3, p3, p4, v4}, Lcom/cq/popo/core/Observation$Product;-><init>(Ljava/lang/String;FF)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    :cond_3
    iget p4, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    iget v0, p2, Lcom/cq/popo/core/RgbImage;->width:I

    add-int v5, p4, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/core/Recognizer;->collectProducts(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/RgbImage;Ljava/lang/String;II)V

    .line 154
    return-void
.end method

.method private find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;
    .locals 7

    .line 10
    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->templates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/cq/popo/core/RgbImage;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 11
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, v0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float p1, p1

    mul-float/2addr p1, p2

    float-to-int v2, p1

    iget-object p1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float p1, p1

    mul-float/2addr p1, p3

    float-to-int v3, p1

    iget-object p1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float p1, p1

    mul-float/2addr p1, p4

    float-to-int v4, p1

    iget-object p1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float p1, p1

    mul-float/2addr p1, p5

    float-to-int v5, p1

    move v6, p6

    invoke-static/range {v0 .. v6}, Lcom/cq/popo/core/Matcher;->find(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/RgbImage;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object p1

    return-object p1
.end method

.method private green(III)Z
    .locals 14

    .line 26
    move-object v0, p0

    .line 27
    sub-int v1, p2, p3

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v3, v2

    move v4, v3

    :goto_0
    iget-object v5, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v5, v5, Lcom/cq/popo/core/RgbImage;->height:I

    add-int v6, p2, p3

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-lt v1, v5, :cond_1

    .line 31
    if-lez v3, :cond_0

    int-to-double v0, v4

    int-to-double v3, v3

    const-wide v5, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double/2addr v3, v5

    cmpl-double v0, v0, v3

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v2

    .line 27
    :cond_1
    sub-int v5, p1, p3

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    :goto_1
    iget-object v6, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->width:I

    add-int v7, p1, p3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-lt v5, v6, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 28
    :cond_2
    iget-object v6, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget-object v6, v6, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v7, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v7, v7, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v7, v1

    add-int/2addr v7, v5

    aget v6, v6, v7

    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v6, v6, 0xff

    .line 29
    const/16 v9, 0x82

    if-le v8, v9, :cond_3

    int-to-double v8, v8

    int-to-double v10, v7

    const-wide v12, 0x3ff2b851eb851eb8L    # 1.17

    mul-double/2addr v10, v12

    cmpl-double v7, v8, v10

    if-lez v7, :cond_3

    int-to-double v6, v6

    const-wide/high16 v10, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v6, v10

    cmpl-double v6, v8, v6

    if-lez v6, :cond_3

    add-int/lit8 v4, v4, 0x1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 27
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method

.method static synthetic lambda$0(Lcom/cq/popo/core/Observation$Product;Lcom/cq/popo/core/Observation$Product;)I
    .locals 0

    .line 134
    iget p0, p0, Lcom/cq/popo/core/Observation$Product;->x:F

    iget p1, p1, Lcom/cq/popo/core/Observation$Product;->x:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method private nearTimer(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;IIIIF)Lcom/cq/popo/core/Matcher$Match;
    .locals 7

    .line 125
    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->templates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/cq/popo/core/RgbImage;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, p2, Lcom/cq/popo/core/Observation$Point;->x:F

    float-to-int p1, p1

    add-int v2, p1, p3

    iget p1, p2, Lcom/cq/popo/core/Observation$Point;->y:F

    float-to-int p1, p1

    add-int v3, p1, p4

    iget p1, p2, Lcom/cq/popo/core/Observation$Point;->x:F

    float-to-int p1, p1

    add-int v4, p1, p5

    iget p1, p2, Lcom/cq/popo/core/Observation$Point;->y:F

    float-to-int p1, p1

    add-int v5, p1, p6

    move v6, p7

    invoke-static/range {v0 .. v6}, Lcom/cq/popo/core/Matcher;->find(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/RgbImage;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object p1

    return-object p1
.end method

.method private point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V
    .locals 1

    .line 24
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/cq/popo/core/Matcher$Match;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object p3

    iget v0, p3, Lcom/cq/popo/core/Observation$Point;->x:F

    iget p3, p3, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-virtual {p1, p2, v0, p3}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    :cond_0
    return-void
.end method

.method public static railHash(Lcom/cq/popo/core/RgbImage;)J
    .locals 13

    .line 156
    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v0, v0

    const-wide v2, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iget v1, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v1, v1

    const-wide v3, 0x3fef0a3d70a3d70aL    # 0.97

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iget v2, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v2, v2

    const-wide v4, 0x3fce147ae147ae14L    # 0.235

    mul-double/2addr v2, v4

    double-to-int v2, v2

    iget v3, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v3, v3

    const-wide v5, 0x3fd2e147ae147ae1L    # 0.295

    mul-double/2addr v3, v5

    double-to-int v3, v3

    .line 157
    const/16 v4, 0x40

    new-array v5, v4, [I

    .line 158
    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_0
    if-lt v7, v4, :cond_2

    .line 162
    div-int/lit8 v9, v8, 0x40

    const-wide/16 v0, 0x0

    :goto_1
    if-lt v6, v4, :cond_0

    return-wide v0

    :cond_0
    aget p0, v5, v6

    if-lt p0, v9, :cond_1

    const-wide/16 v2, 0x1

    shl-long/2addr v2, v6

    or-long/2addr v0, v2

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 159
    :cond_2
    sub-int v9, v1, v0

    rem-int/lit8 v10, v7, 0x10

    mul-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x10

    add-int/2addr v9, v0

    sub-int v10, v3, v2

    div-int/lit8 v11, v7, 0x10

    mul-int/2addr v10, v11

    div-int/lit8 v10, v10, 0x4

    add-int/2addr v10, v2

    .line 160
    iget-object v11, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v12, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v10, v12

    add-int/2addr v10, v9

    aget v9, v11, v10

    invoke-static {v9}, Lcom/cq/popo/core/RgbImage;->gray(I)I

    move-result v9

    aput v9, v5, v7

    add-int/2addr v8, v9

    .line 158
    add-int/lit8 v7, v7, 0x1

    goto :goto_0
.end method

.method public static railPixels(Lcom/cq/popo/core/RgbImage;)[I
    .locals 10

    .line 166
    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v0, v0

    const-wide v2, 0x3fe147ae147ae148L    # 0.54

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iget v1, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-double v1, v1

    const-wide v3, 0x3fef5c28f5c28f5cL    # 0.98

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iget v2, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v2, v2

    const-wide v4, 0x3fcb851eb851eb85L    # 0.215

    mul-double/2addr v2, v4

    double-to-int v2, v2

    iget v3, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v3, v3

    const-wide v5, 0x3fd3a5e353f7ced9L    # 0.307

    mul-double/2addr v3, v5

    double-to-int v3, v3

    .line 167
    sub-int v4, v1, v0

    add-int/lit8 v4, v4, 0x1

    div-int/lit8 v4, v4, 0x2

    sub-int v5, v3, v2

    add-int/lit8 v5, v5, 0x1

    div-int/lit8 v5, v5, 0x2

    mul-int/2addr v4, v5

    new-array v4, v4, [I

    .line 168
    const/4 v5, 0x0

    :goto_0
    if-lt v2, v3, :cond_0

    .line 169
    return-object v4

    .line 168
    :cond_0
    move v6, v0

    :goto_1
    if-lt v6, v1, :cond_1

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_1
    add-int/lit8 v7, v5, 0x1

    iget-object v8, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v9, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v9, v2

    add-int/2addr v9, v6

    aget v8, v8, v9

    invoke-static {v8}, Lcom/cq/popo/core/RgbImage;->gray(I)I

    move-result v8

    aput v8, v4, v5

    add-int/lit8 v6, v6, 0x2

    move v5, v7

    goto :goto_1
.end method

.method private static red(I)Z
    .locals 6

    .line 197
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    const/16 v2, 0xaa

    if-le v0, v2, :cond_0

    const/16 v2, 0x7d

    if-ge v1, v2, :cond_0

    if-ge p0, v2, :cond_0

    int-to-double v2, v0

    int-to-double v0, v1

    const-wide v4, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v0, v4

    cmpl-double p0, v2, v0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;
    .locals 14

    .line 14
    move-object v0, p0

    invoke-direct/range {p0 .. p6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v1

    .line 15
    if-eqz v1, :cond_0

    return-object v1

    .line 16
    :cond_0
    iget-object v2, v0, Lcom/cq/popo/core/Recognizer;->templates:Ljava/util/Map;

    move-object v3, p1

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/popo/core/RgbImage;

    if-nez v2, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 17
    :cond_1
    const/4 v3, 0x2

    new-array v4, v3, [F

    fill-array-data v4, :array_0

    const/4 v5, 0x0

    :goto_0
    if-lt v5, v3, :cond_2

    .line 21
    return-object v1

    .line 17
    :cond_2
    aget v6, v4, v5

    .line 18
    iget-object v7, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    invoke-virtual {v2, v6}, Lcom/cq/popo/core/RgbImage;->scale(F)Lcom/cq/popo/core/RgbImage;

    move-result-object v8

    iget-object v6, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v6, v6

    mul-float v6, v6, p2

    float-to-int v9, v6

    iget-object v6, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v6, v6

    mul-float v6, v6, p3

    float-to-int v10, v6

    iget-object v6, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v6, v6

    mul-float v6, v6, p4

    float-to-int v11, v6

    iget-object v6, v0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v6, v6

    mul-float v6, v6, p5

    float-to-int v12, v6

    move/from16 v13, p6

    invoke-static/range {v7 .. v13}, Lcom/cq/popo/core/Matcher;->find(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/RgbImage;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v6

    .line 19
    if-eqz v6, :cond_4

    if-eqz v1, :cond_3

    iget v7, v6, Lcom/cq/popo/core/Matcher$Match;->score:F

    iget v8, v1, Lcom/cq/popo/core/Matcher$Match;->score:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4

    :cond_3
    move-object v1, v6

    .line 17
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    nop

    :array_0
    .array-data 4
        0x3f666666    # 0.9f
        0x3f8ccccd    # 1.1f
    .end array-data
.end method

.method private screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;
    .locals 1

    .line 23
    new-instance v0, Lcom/cq/popo/core/Observation;

    invoke-direct {v0, p1}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V

    iget-object p1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float p1, p1

    iput p1, v0, Lcom/cq/popo/core/Observation;->width:F

    iget-object p1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget p1, p1, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float p1, p1

    iput p1, v0, Lcom/cq/popo/core/Observation;->height:F

    return-object v0
.end method

.method private selectedRow(II)Z
    .locals 10

    .line 34
    nop

    .line 35
    add-int/lit8 v0, p2, -0x3

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v2, v1

    move v3, v2

    :goto_0
    iget-object v4, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v4, v4, Lcom/cq/popo/core/RgbImage;->height:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    add-int/lit8 v6, p2, 0x3

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-le v0, v4, :cond_1

    .line 39
    if-lez v2, :cond_0

    int-to-double p1, v3

    int-to-double v2, v2

    const-wide v6, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v2, v6

    cmpl-double p1, p1, v2

    if-lez p1, :cond_0

    return v5

    :cond_0
    return v1

    .line 35
    :cond_1
    add-int/lit8 v4, p1, -0x3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_1
    iget-object v6, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v6, v6, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v6, v5

    add-int/lit8 v7, p1, 0x3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-le v4, v6, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 36
    :cond_2
    iget-object v6, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget-object v6, v6, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget-object v7, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    iget v7, v7, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v7, v0

    add-int/2addr v7, v4

    aget v6, v6, v7

    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v6, v6, 0xff

    .line 37
    const/16 v9, 0x96

    if-le v7, v9, :cond_3

    const/16 v9, 0x78

    if-le v8, v9, :cond_3

    const/16 v9, 0x73

    if-ge v6, v9, :cond_3

    int-to-float v6, v7

    int-to-float v7, v8

    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_3

    add-int/lit8 v3, v3, 0x1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 35
    add-int/lit8 v4, v4, 0x1

    goto :goto_1
.end method

.method public static townTimer(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation$Point;
    .locals 1

    .line 172
    invoke-static {p0}, Lcom/cq/popo/core/Recognizer;->townTimers(Lcom/cq/popo/core/RgbImage;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/cq/popo/core/Observation$Point;

    :goto_0
    return-object p0
.end method

.method private static townTimers(Lcom/cq/popo/core/RgbImage;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/core/RgbImage;",
            ")",
            "Ljava/util/List<",
            "Lcom/cq/popo/core/Observation$Point;",
            ">;"
        }
    .end annotation

    .line 175
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 176
    iget v2, v0, Lcom/cq/popo/core/RgbImage;->width:I

    iget v3, v0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-double v4, v3

    const-wide v6, 0x3fd28f5c28f5c28fL    # 0.29

    mul-double/2addr v6, v4

    double-to-int v6, v6

    const-wide v7, 0x3fe0f5c28f5c28f6L    # 0.53

    mul-double/2addr v4, v7

    double-to-int v4, v4

    int-to-double v7, v2

    const-wide v9, 0x3fb1eb851eb851ecL    # 0.07

    mul-double/2addr v9, v7

    double-to-int v5, v9

    const-wide v9, 0x3fef5c28f5c28f5cL    # 0.98

    mul-double/2addr v7, v9

    double-to-int v7, v7

    .line 177
    mul-int/2addr v3, v2

    new-array v8, v3, [Z

    new-array v3, v3, [I

    .line 178
    move v9, v6

    :goto_0
    if-lt v9, v4, :cond_0

    .line 195
    return-object v1

    .line 178
    :cond_0
    move v10, v5

    :goto_1
    if-lt v10, v7, :cond_1

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 179
    :cond_1
    mul-int v11, v9, v2

    add-int/2addr v11, v10

    aget-boolean v12, v8, v11

    if-nez v12, :cond_11

    iget-object v12, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v12, v12, v11

    invoke-static {v12}, Lcom/cq/popo/core/Recognizer;->red(I)Z

    move-result v12

    if-nez v12, :cond_2

    move-object/from16 v20, v1

    move/from16 v23, v2

    move/from16 v19, v7

    move-object/from16 v17, v8

    move/from16 v18, v9

    move/from16 v16, v10

    goto/16 :goto_9

    .line 180
    :cond_2
    const/4 v12, 0x0

    aput v11, v3, v12

    const/4 v13, 0x1

    aput-boolean v13, v8, v11

    .line 181
    move/from16 v16, v9

    move/from16 v17, v16

    move v15, v10

    move v11, v12

    move v14, v13

    move v12, v15

    :goto_2
    if-lt v11, v14, :cond_a

    .line 188
    sub-int v11, v12, v15

    add-int/2addr v11, v13

    move/from16 v18, v9

    move/from16 v9, v16

    move/from16 v16, v10

    move/from16 v10, v17

    sub-int v17, v10, v9

    add-int/lit8 v13, v17, 0x1

    .line 189
    move-object/from16 v17, v8

    const/16 v8, 0x1a

    if-lt v11, v8, :cond_9

    const/16 v8, 0x50

    if-gt v11, v8, :cond_9

    const/4 v8, 0x7

    if-lt v13, v8, :cond_9

    const/16 v8, 0x10

    if-gt v13, v8, :cond_9

    int-to-float v8, v11

    move/from16 v19, v7

    int-to-float v7, v13

    const v20, 0x404ccccd    # 3.2f

    mul-float v7, v7, v20

    cmpg-float v7, v8, v7

    if-ltz v7, :cond_8

    mul-int/lit8 v7, v13, 0x6

    if-gt v11, v7, :cond_8

    int-to-double v7, v14

    mul-int/2addr v11, v13

    int-to-double v13, v11

    const-wide v20, 0x3fd1eb851eb851ecL    # 0.28

    mul-double v13, v13, v20

    cmpg-double v7, v7, v13

    if-gez v7, :cond_3

    move-object/from16 v20, v1

    goto :goto_5

    .line 190
    :cond_3
    move v8, v9

    const/4 v7, 0x0

    :goto_3
    if-le v8, v10, :cond_5

    .line 193
    const/16 v8, 0x9

    if-lt v7, v8, :cond_4

    new-instance v7, Lcom/cq/popo/core/Observation$Point;

    add-int/2addr v15, v12

    int-to-float v8, v15

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v8, v11

    add-int/2addr v9, v10

    int-to-float v9, v9

    div-float/2addr v9, v11

    invoke-direct {v7, v8, v9}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    move-object/from16 v20, v1

    move/from16 v23, v2

    goto/16 :goto_9

    .line 190
    :cond_5
    move v11, v15

    :goto_4
    if-le v11, v12, :cond_6

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 191
    :cond_6
    iget-object v13, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    mul-int v14, v8, v2

    add-int/2addr v14, v11

    aget v13, v13, v14

    shr-int/lit8 v14, v13, 0x10

    and-int/lit16 v14, v14, 0xff

    move-object/from16 v20, v1

    const/16 v1, 0xcd

    if-le v14, v1, :cond_7

    shr-int/lit8 v1, v13, 0x8

    and-int/lit16 v1, v1, 0xff

    const/16 v14, 0xbe

    if-le v1, v14, :cond_7

    and-int/lit16 v1, v13, 0xff

    const/16 v13, 0xaa

    if-le v1, v13, :cond_7

    add-int/lit8 v7, v7, 0x1

    .line 190
    :cond_7
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v20

    goto :goto_4

    .line 189
    :cond_8
    move-object/from16 v20, v1

    goto :goto_5

    :cond_9
    move-object/from16 v20, v1

    move/from16 v19, v7

    :goto_5
    move/from16 v23, v2

    goto/16 :goto_9

    .line 182
    :cond_a
    move-object/from16 v20, v1

    move/from16 v19, v7

    move/from16 v18, v9

    move/from16 v9, v16

    move/from16 v16, v10

    move/from16 v10, v17

    move-object/from16 v17, v8

    add-int/lit8 v1, v11, 0x1

    aget v7, v3, v11

    rem-int v8, v7, v2

    div-int v11, v7, v2

    invoke-static {v15, v8}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-static {v12, v8}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 183
    const/4 v11, -0x1

    move/from16 v21, v1

    neg-int v1, v2

    filled-new-array {v11, v13, v1, v2}, [I

    move-result-object v1

    const/4 v11, 0x0

    :goto_6
    const/4 v13, 0x4

    if-lt v11, v13, :cond_b

    move-object/from16 v8, v17

    move/from16 v7, v19

    move-object/from16 v1, v20

    move/from16 v11, v21

    const/4 v13, 0x1

    move/from16 v17, v10

    move/from16 v10, v16

    move/from16 v16, v9

    move/from16 v9, v18

    goto/16 :goto_2

    :cond_b
    aget v13, v1, v11

    .line 184
    add-int/2addr v13, v7

    move-object/from16 v22, v1

    mul-int v1, v6, v2

    if-lt v13, v1, :cond_f

    mul-int v1, v4, v2

    if-ge v13, v1, :cond_f

    rem-int v1, v13, v2

    if-lt v1, v5, :cond_f

    move/from16 v23, v2

    move/from16 v2, v19

    if-ge v1, v2, :cond_e

    sub-int/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    move/from16 v19, v2

    const/4 v2, 0x1

    if-gt v1, v2, :cond_d

    aget-boolean v1, v17, v13

    if-nez v1, :cond_10

    iget-object v1, v0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    aget v1, v1, v13

    invoke-static {v1}, Lcom/cq/popo/core/Recognizer;->red(I)Z

    move-result v1

    if-nez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_8

    .line 185
    :cond_c
    const/4 v1, 0x1

    aput-boolean v1, v17, v13

    add-int/lit8 v2, v14, 0x1

    aput v13, v3, v14

    move v14, v2

    goto :goto_8

    .line 184
    :cond_d
    move v1, v2

    goto :goto_8

    :cond_e
    move/from16 v19, v2

    goto :goto_7

    :cond_f
    move/from16 v23, v2

    :cond_10
    :goto_7
    const/4 v1, 0x1

    .line 183
    :goto_8
    add-int/lit8 v11, v11, 0x1

    move v13, v1

    move-object/from16 v1, v22

    move/from16 v2, v23

    goto :goto_6

    .line 179
    :cond_11
    move-object/from16 v20, v1

    move/from16 v23, v2

    move/from16 v19, v7

    move-object/from16 v17, v8

    move/from16 v18, v9

    move/from16 v16, v10

    .line 178
    :goto_9
    add-int/lit8 v10, v16, 0x1

    move-object/from16 v8, v17

    move/from16 v9, v18

    move/from16 v7, v19

    move-object/from16 v1, v20

    move/from16 v2, v23

    goto/16 :goto_1
.end method


# virtual methods
.method public declared-synchronized inspect(Lcom/cq/popo/core/RgbImage;)Lcom/cq/popo/core/Observation;
    .locals 12

    monitor-enter p0

    .line 42
    :try_start_0
    iput-object p1, p0, Lcom/cq/popo/core/Recognizer;->frame:Lcom/cq/popo/core/RgbImage;

    .line 43
    const-string v1, "buy_title"

    const v2, 0x3e8a3d71    # 0.27f

    const v3, 0x3e0f5c29    # 0.14f

    const v4, 0x3f23d70a    # 0.64f

    const v5, 0x3e8f5c29    # 0.28f

    const v6, 0x3f666666    # 0.9f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 44
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    invoke-virtual {v0}, Lcom/cq/popo/core/Matcher$Match;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    .line 45
    const-string v1, "close"

    iget v2, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    const/high16 v3, 0x432a0000    # 170.0f

    add-float/2addr v2, v3

    iget v3, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    invoke-virtual {p1, v1, v2, v3}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    const-string v1, "price"

    iget v2, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    const/high16 v3, 0x43020000    # 130.0f

    add-float/2addr v2, v3

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    const/high16 v3, 0x43430000    # 195.0f

    add-float/2addr v0, v3

    invoke-virtual {p1, v1, v2, v0}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 46
    const-string v4, "buy_ticket_word"

    const v5, 0x3ed1eb85    # 0.41f

    const v6, 0x3e947ae1    # 0.29f

    const v7, 0x3f1eb852    # 0.62f

    const v8, 0x3ebd70a4    # 0.37f

    const v9, 0x3f68f5c3    # 0.91f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "ticket"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->item(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    goto :goto_0

    .line 47
    :cond_0
    const-string v1, "buy_key_word"

    const v2, 0x3ed1eb85    # 0.41f

    const v3, 0x3e947ae1    # 0.29f

    const v4, 0x3f1eb852    # 0.62f

    const v5, 0x3ebd70a4    # 0.37f

    const v6, 0x3f6b851f    # 0.92f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "key"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->item(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    goto :goto_0

    .line 48
    :cond_1
    const-string v1, "buy_ticket_icon"

    const/high16 v2, 0x3e800000    # 0.25f

    const v3, 0x3ebd70a4    # 0.37f

    const v4, 0x3ed70a3d    # 0.42f

    const v5, 0x3f170a3d    # 0.59f

    const v6, 0x3f70a3d7    # 0.94f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v0, "ticket"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->item(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    goto :goto_0

    .line 49
    :cond_2
    const-string v1, "buy_key_icon"

    const/high16 v2, 0x3e800000    # 0.25f

    const v3, 0x3ebd70a4    # 0.37f

    const v4, 0x3ed70a3d    # 0.42f

    const v5, 0x3f170a3d    # 0.59f

    const v6, 0x3f70a3d7    # 0.94f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v0, "key"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->item(Ljava/lang/String;)Lcom/cq/popo/core/Observation;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    :cond_3
    :goto_0
    monitor-exit p0

    return-object p1

    .line 52
    :cond_4
    :try_start_1
    const-string v1, "result_title"

    const v2, 0x3ea3d70a    # 0.32f

    const v3, 0x3d8f5c29    # 0.07f

    const v4, 0x3f2e147b    # 0.68f

    const v5, 0x3e4ccccd    # 0.2f

    const v6, 0x3f68f5c3    # 0.91f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 53
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->RESULT:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    const-string v0, "confirm"

    const-string v2, "result_confirm"

    const v3, 0x3eb33333    # 0.35f

    const v4, 0x3f4ccccd    # 0.8f

    const v5, 0x3f266666    # 0.65f

    const v6, 0x3f75c28f    # 0.96f

    const v7, 0x3f6147ae    # 0.88f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 55
    :cond_5
    :try_start_2
    const-string v1, "delegate_title"

    const v2, 0x3e9eb852    # 0.31f

    const v3, 0x3dcccccd    # 0.1f

    const v4, 0x3f30a3d7    # 0.69f

    const v5, 0x3e6147ae    # 0.22f

    const v6, 0x3f68f5c3    # 0.91f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 56
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->DELEGATE:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    .line 57
    const-string v1, "merchant_label"

    const v2, 0x3ebd70a4    # 0.37f

    const v3, 0x3f0f5c29    # 0.56f

    const v4, 0x3f2b851f    # 0.67f

    const v5, 0x3f2e147b    # 0.68f

    const v6, 0x3f63d70a    # 0.89f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    .line 58
    const-string v2, "boost_label"

    const v3, 0x3ebd70a4    # 0.37f

    const v4, 0x3f28f5c3    # 0.66f

    const v5, 0x3f1eb852    # 0.62f

    const v6, 0x3f451eb8    # 0.77f

    const v7, 0x3f63d70a    # 0.89f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v1

    .line 59
    const/16 v2, 0xa

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v0, :cond_7

    iget v4, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    add-int/lit8 v4, v4, -0x12

    int-to-float v4, v4

    iget v5, v0, Lcom/cq/popo/core/Matcher$Match;->y:I

    int-to-float v5, v5

    iget v6, v0, Lcom/cq/popo/core/Matcher$Match;->height:I

    int-to-float v6, v6

    div-float/2addr v6, v3

    add-float/2addr v5, v6

    const-string v6, "merchantCheck"

    invoke-virtual {p1, v6, v4, v5}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    float-to-int v4, v4

    float-to-int v6, v5

    invoke-direct {p0, v4, v6, v2}, Lcom/cq/popo/core/Recognizer;->green(III)Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v4, "merchantOn"

    invoke-virtual {p1, v4}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 60
    :cond_6
    iget v0, v0, Lcom/cq/popo/core/Matcher$Match;->x:I

    add-int/lit16 v0, v0, 0xb0

    int-to-float v0, v0

    const/high16 v4, 0x42860000    # 67.0f

    sub-float/2addr v5, v4

    const-string v4, "max"

    invoke-virtual {p1, v4, v0, v5}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    float-to-int v0, v0

    float-to-int v4, v5

    const/4 v5, 0x6

    invoke-direct {p0, v0, v4, v5}, Lcom/cq/popo/core/Recognizer;->green(III)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "maxOn"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 61
    :cond_7
    if-eqz v1, :cond_8

    iget v0, v1, Lcom/cq/popo/core/Matcher$Match;->x:I

    add-int/lit8 v0, v0, -0x12

    int-to-float v0, v0

    iget v4, v1, Lcom/cq/popo/core/Matcher$Match;->y:I

    int-to-float v4, v4

    iget v1, v1, Lcom/cq/popo/core/Matcher$Match;->height:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    add-float/2addr v4, v1

    const-string v1, "boostCheck"

    invoke-virtual {p1, v1, v0, v4}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    float-to-int v0, v0

    float-to-int v1, v4

    invoke-direct {p0, v0, v1, v2}, Lcom/cq/popo/core/Recognizer;->green(III)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "boostOn"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 62
    :cond_8
    const-string v0, "start"

    const-string v2, "delegate_start"

    const v3, 0x3ee147ae    # 0.44f

    const v4, 0x3f4a3d71    # 0.79f

    const v5, 0x3f2e147b    # 0.68f

    const v6, 0x3f733333    # 0.95f

    const v7, 0x3f63d70a    # 0.89f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 64
    :cond_9
    :try_start_3
    const-string v1, "shop_title"

    const v2, 0x3ef5c28f    # 0.48f

    const v3, 0x3d8f5c29    # 0.07f

    const v4, 0x3f4f5c29    # 0.81f

    const v5, 0x3e428f5c    # 0.19f

    const v6, 0x3f666666    # 0.9f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-nez v0, :cond_2c

    const-string v2, "shop_title_tail"

    const v3, 0x3f19999a    # 0.6f

    const v4, 0x3d8f5c29    # 0.07f

    const v5, 0x3f4f5c29    # 0.81f

    const v6, 0x3e428f5c    # 0.19f

    const v7, 0x3f68f5c3    # 0.91f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_a

    goto/16 :goto_d

    .line 69
    :cond_a
    const-string v2, "team_delegate"

    const v3, 0x3ef5c28f    # 0.48f

    const v4, 0x3f51eb85    # 0.82f

    const v5, 0x3f451eb8    # 0.77f

    const v6, 0x3f7851ec    # 0.97f

    const v7, 0x3f68f5c3    # 0.91f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 70
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->TEAM:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    const-string v1, "delegate"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p1

    .line 72
    :cond_b
    :try_start_4
    const-string v1, "stage_title"

    const v2, 0x3ba3d70a    # 0.005f

    const v3, 0x3c23d70a    # 0.01f

    const v4, 0x3e6b851f    # 0.23f

    const v5, 0x3dcccccd    # 0.1f

    const v6, 0x3f666666    # 0.9f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    move v0, v2

    goto :goto_1

    :cond_c
    move v0, v1

    .line 73
    :goto_1
    const-string v4, "stage1_name"

    const v5, 0x3df5c28f    # 0.12f

    const v6, 0x3e851eb8    # 0.26f

    const v7, 0x3ef5c28f    # 0.48f

    const v8, 0x3ec7ae14    # 0.39f

    const v9, 0x3f666666    # 0.9f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v3

    if-eqz v3, :cond_d

    move v3, v2

    goto :goto_2

    :cond_d
    move v3, v1

    .line 74
    :goto_2
    const-string v5, "stage2_name"

    const v6, 0x3df5c28f    # 0.12f

    const v7, 0x3ec7ae14    # 0.39f

    const v8, 0x3ef5c28f    # 0.48f

    const v9, 0x3f051eb8    # 0.52f

    const v10, 0x3f666666    # 0.9f

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v4

    if-eqz v4, :cond_e

    move v4, v2

    goto :goto_3

    :cond_e
    move v4, v1

    .line 75
    :goto_3
    if-eqz v3, :cond_f

    if-nez v4, :cond_12

    :cond_f
    if-nez v3, :cond_10

    if-eqz v4, :cond_11

    :cond_10
    const-string v6, "stage_boss_info"

    const v7, 0x3f23d70a    # 0.64f

    const v8, 0x3eb851ec    # 0.36f

    const v9, 0x3f570a3d    # 0.84f

    const v10, 0x3ee66666    # 0.45f

    const v11, 0x3f666666    # 0.9f

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v3

    if-nez v3, :cond_12

    :cond_11
    move v3, v1

    goto :goto_4

    :cond_12
    move v3, v2

    .line 76
    :goto_4
    if-nez v0, :cond_26

    if-eqz v3, :cond_13

    goto/16 :goto_a

    .line 90
    :cond_13
    const-string v5, "judgement_card"

    const v6, 0x3d75c28f    # 0.06f

    const v7, 0x3f147ae1    # 0.58f

    const v8, 0x3f7ae148    # 0.98f

    const/high16 v9, 0x3f400000    # 0.75f

    const v10, 0x3f63d70a    # 0.89f

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    .line 91
    if-eqz v0, :cond_14

    move v1, v2

    .line 92
    :cond_14
    const-string v3, "challenge_east"

    const v4, 0x3d75c28f    # 0.06f

    const v5, 0x3f147ae1    # 0.58f

    const v6, 0x3f7ae148    # 0.98f

    const/high16 v7, 0x3f400000    # 0.75f

    const v8, 0x3f63d70a    # 0.89f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v2

    if-eqz v2, :cond_15

    add-int/lit8 v1, v1, 0x1

    .line 93
    :cond_15
    const-string v3, "challenge_city"

    const v4, 0x3d75c28f    # 0.06f

    const v5, 0x3f147ae1    # 0.58f

    const v6, 0x3f7ae148    # 0.98f

    const/high16 v7, 0x3f400000    # 0.75f

    const v8, 0x3f63d70a    # 0.89f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v2

    if-eqz v2, :cond_16

    add-int/lit8 v1, v1, 0x1

    .line 94
    :cond_16
    const-string v3, "challenge_title"

    const v4, 0x3c23d70a    # 0.01f

    const v5, 0x3c23d70a    # 0.01f

    const v6, 0x3e19999a    # 0.15f

    const v7, 0x3dcccccd    # 0.1f

    const v8, 0x3f6b851f    # 0.92f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v2

    if-nez v2, :cond_25

    const/4 v2, 0x2

    if-lt v1, v2, :cond_17

    goto/16 :goto_9

    .line 97
    :cond_17
    const-string v4, "stage_clear"

    const v5, 0x3e6b851f    # 0.23f

    const v6, 0x3d8f5c29    # 0.07f

    const v7, 0x3f4ccccd    # 0.8f

    const v8, 0x3e6b851f    # 0.23f

    const v9, 0x3f666666    # 0.9f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 98
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->CLEAR:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    const-string v0, "return"

    const-string v2, "town_return"

    const v3, 0x3f1eb852    # 0.62f

    const v4, 0x3f4f5c29    # 0.81f

    const v5, 0x3f6147ae    # 0.88f

    const v6, 0x3f70a3d7    # 0.94f

    const v7, 0x3f666666    # 0.9f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V

    .line 99
    const-string v3, "stage_popo"

    const/high16 v4, 0x3f400000    # 0.75f

    const v5, 0x3f3ae148    # 0.73f

    const v6, 0x3f6147ae    # 0.88f

    const v7, 0x3f5c28f6    # 0.86f

    const v8, 0x3f6147ae    # 0.88f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_18

    const-string v0, "popo"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_18
    monitor-exit p0

    return-object p1

    .line 101
    :cond_19
    :try_start_5
    const-string v1, "stopped"

    const v2, 0x3e9eb852    # 0.31f

    const v3, 0x3edc28f6    # 0.43f

    const v4, 0x3f2e147b    # 0.68f

    const v5, 0x3f0f5c29    # 0.56f

    const v6, 0x3f666666    # 0.9f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_1a

    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->COMBAT:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    const-string v0, "stopped"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object p1

    .line 103
    :cond_1a
    :try_start_6
    const-string v1, "close"

    const v2, 0x3e4ccccd    # 0.2f

    const v3, 0x3ba3d70a    # 0.005f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3ea3d70a    # 0.32f

    const v6, 0x3f666666    # 0.9f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_1b

    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    const-string v1, "close"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object p1

    .line 104
    :cond_1b
    :try_start_7
    const-string v1, "challenge_footer"

    const v2, 0x3df5c28f    # 0.12f

    const v3, 0x3f5c28f6    # 0.86f

    const v4, 0x3ef0a3d7    # 0.47f

    const v5, 0x3f7d70a4    # 0.99f

    const v6, 0x3f63d70a    # 0.89f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 105
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->PORTALS:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    invoke-virtual {v0}, Lcom/cq/popo/core/Matcher$Match;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    const-string v1, "challenge"

    iget v2, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    const/high16 v3, 0x41f00000    # 30.0f

    sub-float/2addr v0, v3

    invoke-virtual {p1, v1, v2, v0}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return-object p1

    .line 107
    :cond_1c
    :try_start_8
    const-string v1, "town_start"

    const v2, 0x3f266666    # 0.65f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3f733333    # 0.95f

    const v5, 0x3f7d70a4    # 0.99f

    const v6, 0x3f63d70a    # 0.89f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 108
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, v1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v1

    invoke-virtual {v0}, Lcom/cq/popo/core/Matcher$Match;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    const-string v2, "townStart"

    iget v3, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    const/high16 v4, 0x41c80000    # 25.0f

    sub-float/2addr v0, v4

    invoke-virtual {v1, v2, v3, v0}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 109
    const-string v5, "town_left_roof"

    const v6, 0x3c23d70a    # 0.01f

    const v7, 0x3e051eb8    # 0.13f

    const v8, 0x3f733333    # 0.95f

    const v9, 0x3ee66666    # 0.45f

    const v10, 0x3f63d70a    # 0.89f

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_1d

    const-string v0, "leftEnd"

    invoke-virtual {v1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 110
    :cond_1d
    const-string v3, "town_right_trophy"

    const v4, 0x3ee66666    # 0.45f

    const v5, 0x3ed70a3d    # 0.42f

    const v6, 0x3f733333    # 0.95f

    const v7, 0x3f23d70a    # 0.64f

    const v8, 0x3f6b851f    # 0.92f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_1e

    const-string v0, "rightEnd"

    invoke-virtual {v1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 111
    :cond_1e
    invoke-static {p1}, Lcom/cq/popo/core/Recognizer;->townTimers(Lcom/cq/popo/core/RgbImage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1f
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_8

    :cond_20
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/core/Observation$Point;

    .line 112
    const-string v3, "town_popo_face"

    const/16 v5, -0x5f

    const/16 v6, 0x37

    const/16 v7, 0x14

    const/16 v8, 0x7a

    const v9, 0x3f5eb852    # 0.87f

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v9}, Lcom/cq/popo/core/Recognizer;->nearTimer(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v10

    .line 113
    const-string v3, "town_popo_pack"

    const/16 v5, -0x30

    const/16 v6, 0x28

    const/16 v7, 0x30

    const/16 v8, 0x70

    const v9, 0x3f6147ae    # 0.88f

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v9}, Lcom/cq/popo/core/Recognizer;->nearTimer(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;IIIIF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v2

    .line 114
    if-nez v10, :cond_22

    if-eqz v2, :cond_21

    goto :goto_6

    .line 118
    :cond_21
    iget-object v2, p0, Lcom/cq/popo/core/Recognizer;->lastTrustedTimer:Lcom/cq/popo/core/Observation$Point;

    if-eqz v2, :cond_1f

    iget v2, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget-object v3, p0, Lcom/cq/popo/core/Recognizer;->lastTrustedTimer:Lcom/cq/popo/core/Observation$Point;

    iget v3, v3, Lcom/cq/popo/core/Observation$Point;->x:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1f

    iget v0, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    iget-object v2, p0, Lcom/cq/popo/core/Recognizer;->lastTrustedTimer:Lcom/cq/popo/core/Observation$Point;

    iget v2, v2, Lcom/cq/popo/core/Observation$Point;->y:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x40e00000    # 7.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1f

    const-string v0, "timer"

    invoke-virtual {v1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    goto :goto_5

    .line 115
    :cond_22
    :goto_6
    const-string p1, "timer"

    invoke-virtual {v1, p1}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    const-string p1, "popo"

    if-eqz v10, :cond_23

    goto :goto_7

    :cond_23
    move-object v10, v2

    :goto_7
    invoke-direct {p0, v1, p1, v10}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V

    iput-object v0, p0, Lcom/cq/popo/core/Recognizer;->lastTrustedTimer:Lcom/cq/popo/core/Observation$Point;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 120
    :goto_8
    monitor-exit p0

    return-object v1

    .line 122
    :cond_24
    :try_start_9
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit p0

    return-object p1

    .line 95
    :cond_25
    :goto_9
    :try_start_a
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    const-string v1, "judgement"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    monitor-exit p0

    return-object p1

    .line 77
    :cond_26
    :goto_a
    :try_start_b
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object p1

    .line 78
    const-string v4, "prepare"

    const v5, 0x3f23d70a    # 0.64f

    const v6, 0x3f47ae14    # 0.78f

    const v7, 0x3f68f5c3    # 0.91f

    const v8, 0x3f6e147b    # 0.93f

    const v9, 0x3f6147ae    # 0.88f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    .line 79
    if-nez v0, :cond_27

    const-string v4, "prepare_on"

    const v5, 0x3f23d70a    # 0.64f

    const v6, 0x3f47ae14    # 0.78f

    const v7, 0x3f68f5c3    # 0.91f

    const v8, 0x3f6e147b    # 0.93f

    const v9, 0x3f6147ae    # 0.88f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/cq/popo/core/Recognizer;->scaled(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    .line 80
    :cond_27
    const-string v1, "prepare"

    invoke-direct {p0, p1, v1, v0}, Lcom/cq/popo/core/Recognizer;->point(Lcom/cq/popo/core/Observation;Ljava/lang/String;Lcom/cq/popo/core/Matcher$Match;)V

    .line 81
    if-eqz v0, :cond_2a

    .line 82
    invoke-virtual {v0}, Lcom/cq/popo/core/Matcher$Match;->center()Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    const-string v1, "boost"

    iget v3, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    const/high16 v4, 0x42c00000    # 96.0f

    sub-float/2addr v3, v4

    iget v4, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-virtual {p1, v1, v3, v4}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 83
    nop

    :goto_b
    const/4 v1, 0x3

    if-le v2, v1, :cond_28

    goto :goto_c

    .line 84
    :cond_28
    iget v1, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    const/high16 v3, 0x43ba0000    # 372.0f

    sub-float/2addr v1, v3

    iget v3, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    const/high16 v4, 0x43370000    # 183.0f

    sub-float/2addr v3, v4

    add-int/lit8 v4, v2, -0x1

    mul-int/lit8 v4, v4, 0x30

    int-to-float v4, v4

    add-float/2addr v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "stage"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4, v1, v3}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 85
    const/high16 v4, 0x42340000    # 45.0f

    add-float/2addr v1, v4

    float-to-int v1, v1

    float-to-int v3, v3

    invoke-direct {p0, v1, v3}, Lcom/cq/popo/core/Recognizer;->selectedRow(II)Z

    move-result v1

    if-eqz v1, :cond_29

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "stage"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;

    .line 83
    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 88
    :cond_2a
    :goto_c
    const-string v1, "boost_on"

    const v2, 0x3f1c28f6    # 0.61f

    const v3, 0x3f4a3d71    # 0.79f

    const v4, 0x3f3ae148    # 0.73f

    const v5, 0x3f666666    # 0.9f

    const v6, 0x3f6e147b    # 0.93f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cq/popo/core/Recognizer;->find(Ljava/lang/String;FFFFF)Lcom/cq/popo/core/Matcher$Match;

    move-result-object v0

    if-eqz v0, :cond_2b

    const-string v0, "boostOn"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :cond_2b
    monitor-exit p0

    return-object p1

    .line 65
    :cond_2c
    :goto_d
    :try_start_c
    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    invoke-direct {p0, v0}, Lcom/cq/popo/core/Recognizer;->screen(Lcom/cq/popo/core/Observation$Screen;)Lcom/cq/popo/core/Observation;

    move-result-object v0

    const-string v1, "close"

    iget v2, p1, Lcom/cq/popo/core/RgbImage;->width:I

    add-int/lit8 v2, v2, -0x1e

    int-to-float v2, v2

    const/high16 v3, 0x423c0000    # 47.0f

    invoke-virtual {v0, v1, v2, v3}, Lcom/cq/popo/core/Observation;->at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;

    .line 66
    const-string v1, "ticket_word"

    const-string v2, "ticket"

    invoke-direct {p0, v0, v1, v2}, Lcom/cq/popo/core/Recognizer;->addProducts(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "key_word"

    const-string v2, "key"

    invoke-direct {p0, v0, v1, v2}, Lcom/cq/popo/core/Recognizer;->addProducts(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-static {p1}, Lcom/cq/popo/core/Recognizer;->railHash(Lcom/cq/popo/core/RgbImage;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/cq/popo/core/Observation;->railSignature:J

    invoke-static {p1}, Lcom/cq/popo/core/Recognizer;->railPixels(Lcom/cq/popo/core/RgbImage;)[I

    move-result-object p1

    iput-object p1, v0, Lcom/cq/popo/core/Observation;->railPixels:[I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    monitor-exit p0

    return-object v0

    .line 41
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized resetTracking()V
    .locals 1

    monitor-enter p0

    .line 8
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/cq/popo/core/Recognizer;->lastTrustedTimer:Lcom/cq/popo/core/Observation$Point;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 8
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
