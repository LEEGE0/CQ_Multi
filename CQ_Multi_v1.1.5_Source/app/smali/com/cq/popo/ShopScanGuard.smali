.class final Lcom/cq/popo/ShopScanGuard;
.super Ljava/lang/Object;
.source "ShopScanGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/ShopScanGuard$Sample;
    }
.end annotation


# static fields
.field static final FALLBACK_CLOSE_X:F = 1017.0f

.field static final FALLBACK_CLOSE_Y:F = 72.0f

.field static final FORCED:Ljava/lang/String; = "\uc0c1\uc810 \ud0d0\uc0c9 \uc2dc\uac04\u00b7\ud69f\uc218 \ud55c\ub3c4 \u00b7 \uc0c1\uc778\ucc3d \ub2eb\uae30 \uc9c4\ud589"

.field static final MAX_CANCELLED_SWIPES:I = 0x4

.field static final MAX_RESET_SWIPES:I = 0x6

.field static final MAX_SCAN_SWIPES:I = 0x14

.field static final MAX_UNKNOWN_CLOSES:I = 0x3

.field static final MAX_VISIT_MS:J = 0x249f0L

.field static final UNKNOWN_CLOSE:Ljava/lang/String; = "\uc0c1\uc810 \ud654\uba74 \uc778\uc2dd \uc9c0\uc5f0 \u00b7 \uc0c1\uc778\ucc3d \ub2eb\uae30"

.field static final UNKNOWN_CLOSE_MS:J = 0x4e20L


# instance fields
.field private anchor:Lcom/cq/popo/ShopScanGuard$Sample;

