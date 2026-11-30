.class public final Lcom/cq/popo/core/RgbImage;
.super Ljava/lang/Object;
.source "RgbImage.java"


# instance fields
.field public final height:I

.field public final pixels:[I

.field public final width:I


# direct methods
.method public constructor <init>(II[I)V
    .locals 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    if-lt p2, v0, :cond_0

    array-length v0, p3

    mul-int v1, p1, p2

    if-ne v0, v1, :cond_0

    .line 8
    iput p1, p0, Lcom/cq/popo/core/RgbImage;->width:I

    iput p2, p0, Lcom/cq/popo/core/RgbImage;->height:I

    iput-object p3, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    .line 9
    return-void

    .line 7
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "image size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static gray(I)I
    .locals 2

    .line 14
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x4d

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    mul-int/lit16 v1, v1, 0x96

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    mul-int/lit8 p0, p0, 0x1d

    add-int/2addr v0, p0

    shr-int/lit8 p0, v0, 0x8

    return p0
.end method


# virtual methods
.method public crop(IIII)Lcom/cq/popo/core/RgbImage;
    .locals 5

    .line 11
    mul-int v0, p3, p4

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_0
    if-lt v1, p4, :cond_0

    .line 12
    new-instance p1, Lcom/cq/popo/core/RgbImage;

    invoke-direct {p1, p3, p4, v0}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    return-object p1

    .line 11
    :cond_0
    iget-object v2, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    add-int v3, p2, v1

    iget v4, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v3, v4

    add-int/2addr v3, p1

    mul-int v4, v1, p3

    invoke-static {v2, v3, v0, v4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public maskRect(IIII)V
    .locals 5

    .line 16
    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    :goto_0
    iget v1, p0, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-static {v1, p4}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lt p2, v1, :cond_0

    .line 17
    return-void

    .line 16
    :cond_0
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_1
    iget v2, p0, Lcom/cq/popo/core/RgbImage;->width:I

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-lt v1, v2, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v3, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v3, p2

    add-int/2addr v3, v1

    const v4, -0xefeff0

    aput v4, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public scale(F)Lcom/cq/popo/core/RgbImage;
    .locals 12

    .line 19
    iget v0, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v2, v2

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    mul-int v3, v0, v2

    new-array v3, v3, [I

    .line 20
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-lt v5, v2, :cond_0

    .line 21
    new-instance p1, Lcom/cq/popo/core/RgbImage;

    invoke-direct {p1, v0, v2, v3}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    return-object p1

    .line 20
    :cond_0
    move v6, v4

    :goto_1
    if-lt v6, v0, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    mul-int v7, v5, v0

    add-int/2addr v7, v6

    iget-object v8, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v9, p0, Lcom/cq/popo/core/RgbImage;->height:I

    sub-int/2addr v9, v1

    int-to-float v10, v5

    div-float/2addr v10, p1

    float-to-int v10, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget v10, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v9, v10

    sub-int/2addr v10, v1

    int-to-float v11, v6

    div-float/2addr v11, p1

    float-to-int v11, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    add-int/2addr v9, v10

    aget v8, v8, v9

    aput v8, v3, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1
.end method
