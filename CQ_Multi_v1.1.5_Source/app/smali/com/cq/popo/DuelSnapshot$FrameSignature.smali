.class final Lcom/cq/popo/DuelSnapshot$FrameSignature;
.super Ljava/lang/Object;
.source "DuelSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/DuelSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FrameSignature"
.end annotation


# static fields
.field private static final COLS:I = 0x3c

.field private static final ROWS:I = 0x1e


# instance fields
.field private final colors:[I


# direct methods
.method constructor <init>([I)V
    .locals 14

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/16 v0, 0x708

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cq/popo/DuelSnapshot$FrameSignature;->colors:[I

    .line 35
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x1e

    if-ge v1, v2, :cond_3

    move v2, v0

    :goto_1
    const/16 v3, 0x3c

    if-ge v2, v3, :cond_2

    .line 36
    invoke-static {v2}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->x(I)I

    move-result v3

    invoke-static {v1}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->y(I)I

    move-result v4

    .line 37
    const/4 v5, -0x3

    move v7, v0

    move v8, v7

    move v9, v8

    move v6, v5

    :goto_2
    const/4 v10, 0x3

    if-gt v6, v10, :cond_1

    move v11, v5

    :goto_3
    if-gt v11, v10, :cond_0

    .line 38
    add-int v12, v4, v6

    mul-int/lit16 v12, v12, 0x492

    add-int/2addr v12, v3

    add-int/2addr v12, v11

    aget v12, p1, v12

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v7, v13

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v8, v13

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v9, v12

    .line 37
    add-int/lit8 v11, v11, 0x3

    goto :goto_3

    :cond_0
    add-int/lit8 v6, v6, 0x3

    goto :goto_2

    .line 40
    :cond_1
    iget-object v3, p0, Lcom/cq/popo/DuelSnapshot$FrameSignature;->colors:[I

    mul-int/lit8 v4, v1, 0x3c

    add-int/2addr v4, v2

    div-int/lit8 v7, v7, 0x9

    shl-int/lit8 v5, v7, 0x10

    div-int/lit8 v8, v8, 0x9

    shl-int/lit8 v6, v8, 0x8

    or-int/2addr v5, v6

    div-int/lit8 v9, v9, 0x9

    or-int/2addr v5, v9

    aput v5, v3, v4

    .line 35
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 42
    :cond_3
    return-void
.end method

.method private static covered(IILandroid/graphics/Rect;II)Z
    .locals 3

    .line 50
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    mul-int/2addr p0, p3

    int-to-float p0, p0

    const v1, 0x44924000    # 1170.0f

    div-float/2addr p0, v1

    mul-int/2addr p1, p4

    int-to-float p1, p1

    const/high16 v2, 0x44070000    # 540.0f

    div-float/2addr p1, v2

    .line 52
    mul-int/lit8 p3, p3, 0x6

    int-to-float p3, p3

    div-float/2addr p3, v1

    mul-int/lit8 p4, p4, 0x6

    int-to-float p4, p4

    div-float/2addr p4, v2

    .line 53
    iget v1, p2, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    sub-float/2addr v1, p3

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_1

    iget v1, p2, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    add-float/2addr v1, p3

    cmpg-float p0, p0, v1

    if-gtz p0, :cond_1

    iget p0, p2, Landroid/graphics/Rect;->top:I

    int-to-float p0, p0

    sub-float/2addr p0, p4

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_1

    iget p0, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p0, p0

    add-float/2addr p0, p4

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 50
    :cond_2
    :goto_0
    return v0
.end method

.method private static stable(II)Z
    .locals 2

    .line 46
    const/16 v0, 0x69

    if-lt p0, v0, :cond_3

    const/16 v0, 0x429

    if-ge p0, v0, :cond_3

    const/16 v0, 0x46

    const/16 v1, 0x1c2

    if-lt p1, v0, :cond_1

    const/16 v0, 0xcd

    if-lt p1, v0, :cond_0

    const/16 v0, 0xff

    if-lt p1, v0, :cond_1

    :cond_0
    if-ge p1, v1, :cond_1

    const/16 v0, 0xd7

    if-lt p0, v0, :cond_1

    const/16 v0, 0x3ca

    if-lt p0, v0, :cond_3

    :cond_1
    const/16 v0, 0x334

    if-lt p0, v0, :cond_2

    const/16 v0, 0x3c0

    if-ge p0, v0, :cond_2

    if-lt p1, v1, :cond_2

    const/16 p0, 0x208

    if-lt p1, p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static x(I)I
    .locals 4

    .line 43
    int-to-double v0, p0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    const-wide v2, 0x4092480000000000L    # 1170.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    div-double/2addr v0, v2

    double-to-int p0, v0

    return p0
.end method

.method private static y(I)I
    .locals 4

    .line 44
    int-to-double v0, p0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    const-wide v2, 0x4080e00000000000L    # 540.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    div-double/2addr v0, v2

    double-to-int p0, v0

    return p0
.end method


# virtual methods
.method changedFrom(Lcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;Landroid/graphics/Rect;II)Z
    .locals 7

    .line 56
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->changedFrom(Lcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;II)Z

    move-result p1

    return p1
.end method

.method changedFrom(Lcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;II)Z
    .locals 17

    .line 59
    move-object/from16 v0, p1

    move/from16 v1, p5

    move/from16 v2, p6

    const/4 v3, 0x0

    if-nez v0, :cond_0

    return v3

    .line 60
    :cond_0
    const/16 v4, 0xc

    new-array v4, v4, [Z

    .line 61
    move v5, v3

    move v6, v5

    move v7, v6

    move v8, v7

    :goto_0
    const/16 v9, 0x1e

    if-ge v5, v9, :cond_7

    move v9, v3

    :goto_1
    const/16 v12, 0x3c

    if-ge v9, v12, :cond_6

    .line 62
    invoke-static {v9}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->x(I)I

    move-result v12

    invoke-static {v5}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->y(I)I

    move-result v13

    .line 63
    invoke-static {v12, v13}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->stable(II)Z

    move-result v14

    if-eqz v14, :cond_5

    move-object/from16 v14, p2

    invoke-static {v12, v13, v14, v1, v2}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->covered(IILandroid/graphics/Rect;II)Z

    move-result v15

    if-nez v15, :cond_4

    move-object/from16 v15, p3

    invoke-static {v12, v13, v15, v1, v2}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->covered(IILandroid/graphics/Rect;II)Z

    move-result v16

    if-nez v16, :cond_3

    move-object/from16 v3, p4

    invoke-static {v12, v13, v3, v1, v2}, Lcom/cq/popo/DuelSnapshot$FrameSignature;->covered(IILandroid/graphics/Rect;II)Z

    move-result v12

    if-eqz v12, :cond_1

    const/4 v1, 0x1

    move-object/from16 v11, p0

    goto :goto_3

    .line 64
    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 65
    iget-object v12, v0, Lcom/cq/popo/DuelSnapshot$FrameSignature;->colors:[I

    mul-int/lit8 v13, v5, 0x3c

    add-int/2addr v13, v9

    aget v12, v12, v13

    move-object/from16 v11, p0

    iget-object v10, v11, Lcom/cq/popo/DuelSnapshot$FrameSignature;->colors:[I

    aget v10, v10, v13

    .line 66
    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v0, v10, 0x10

    and-int/lit16 v0, v0, 0xff

    sub-int/2addr v13, v0

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v0

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v1, v10, 0x8

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v13, v1

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    and-int/lit16 v1, v12, 0xff

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 67
    const/16 v1, 0x50

    if-le v0, v1, :cond_2

    add-int/lit8 v7, v7, 0x1

    div-int/lit8 v0, v5, 0xa

    const/4 v1, 0x4

    mul-int/2addr v0, v1

    div-int/lit8 v1, v9, 0xf

    add-int/2addr v0, v1

    aget-boolean v1, v4, v0

    if-nez v1, :cond_2

    const/4 v1, 0x1

    aput-boolean v1, v4, v0

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_2
    const/4 v1, 0x1

    goto :goto_3

    .line 63
    :cond_3
    const/4 v1, 0x1

    move-object/from16 v11, p0

    move-object/from16 v3, p4

    goto :goto_3

    :cond_4
    move-object/from16 v11, p0

    goto :goto_2

    :cond_5
    move-object/from16 v11, p0

    move-object/from16 v14, p2

    :goto_2
    move-object/from16 v15, p3

    move-object/from16 v3, p4

    const/4 v1, 0x1

    .line 61
    :goto_3
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p1

    move/from16 v1, p5

    const/4 v3, 0x0

    goto/16 :goto_1

    :cond_6
    move-object/from16 v11, p0

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v3, p4

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p1

    move/from16 v1, p5

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 69
    :cond_7
    const/4 v1, 0x1

    const/16 v0, 0x60

    if-lt v6, v0, :cond_8

    int-to-double v2, v7

    int-to-double v4, v6

    const-wide v6, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v4, v6

    cmpl-double v0, v2, v4

    if-ltz v0, :cond_8

    const/4 v0, 0x4

    if-lt v8, v0, :cond_8

    move v3, v1

    goto :goto_4

    :cond_8
    const/4 v3, 0x0

    :goto_4
    return v3
.end method