.field private anchorPixels:[I

.field private anchorSignature:J

.field private cancelledSwipes:I

.field private closeX:F

.field private closeY:F

.field private closedBehindCore:Z

.field private current:Lcom/cq/popo/ShopScanGuard$Sample;

.field private forced:Z

.field private forcedReset:Z

.field private lastNote:Ljava/lang/String;

.field private lastShopAt:J

.field private lastSwipe:Lcom/cq/popo/core/Action;

.field private resetSwipes:I

.field private scanSwipes:I

.field private scanning:Z

.field private unknownCloses:I

.field private visit:Z

.field private visitStart:J


# direct methods
.method constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->closeX:F

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->closeY:F

    .line 101
    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    return-void
.end method

.method static capture(Lcom/cq/popo/core/RgbImage;F)Lcom/cq/popo/ShopScanGuard$Sample;
    .locals 14

    .line 73
    if-eqz p0, :cond_4

    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    if-lez v0, :cond_4

    iget v0, p0, Lcom/cq/popo/core/RgbImage;->height:I

    if-gtz v0, :cond_0

    goto/16 :goto_3

    .line 74
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x80

    aput v2, v0, v1

    const/4 v3, 0x0

    const/4 v4, 0x4

    aput v4, v0, v3

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    .line 75
    nop

    .line 76
    move v5, v3

    :goto_0
    if-ge v5, v2, :cond_3

    .line 79
    iget v6, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v6, v6

    const v7, 0x3ee147ae    # 0.44f

    int-to-float v8, v5

    mul-float/2addr v8, v7

    const/high16 v7, 0x42fe0000    # 127.0f

    div-float/2addr v8, v7

    const v7, 0x3f0a3d71    # 0.54f

    add-float/2addr v8, v7

    mul-float/2addr v6, v8

    sub-float/2addr v6, p1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 80
    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    sub-int/2addr v7, v1

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 81
    move v7, v3

    :goto_1
    const/16 v8, 0x20

    const/16 v9, 0x8

    if-ge v7, v8, :cond_1

    .line 82
    iget v8, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v8, v8

    const v10, 0x3ecf5c29    # 0.405f

    int-to-float v11, v7

    mul-float/2addr v11, v10

    const/high16 v10, 0x41f80000    # 31.0f

    div-float/2addr v11, v10

    const v10, 0x3e5c28f6    # 0.215f

    add-float/2addr v11, v10

    mul-float/2addr v8, v11

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 83
    iget v10, p0, Lcom/cq/popo/core/RgbImage;->height:I

    sub-int/2addr v10, v1

    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 84
    iget-object v10, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v11, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v8, v11

    add-int/2addr v8, v6

    aget v8, v10, v8

    .line 85
    div-int/lit8 v10, v7, 0x8

    aget-object v10, v0, v10

    aget v11, v10, v5

    shr-int/lit8 v12, v8, 0x10

    and-int/lit16 v12, v12, 0xff

    mul-int/lit8 v12, v12, 0x4d

    shr-int/lit8 v13, v8, 0x8

    and-int/lit16 v13, v13, 0xff

    mul-int/lit16 v13, v13, 0x96

    add-int/2addr v12, v13

    and-int/lit16 v8, v8, 0xff

    mul-int/lit8 v8, v8, 0x1d

    add-int/2addr v12, v8

    shr-int/lit8 v8, v12, 0x8

    int-to-float v8, v8

    add-float/2addr v11, v8

    aput v11, v10, v5

    .line 81
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 87
    :cond_1
    move v6, v3

    :goto_2
    if-ge v6, v4, :cond_2

    aget-object v7, v0, v6

    aget v8, v7, v5

    int-to-float v10, v9

    div-float/2addr v8, v10

    aput v8, v7, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 76
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 89
    :cond_3
    new-instance p1, Lcom/cq/popo/ShopScanGuard$Sample;

    iget v1, p0, Lcom/cq/popo/core/RgbImage;->width:I

    iget p0, p0, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-direct {p1, v0, v1, p0}, Lcom/cq/popo/ShopScanGuard$Sample;-><init>([[FII)V

    return-object p1

    .line 73
    :cond_4
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private endVisit()V
    .locals 4

    .line 110
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cq/popo/ShopScanGuard;->current:Lcom/cq/popo/ShopScanGuard$Sample;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/cq/popo/ShopScanGuard;->visitStart:J

    iput-wide v2, p0, Lcom/cq/popo/ShopScanGuard;->lastShopAt:J

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->unknownCloses:I

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->cancelledSwipes:I

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->scanSwipes:I

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->resetSwipes:I

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->scanning:Z

    .line 111
    iput-object v1, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    iput-object v1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    iput-wide v2, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->closeY:F

    iput v0, p0, Lcom/cq/popo/ShopScanGuard;->closeX:F

    iput-object v1, p0, Lcom/cq/popo/ShopScanGuard;->lastSwipe:Lcom/cq/popo/core/Action;

    .line 112
    return-void
.end method

.method private force(Ljava/lang/String;)V
    .locals 2

    .line 165
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "forced="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " resetSwipes="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/ShopScanGuard;->resetSwipes:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " scanSwipes="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/ShopScanGuard;->scanSwipes:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " cancelled="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/ShopScanGuard;->cancelledSwipes:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    .line 166
    return-void
.end method

.method private static merchantScreen(Lcom/cq/popo/core/Observation$Screen;)Z
    .locals 1

    .line 119
    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method afterCore(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Action;J)Lcom/cq/popo/core/Action;
    .locals 6

    .line 174
    iget-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    if-eqz v0, :cond_11

    if-nez p2, :cond_0

    goto/16 :goto_7

    .line 175
    :cond_0
    iget-object v0, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    .line 176
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_c

    iget-object v1, p2, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v4, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-ne v1, v4, :cond_c

    .line 177
    iget p3, p2, Lcom/cq/popo/core/Action;->x2:F

    iget p4, p2, Lcom/cq/popo/core/Action;->x:F

    cmpg-float p3, p3, p4

    if-gez p3, :cond_1

    move p3, v3

    goto :goto_0

    :cond_1
    move p3, v2

    .line 178
    :goto_0
    if-eqz p3, :cond_2

    iput-boolean v3, p0, Lcom/cq/popo/ShopScanGuard;->scanning:Z

    .line 179
    :cond_2
    if-eqz p3, :cond_3

    iget p4, p0, Lcom/cq/popo/ShopScanGuard;->scanSwipes:I

    add-int/2addr p4, v3

    iput p4, p0, Lcom/cq/popo/ShopScanGuard;->scanSwipes:I

    goto :goto_1

    :cond_3
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->scanning:Z

    if-nez p4, :cond_4

    iget p4, p0, Lcom/cq/popo/ShopScanGuard;->resetSwipes:I

    add-int/2addr p4, v3

    iput p4, p0, Lcom/cq/popo/ShopScanGuard;->resetSwipes:I

    .line 180
    :cond_4
    :goto_1
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-nez p4, :cond_5

    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->scanning:Z

    if-nez p4, :cond_5

    iget p4, p0, Lcom/cq/popo/ShopScanGuard;->resetSwipes:I

    const/4 v0, 0x6

    if-le p4, v0, :cond_5

    .line 182
    iput-boolean v3, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    iput-boolean v3, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "forced=reset-swipes resetSwipes="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget v0, p0, Lcom/cq/popo/ShopScanGuard;->resetSwipes:I

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    .line 184
    :cond_5
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-eqz p4, :cond_6

    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    if-eqz p4, :cond_6

    if-eqz p3, :cond_6

    .line 186
    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    iget-object p4, p0, Lcom/cq/popo/ShopScanGuard;->current:Lcom/cq/popo/ShopScanGuard$Sample;

    iput-object p4, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    .line 188
    :cond_6
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-nez p4, :cond_7

    iget p4, p0, Lcom/cq/popo/ShopScanGuard;->scanSwipes:I

    const/16 v0, 0x14

    if-le p4, v0, :cond_7

    const-string p4, "scan-swipes"

    invoke-direct {p0, p4}, Lcom/cq/popo/ShopScanGuard;->force(Ljava/lang/String;)V

    .line 189
    :cond_7
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-nez p4, :cond_b

    iget p4, p2, Lcom/cq/popo/core/Action;->x2:F

    iget v0, p2, Lcom/cq/popo/core/Action;->x:F

    sub-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p4

    iget v0, p1, Lcom/cq/popo/core/Observation;->height:F

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    cmpg-float p4, p4, v0

    if-gez p4, :cond_b

    .line 192
    iget p4, p2, Lcom/cq/popo/core/Action;->x:F

    iget v0, p2, Lcom/cq/popo/core/Action;->x2:F

    add-float/2addr p4, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p4, v0

    iget v1, p1, Lcom/cq/popo/core/Observation;->height:F

    const v2, 0x3eca3d71    # 0.395f

    mul-float/2addr v1, v2

    div-float/2addr v1, v0

    iget p1, p1, Lcom/cq/popo/core/Observation;->height:F

    const v0, 0x3ea8f5c3    # 0.33f

    mul-float/2addr p1, v0

    .line 193
    if-eqz p3, :cond_8

    add-float v0, p4, v1

    goto :goto_2

    :cond_8
    sub-float v0, p4, v1

    :goto_2
    if-eqz p3, :cond_9

    sub-float/2addr p4, v1

    goto :goto_3

    :cond_9
    add-float/2addr p4, v1

    :goto_3
    iget-object p2, p2, Lcom/cq/popo/core/Action;->message:Ljava/lang/String;

    invoke-static {v0, p1, p4, p1, p2}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p2

    .line 194
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_a

    const-string p3, ""

    goto :goto_4

    :cond_a
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_4
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "retry=full-lane"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    .line 196
    :cond_b
    iput-object p2, p0, Lcom/cq/popo/ShopScanGuard;->lastSwipe:Lcom/cq/popo/core/Action;

    .line 197
    return-object p2

    .line 199
    :cond_c
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, p1, :cond_d

    iget-boolean p1, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    if-eqz p1, :cond_d

    iget-object p1, p2, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    if-ne p1, v1, :cond_d

    .line 202
    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->current:Lcom/cq/popo/ShopScanGuard$Sample;

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    .line 204
    :cond_d
    sget-object p1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, p1, :cond_10

    iget-object p1, p2, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v0, Lcom/cq/popo/core/Action$Kind;->NONE:Lcom/cq/popo/core/Action$Kind;

    if-ne p1, v0, :cond_10

    iget-wide v0, p0, Lcom/cq/popo/ShopScanGuard;->lastShopAt:J

    sub-long v0, p3, v0

    const-wide/16 v4, 0x4e20

    cmp-long p1, v0, v4

    if-ltz p1, :cond_10

    iget p1, p0, Lcom/cq/popo/ShopScanGuard;->unknownCloses:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_10

    .line 205
    iget p1, p0, Lcom/cq/popo/ShopScanGuard;->unknownCloses:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/cq/popo/ShopScanGuard;->unknownCloses:I

    iput-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->lastShopAt:J

    iput-boolean v3, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    iput-boolean v3, p0, Lcom/cq/popo/ShopScanGuard;->closedBehindCore:Z

    .line 206
    iget p1, p0, Lcom/cq/popo/ShopScanGuard;->closeX:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_e

    iget p1, p0, Lcom/cq/popo/ShopScanGuard;->closeX:F

    goto :goto_5

    :cond_e
    const p1, 0x447e4000    # 1017.0f

    :goto_5
    iget p3, p0, Lcom/cq/popo/ShopScanGuard;->closeY:F

    cmpl-float p2, p3, p2

    if-lez p2, :cond_f

    iget p2, p0, Lcom/cq/popo/ShopScanGuard;->closeY:F

    goto :goto_6

    :cond_f
    const/high16 p2, 0x42900000    # 72.0f

    .line 207
    :goto_6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "unknown-close attempt="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget p4, p0, Lcom/cq/popo/ShopScanGuard;->unknownCloses:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " x="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " y="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    .line 209
    new-instance p3, Lcom/cq/popo/core/Observation$Point;

    invoke-direct {p3, p1, p2}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    const-string p1, "\uc0c1\uc810 \ud654\uba74 \uc778\uc2dd \uc9c0\uc5f0 \u00b7 \uc0c1\uc778\ucc3d \ub2eb\uae30"

    const-string p2, "close"

    invoke-static {p2, p3, p1}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 211
    :cond_10
    return-object p2

    .line 174
    :cond_11
    :goto_7
    return-object p2
.end method

.method beforeCore(Lcom/cq/popo/core/Controller;Lcom/cq/popo/core/Observation;Lcom/cq/popo/ShopScanGuard$Sample;ZFJ)V
    .locals 5

    .line 124
    iget-object v0, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    .line 125
    invoke-virtual {p1}, Lcom/cq/popo/core/Controller;->waitingForTimer()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->closedBehindCore:Z

    .line 126
    :cond_0
    invoke-static {v0}, Lcom/cq/popo/ShopScanGuard;->merchantScreen(Lcom/cq/popo/core/Observation$Screen;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-boolean p1, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/cq/popo/ShopScanGuard;->endVisit()V

    :cond_1
    return-void

    .line 127
    :cond_2
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    const/4 v3, 0x1

    if-ne v0, v1, :cond_3

    move v1, v3

    goto :goto_0

    :cond_3
    move v1, v2

    .line 128
    :goto_0
    iget-boolean v4, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    if-nez v4, :cond_5

    if-nez v1, :cond_4

    if-eqz p4, :cond_5

    .line 129
    :cond_4
    invoke-direct {p0}, Lcom/cq/popo/ShopScanGuard;->endVisit()V

    iput-boolean v3, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    iput-wide p6, p0, Lcom/cq/popo/ShopScanGuard;->visitStart:J

    iput-wide p6, p0, Lcom/cq/popo/ShopScanGuard;->lastShopAt:J

    .line 130
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->closedBehindCore:Z

    if-eqz p4, :cond_5

    const-string p4, "reopened-after-close"

    invoke-direct {p0, p4}, Lcom/cq/popo/ShopScanGuard;->force(Ljava/lang/String;)V

    .line 132
    :cond_5
    iget-boolean p4, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    if-nez p4, :cond_6

    return-void

    .line 135
    :cond_6
    if-nez v1, :cond_7

    sget-object p4, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, p4, :cond_8

    :cond_7
    iput-wide p6, p0, Lcom/cq/popo/ShopScanGuard;->lastShopAt:J

    .line 136
    :cond_8
    const/4 p4, 0x0

    if-eqz v1, :cond_9

    move-object v0, p3

    goto :goto_1

    :cond_9
    move-object v0, p4

    :goto_1
    iput-object v0, p0, Lcom/cq/popo/ShopScanGuard;->current:Lcom/cq/popo/ShopScanGuard$Sample;

    .line 137
    invoke-virtual {p1}, Lcom/cq/popo/core/Controller;->waitingForTimer()Z

    move-result p1

    if-eqz p1, :cond_a

    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    iput-boolean v2, p0, Lcom/cq/popo/ShopScanGuard;->forcedReset:Z

    .line 138
    :cond_a
    iget-boolean p1, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-nez p1, :cond_b

    iget-wide v2, p0, Lcom/cq/popo/ShopScanGuard;->visitStart:J

    sub-long/2addr p6, v2

    const-wide/32 v2, 0x249f0

    cmp-long p1, p6, v2

    if-ltz p1, :cond_b

    const-string p1, "visit-time"

    invoke-direct {p0, p1}, Lcom/cq/popo/ShopScanGuard;->force(Ljava/lang/String;)V

    .line 139
    :cond_b
    if-nez v1, :cond_c

    return-void

    .line 140
    :cond_c
    const-string p1, "close"

    invoke-virtual {p2, p1}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object p1

    .line 141
    if-eqz p1, :cond_d

    iget p6, p1, Lcom/cq/popo/core/Observation$Point;->x:F

    sub-float/2addr p6, p5

    const p5, 0x44924000    # 1170.0f

    mul-float/2addr p6, p5

    iget p5, p2, Lcom/cq/popo/core/Observation;->width:F

    const/high16 p7, 0x3f800000    # 1.0f

    invoke-static {p7, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    div-float/2addr p6, p5

    iput p6, p0, Lcom/cq/popo/ShopScanGuard;->closeX:F

    iget p1, p1, Lcom/cq/popo/core/Observation$Point;->y:F

    const/high16 p5, 0x44070000    # 540.0f

    mul-float/2addr p1, p5

    iget p5, p2, Lcom/cq/popo/core/Observation;->height:F

    invoke-static {p7, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    div-float/2addr p1, p5

    iput p1, p0, Lcom/cq/popo/ShopScanGuard;->closeY:F

    .line 142
    :cond_d
    iget-boolean p1, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-eqz p1, :cond_14

    .line 145
    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    if-nez p1, :cond_11

    iget-object p1, p2, Lcom/cq/popo/core/Observation;->railPixels:[I

    if-eqz p1, :cond_e

    goto :goto_2

    .line 148
    :cond_e
    iget-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    const-wide/16 p5, 0x0

    cmp-long p1, p3, p5

    if-nez p1, :cond_f

    iget-wide p3, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    cmp-long p1, p3, p5

    if-eqz p1, :cond_13

    .line 149
    :cond_f
    iget-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    cmp-long p1, p3, p5

    if-nez p1, :cond_10

    iget-wide p3, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    .line 150
    :cond_10
    iget-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    iput-wide p3, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    goto :goto_3

    .line 146
    :cond_11
    :goto_2
    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    if-nez p1, :cond_12

    iget-object p1, p2, Lcom/cq/popo/core/Observation;->railPixels:[I

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    iget-wide p3, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    .line 147
    :cond_12
    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    iput-object p1, p2, Lcom/cq/popo/core/Observation;->railPixels:[I

    iget-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    iput-wide p3, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    .line 152
    :cond_13
    :goto_3
    return-void

    .line 154
    :cond_14
    if-nez p3, :cond_15

    iput-object p4, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    iget-object p1, p2, Lcom/cq/popo/core/Observation;->railPixels:[I

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    iget-wide p1, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    return-void

    .line 155
    :cond_15
    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    invoke-virtual {p1, p3}, Lcom/cq/popo/ShopScanGuard$Sample;->stationary(Lcom/cq/popo/ShopScanGuard$Sample;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 156
    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    iput-object p1, p2, Lcom/cq/popo/core/Observation;->railPixels:[I

    iget-wide p3, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    iput-wide p3, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    .line 157
    const-string p1, "rail=stationary"

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    .line 158
    return-void

    .line 160
    :cond_16
    iget-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    if-eqz p1, :cond_17

    const-string p1, "rail=moved"

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    .line 161
    :cond_17
    iput-object p3, p0, Lcom/cq/popo/ShopScanGuard;->anchor:Lcom/cq/popo/ShopScanGuard$Sample;

    iget-object p1, p2, Lcom/cq/popo/core/Observation;->railPixels:[I

    iput-object p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorPixels:[I

    iget-wide p1, p2, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide p1, p0, Lcom/cq/popo/ShopScanGuard;->anchorSignature:J

    .line 162
    return-void
.end method

.method canonicalTap(Lcom/cq/popo/core/Action;)Z
    .locals 2

    .line 220
    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    if-ne v0, v1, :cond_0

    const-string v0, "\uc0c1\uc810 \ud654\uba74 \uc778\uc2dd \uc9c0\uc5f0 \u00b7 \uc0c1\uc778\ucc3d \ub2eb\uae30"

    iget-object p1, p1, Lcom/cq/popo/core/Action;->message:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method forced()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    return v0
.end method

.method note()Ljava/lang/String;
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, p0, Lcom/cq/popo/ShopScanGuard;->lastNote:Ljava/lang/String;

    return-object v0
.end method

.method onFinished(Lcom/cq/popo/core/Action;Z)V
    .locals 1

    .line 224
    iget-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/cq/popo/ShopScanGuard;->lastSwipe:Lcom/cq/popo/core/Action;

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 225
    :cond_0
    if-eqz p2, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/cq/popo/ShopScanGuard;->cancelledSwipes:I

    return-void

    .line 226
    :cond_1
    iget p1, p0, Lcom/cq/popo/ShopScanGuard;->cancelledSwipes:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/cq/popo/ShopScanGuard;->cancelledSwipes:I

    .line 227
    iget-boolean p1, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-nez p1, :cond_2

    iget p1, p0, Lcom/cq/popo/ShopScanGuard;->cancelledSwipes:I

    const/4 p2, 0x4

    if-lt p1, p2, :cond_2

    const-string p1, "cancelled-swipes"

    invoke-direct {p0, p1}, Lcom/cq/popo/ShopScanGuard;->force(Ljava/lang/String;)V

    .line 228
    :cond_2
    return-void

    .line 224
    :cond_3
    :goto_0
    return-void
.end method

.method reset()V
    .locals 1

    .line 108
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->closedBehindCore:Z

    invoke-direct {p0}, Lcom/cq/popo/ShopScanGuard;->endVisit()V

    return-void
.end method

.method virtual(Lcom/cq/popo/core/Observation;Lcom/cq/popo/core/Action;)Z
    .locals 1

    .line 216
    iget-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->forced:Z

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    iget-object p1, p2, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object p2, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method visiting()Z
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/cq/popo/ShopScanGuard;->visit:Z

    return v0
.end method
