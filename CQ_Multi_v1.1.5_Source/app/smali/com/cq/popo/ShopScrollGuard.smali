.class final Lcom/cq/popo/ShopScrollGuard;
.super Ljava/lang/Object;
.source "ShopScrollGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/ShopScrollGuard$Probe;,
        Lcom/cq/popo/ShopScrollGuard$Sample;,
        Lcom/cq/popo/ShopScrollGuard$Drag;
    }
.end annotation


# static fields
.field private static final CAPTURE_GAP_MS:J = 0x3a98L

.field static final RETRY:Ljava/lang/String; = "\uc0c1\ud488\ubaa9\ub85d \uc774\ub3d9 \uc7ac\ud655\uc778 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"


# instance fields
.field private awaiting:Lcom/cq/popo/core/Action;

.field private awaitingKind:Lcom/cq/popo/ShopScrollGuard$Probe;

.field private candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

.field private candidateForward:Z

.field private captureDeadline:J

.field private coreAction:Lcom/cq/popo/core/Action;

.field private corePixels:[I

.field private coreSignature:J

.field private edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

.field private override:Lcom/cq/popo/core/Action;

.field private probeAction:Lcom/cq/popo/core/Action;

.field private probeKind:Lcom/cq/popo/ShopScrollGuard$Probe;

.field private proofForward:Z

.field private recovery:I

.field private returnCorrections:I

.field private source:Lcom/cq/popo/ShopScrollGuard$Sample;

.field private sourceAt:J


# direct methods
.method constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    sget-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->awaitingKind:Lcom/cq/popo/ShopScrollGuard$Probe;

    sget-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->probeKind:Lcom/cq/popo/ShopScrollGuard$Probe;

    return-void
.end method

.method private cancelCore(Lcom/cq/popo/core/Controller;)V
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Controller;->onActionCancelled(Lcom/cq/popo/core/Action;)V

    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/ShopScrollGuard;->clearCore()V

    return-void
.end method

.method static capture(Lcom/cq/popo/core/RgbImage;F)Lcom/cq/popo/ShopScrollGuard$Sample;
    .locals 8

    .line 66
    const/16 v0, 0x1e00

    new-array v0, v0, [I

    .line 67
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x30

    if-ge v2, v3, :cond_1

    move v3, v1

    :goto_1
    const/16 v4, 0xa0

    if-ge v3, v4, :cond_0

    .line 68
    iget v4, p0, Lcom/cq/popo/core/RgbImage;->width:I

    int-to-float v4, v4

    const v5, 0x3ee147ae    # 0.44f

    int-to-float v6, v3

    mul-float/2addr v6, v5

    const/high16 v5, 0x431f0000    # 159.0f

    div-float/2addr v6, v5

    const v5, 0x3f0a3d71    # 0.54f

    add-float/2addr v6, v5

    mul-float/2addr v4, v6

    sub-float/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 69
    iget v5, p0, Lcom/cq/popo/core/RgbImage;->height:I

    int-to-float v5, v5

    const v6, 0x3ebae148    # 0.365f

    int-to-float v7, v2

    mul-float/2addr v7, v6

    const/high16 v6, 0x423c0000    # 47.0f

    div-float/2addr v7, v6

    const v6, 0x3e666666    # 0.225f

    add-float/2addr v7, v6

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 70
    iget v6, p0, Lcom/cq/popo/core/RgbImage;->width:I

    add-int/lit8 v6, v6, -0x1

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v6, p0, Lcom/cq/popo/core/RgbImage;->height:I

    add-int/lit8 v6, v6, -0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 71
    iget-object v6, p0, Lcom/cq/popo/core/RgbImage;->pixels:[I

    iget v7, p0, Lcom/cq/popo/core/RgbImage;->width:I

    mul-int/2addr v5, v7

    add-int/2addr v5, v4

    aget v4, v6, v5

    .line 72
    mul-int/lit16 v5, v2, 0xa0

    add-int/2addr v5, v3

    shr-int/lit8 v6, v4, 0x10

    and-int/lit16 v6, v6, 0xff

    mul-int/lit8 v6, v6, 0x4d

    shr-int/lit8 v7, v4, 0x8

    and-int/lit16 v7, v7, 0xff

    mul-int/lit16 v7, v7, 0x96

    add-int/2addr v6, v7

    and-int/lit16 v4, v4, 0xff

    mul-int/lit8 v4, v4, 0x1d

    add-int/2addr v6, v4

    shr-int/lit8 v4, v6, 0x8

    aput v4, v0, v5

    .line 67
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 74
    :cond_1
    new-instance v1, Lcom/cq/popo/ShopScrollGuard$Sample;

    iget v2, p0, Lcom/cq/popo/core/RgbImage;->width:I

    iget p0, p0, Lcom/cq/popo/core/RgbImage;->height:I

    invoke-direct {v1, v0, v2, p0, p1}, Lcom/cq/popo/ShopScrollGuard$Sample;-><init>([IIIF)V

    return-object v1
.end method

.method private clearCore()V
    .locals 1

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->corePixels:[I

    return-void
.end method

.method private coreChanged(Lcom/cq/popo/core/Observation;)Z
    .locals 10

    .line 90
    iget-object v0, p1, Lcom/cq/popo/core/Observation;->railPixels:[I

    .line 91
    iget-object v1, p0, Lcom/cq/popo/ShopScrollGuard;->corePixels:[I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/cq/popo/ShopScrollGuard;->corePixels:[I

    array-length v1, v1

    array-length v4, v0

    if-eq v1, v4, :cond_0

    goto :goto_2

    .line 92
    :cond_0
    nop

    .line 93
    const-wide/16 v4, 0x0

    move p1, v3

    move v1, p1

    :goto_0
    array-length v6, v0

    if-ge p1, v6, :cond_2

    iget-object v6, p0, Lcom/cq/popo/ShopScrollGuard;->corePixels:[I

    aget v6, v6, p1

    aget v7, v0, p1

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-long v7, v6

    add-long/2addr v4, v7

    const/16 v7, 0x12

    if-le v6, v7, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 94
    :cond_2
    array-length p1, v0

    int-to-long v6, p1

    const-wide/16 v8, 0x3

    mul-long/2addr v6, v8

    cmp-long p1, v4, v6

    if-gez p1, :cond_4

    int-to-double v4, v1

    array-length p1, v0

    int-to-double v0, p1

    const-wide v6, 0x3f9999999999999aL    # 0.025

    mul-double/2addr v0, v6

    cmpl-double p1, v4, v0

    if-ltz p1, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    :cond_4
    :goto_1
    return v2

    .line 91
    :cond_5
    :goto_2
    iget-wide v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreSignature:J

    iget-wide v4, p1, Lcom/cq/popo/core/Observation;->railSignature:J

    cmp-long p1, v0, v4

    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    move v2, v3

    :goto_3
    return v2
.end method

.method private probe(Lcom/cq/popo/ShopScrollGuard$Probe;Lcom/cq/popo/ShopScrollGuard$Sample;)Lcom/cq/popo/core/Action;
    .locals 3

    .line 103
    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->probeKind:Lcom/cq/popo/ShopScrollGuard$Probe;

    .line 104
    iget v0, p2, Lcom/cq/popo/ShopScrollGuard$Sample;->width:I

    int-to-float v0, v0

    const v1, 0x3f3ae148    # 0.73f

    mul-float/2addr v0, v1

    iget v1, p2, Lcom/cq/popo/ShopScrollGuard$Sample;->width:I

    int-to-float v1, v1

    const v2, 0x3f68f5c3    # 0.91f

    mul-float/2addr v1, v2

    iget p2, p2, Lcom/cq/popo/ShopScrollGuard$Sample;->height:I

    int-to-float p2, p2

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr p2, v2

    .line 105
    sget-object v2, Lcom/cq/popo/ShopScrollGuard$Probe;->REVERSE:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-ne p1, v2, :cond_1

    iget-boolean p1, p0, Lcom/cq/popo/ShopScrollGuard;->candidateForward:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    iget-boolean p1, p0, Lcom/cq/popo/ShopScrollGuard;->candidateForward:Z

    .line 106
    :goto_0
    if-eqz p1, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    const-string p1, "\uc0c1\ud488\ubaa9\ub85d \uc774\ub3d9 \uc7ac\ud655\uc778 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    invoke-static {v2, p2, v0, p2, p1}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->probeAction:Lcom/cq/popo/core/Action;

    .line 107
    iget-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->probeAction:Lcom/cq/popo/core/Action;

    return-object p1
.end method

.method private resume(Lcom/cq/popo/core/Controller;Lcom/cq/popo/core/Observation;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lcom/cq/popo/ShopScrollGuard;->coreChanged(Lcom/cq/popo/core/Observation;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/ShopScrollGuard;->clearCore()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=core-rail-changed"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 100
    :cond_0
    invoke-direct {p0, p1}, Lcom/cq/popo/ShopScrollGuard;->cancelCore(Lcom/cq/popo/core/Controller;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=unverified-probe"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method beforeNext(Lcom/cq/popo/core/Controller;Lcom/cq/popo/core/Observation;Lcom/cq/popo/ShopScrollGuard$Sample;JJ)Ljava/lang/String;
    .locals 8

    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    .line 113
    iget-object v1, p2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-eq v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/ShopScrollGuard;->interrupt()V

    return-object v0

    .line 114
    :cond_0
    iget-wide v1, p0, Lcom/cq/popo/ShopScrollGuard;->captureDeadline:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    iget-wide v6, p0, Lcom/cq/popo/ShopScrollGuard;->captureDeadline:J

    cmp-long p6, p6, v6

    if-lez p6, :cond_1

    move p6, v5

    goto :goto_0

    :cond_1
    move p6, v2

    :goto_0
    iput-wide v3, p0, Lcom/cq/popo/ShopScrollGuard;->captureDeadline:J

    if-eqz p6, :cond_2

    invoke-virtual {p0}, Lcom/cq/popo/ShopScrollGuard;->interrupt()V

    .line 115
    :cond_2
    iget-object p6, p0, Lcom/cq/popo/ShopScrollGuard;->awaiting:Lcom/cq/popo/core/Action;

    if-nez p6, :cond_5

    iget-object p4, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    if-nez p4, :cond_3

    goto :goto_2

    :cond_3
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, " reason=interrupted offset="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    if-nez p3, :cond_4

    const-string p3, "none"

    goto :goto_1

    :cond_4
    iget p3, p3, Lcom/cq/popo/ShopScrollGuard$Sample;->offset:F

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    :goto_1
    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/cq/popo/ShopScrollGuard;->resume(Lcom/cq/popo/core/Controller;Lcom/cq/popo/core/Observation;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0

    .line 116
    :cond_5
    iget-object p6, p0, Lcom/cq/popo/ShopScrollGuard;->awaiting:Lcom/cq/popo/core/Action;

    iget-object p7, p0, Lcom/cq/popo/ShopScrollGuard;->source:Lcom/cq/popo/ShopScrollGuard$Sample;

    iget-wide v6, p0, Lcom/cq/popo/ShopScrollGuard;->sourceAt:J

    sub-long/2addr p4, v6

    iget-object v1, p0, Lcom/cq/popo/ShopScrollGuard;->awaitingKind:Lcom/cq/popo/ShopScrollGuard$Probe;

    .line 117
    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->awaiting:Lcom/cq/popo/core/Action;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->source:Lcom/cq/popo/ShopScrollGuard$Sample;

    .line 118
    iget v6, p6, Lcom/cq/popo/core/Action;->x2:F

    iget p6, p6, Lcom/cq/popo/core/Action;->x:F

    cmpg-float p6, v6, p6

    if-gez p6, :cond_6

    move p6, v5

    goto :goto_3

    :cond_6
    move p6, v2

    .line 119
    :goto_3
    cmp-long v3, p4, v3

    if-lez v3, :cond_8

    sget-object v4, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-ne v1, v4, :cond_7

    iget v4, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    if-lez v4, :cond_7

    invoke-static {p7, p3, p6, v5}, Lcom/cq/popo/ShopScrollGuard$Sample;->access$000(Lcom/cq/popo/ShopScrollGuard$Sample;Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I

    move-result v4

    if-lez v4, :cond_8

    goto :goto_4

    :cond_7
    invoke-virtual {p7, p3, p6}, Lcom/cq/popo/ShopScrollGuard$Sample;->translated(Lcom/cq/popo/ShopScrollGuard$Sample;Z)Z

    move-result v4

    if-eqz v4, :cond_8

    :goto_4
    move v4, v5

    goto :goto_5

    :cond_8
    move v4, v2

    :goto_5
    if-lez v3, :cond_9

    invoke-virtual {p7, p3}, Lcom/cq/popo/ShopScrollGuard$Sample;->stable(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result v3

    if-eqz v3, :cond_9

    move v3, v5

    goto :goto_6

    :cond_9
    move v3, v2

    .line 120
    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " forward="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " age="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " offset="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget p5, p7, Lcom/cq/popo/ShopScrollGuard$Sample;->offset:F

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " probe="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 121
    sget-object p5, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-eq v1, p5, :cond_f

    .line 124
    sget-object p5, Lcom/cq/popo/ShopScrollGuard$Probe;->REVERSE:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-ne v1, p5, :cond_a

    if-eqz v4, :cond_a

    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-eqz p5, :cond_a

    sget-object p1, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-direct {p0, p1, p3}, Lcom/cq/popo/ShopScrollGuard;->probe(Lcom/cq/popo/ShopScrollGuard$Probe;Lcom/cq/popo/ShopScrollGuard$Sample;)Lcom/cq/popo/core/Action;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=reverse-translation"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 125
    :cond_a
    sget-object p5, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-ne v1, p5, :cond_b

    if-eqz v4, :cond_b

    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-eqz p5, :cond_b

    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    invoke-virtual {p5, p3}, Lcom/cq/popo/ShopScrollGuard$Sample;->stable(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result p5

    if-eqz p5, :cond_b

    .line 126
    sget-object p1, Lcom/cq/popo/ShopScrollGuard$Probe;->CONFIRM:Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-direct {p0, p1, p3}, Lcom/cq/popo/ShopScrollGuard;->probe(Lcom/cq/popo/ShopScrollGuard$Probe;Lcom/cq/popo/ShopScrollGuard$Sample;)Lcom/cq/popo/core/Action;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=returned-to-candidate"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 128
    :cond_b
    sget-object p5, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-ne v1, p5, :cond_c

    if-eqz v4, :cond_c

    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-eqz p5, :cond_c

    iget p5, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    const/4 p6, 0x2

    if-ge p5, p6, :cond_c

    .line 129
    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iget-boolean p6, p0, Lcom/cq/popo/ShopScrollGuard;->candidateForward:Z

    xor-int/2addr p6, v5

    invoke-static {p5, p7, p6, v5}, Lcom/cq/popo/ShopScrollGuard$Sample;->access$000(Lcom/cq/popo/ShopScrollGuard$Sample;Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I

    move-result p5

    iget-object p6, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iget-boolean p7, p0, Lcom/cq/popo/ShopScrollGuard;->candidateForward:Z

    xor-int/2addr p7, v5

    invoke-static {p6, p3, p7, v5}, Lcom/cq/popo/ShopScrollGuard$Sample;->access$000(Lcom/cq/popo/ShopScrollGuard$Sample;Lcom/cq/popo/ShopScrollGuard$Sample;ZI)I

    move-result p6

    .line 133
    if-lez p6, :cond_c

    if-le p5, p6, :cond_c

    iget p1, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    add-int/2addr p1, v5

    iput p1, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    sget-object p1, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-direct {p0, p1, p3}, Lcom/cq/popo/ShopScrollGuard;->probe(Lcom/cq/popo/ShopScrollGuard$Probe;Lcom/cq/popo/ShopScrollGuard$Sample;)Lcom/cq/popo/core/Action;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=corrective-return"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " remaining="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " attempt="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 135
    :cond_c
    sget-object p5, Lcom/cq/popo/ShopScrollGuard$Probe;->CONFIRM:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-ne v1, p5, :cond_e

    if-eqz v3, :cond_e

    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-eqz p5, :cond_e

    iget-object p5, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    invoke-virtual {p5, p3}, Lcom/cq/popo/ShopScrollGuard$Sample;->stable(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result p3

    if-eqz p3, :cond_e

    .line 136
    invoke-direct {p0, p2}, Lcom/cq/popo/ShopScrollGuard;->coreChanged(Lcom/cq/popo/core/Observation;)Z

    move-result p2

    if-eqz p2, :cond_d

    invoke-direct {p0}, Lcom/cq/popo/ShopScrollGuard;->clearCore()V

    goto :goto_7

    :cond_d
    invoke-direct {p0, p1}, Lcom/cq/popo/ShopScrollGuard;->cancelCore(Lcom/cq/popo/core/Controller;)V

    .line 137
    :goto_7
    iget-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    iget-boolean p1, p0, Lcom/cq/popo/ShopScrollGuard;->candidateForward:Z

    iput-boolean p1, p0, Lcom/cq/popo/ShopScrollGuard;->proofForward:Z

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput v2, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=verified-endpoint"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 139
    :cond_e
    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    iget p3, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    rem-int/lit8 p3, p3, 0x3

    add-int/2addr p3, v5

    iput p3, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    .line 140
    invoke-direct {p0, p1, p2, p4}, Lcom/cq/popo/ShopScrollGuard;->resume(Lcom/cq/popo/core/Controller;Lcom/cq/popo/core/Observation;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 142
    :cond_f
    invoke-direct {p0, p2}, Lcom/cq/popo/ShopScrollGuard;->coreChanged(Lcom/cq/popo/core/Observation;)Z

    move-result p2

    if-eqz p2, :cond_11

    invoke-direct {p0}, Lcom/cq/popo/ShopScrollGuard;->clearCore()V

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput v2, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v4, :cond_10

    const-string p2, "evidence=translation"

    goto :goto_8

    :cond_10
    const-string p2, "evidence=core-rail-changed"

    :goto_8
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 145
    :cond_11
    if-eqz v3, :cond_12

    iget-object p2, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-eqz p2, :cond_12

    iget-boolean p2, p0, Lcom/cq/popo/ShopScrollGuard;->proofForward:Z

    if-ne p2, p6, :cond_12

    iget-object p2, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    invoke-virtual {p2, p3}, Lcom/cq/popo/ShopScrollGuard$Sample;->stable(Lcom/cq/popo/ShopScrollGuard$Sample;)Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-direct {p0}, Lcom/cq/popo/ShopScrollGuard;->clearCore()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=verified-stable-end"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 146
    :cond_12
    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    .line 147
    if-eqz v3, :cond_13

    iput-object p3, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-boolean p6, p0, Lcom/cq/popo/ShopScrollGuard;->candidateForward:Z

    iput v2, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    sget-object p1, Lcom/cq/popo/ShopScrollGuard$Probe;->REVERSE:Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-direct {p0, p1, p3}, Lcom/cq/popo/ShopScrollGuard;->probe(Lcom/cq/popo/ShopScrollGuard$Probe;Lcom/cq/popo/ShopScrollGuard$Sample;)Lcom/cq/popo/core/Action;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=candidate-end"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 148
    :cond_13
    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iget p2, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    rem-int/lit8 p2, p2, 0x3

    add-int/2addr p2, v5

    iput p2, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    .line 149
    invoke-direct {p0, p1}, Lcom/cq/popo/ShopScrollGuard;->cancelCore(Lcom/cq/popo/core/Controller;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evidence=unverified"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method cancelled(Lcom/cq/popo/core/Action;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/cq/popo/ShopScrollGuard;->clearCore()V

    :cond_0
    return-void
.end method

.method deferCapture(J)V
    .locals 4

    .line 84
    iget-wide v0, p0, Lcom/cq/popo/ShopScrollGuard;->captureDeadline:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->awaiting:Lcom/cq/popo/core/Action;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    if-eqz v0, :cond_1

    :cond_0
    const-wide/16 v0, 0x3a98

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/cq/popo/ShopScrollGuard;->captureDeadline:J

    :cond_1
    return-void
.end method

.method delivered(Lcom/cq/popo/core/Action;Lcom/cq/popo/ShopScrollGuard$Sample;JLcom/cq/popo/ShopScrollGuard$Drag;)V
    .locals 2

    .line 168
    if-eqz p2, :cond_1

    iget-object v0, p1, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->awaiting:Lcom/cq/popo/core/Action;

    iput-object p2, p0, Lcom/cq/popo/ShopScrollGuard;->source:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-wide p3, p0, Lcom/cq/popo/ShopScrollGuard;->sourceAt:J

    iget-object p1, p5, Lcom/cq/popo/ShopScrollGuard$Drag;->kind:Lcom/cq/popo/ShopScrollGuard$Probe;

    iput-object p1, p0, Lcom/cq/popo/ShopScrollGuard;->awaitingKind:Lcom/cq/popo/ShopScrollGuard$Probe;

    .line 170
    return-void

    .line 168
    :cond_1
    :goto_0
    return-void
.end method

.method helper(Lcom/cq/popo/ShopScrollGuard$Drag;)Z
    .locals 1

    .line 166
    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/cq/popo/ShopScrollGuard$Drag;->kind:Lcom/cq/popo/ShopScrollGuard$Probe;

    sget-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method interrupt()V
    .locals 2

    .line 81
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->awaiting:Lcom/cq/popo/core/Action;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->source:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->candidate:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->edgeProof:Lcom/cq/popo/ShopScrollGuard$Sample;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    iput-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->probeAction:Lcom/cq/popo/core/Action;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/cq/popo/ShopScrollGuard;->captureDeadline:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/cq/popo/ShopScrollGuard;->returnCorrections:I

    return-void
.end method

.method override()Lcom/cq/popo/core/Action;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/cq/popo/ShopScrollGuard;->override:Lcom/cq/popo/core/Action;

    return-object v0
.end method

.method plan(Lcom/cq/popo/core/Action;Lcom/cq/popo/core/Observation;Lcom/cq/popo/ShopScrollGuard$Sample;FF)Lcom/cq/popo/ShopScrollGuard$Drag;
    .locals 16

    .line 156
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v2, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v4, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_f

    if-eqz p3, :cond_f

    iget-object v3, v1, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v4, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-eq v3, v4, :cond_0

    goto/16 :goto_8

    .line 157
    :cond_0
    iget-object v3, v0, Lcom/cq/popo/ShopScrollGuard;->probeAction:Lcom/cq/popo/core/Action;

    if-ne v1, v3, :cond_1

    new-instance v2, Lcom/cq/popo/ShopScrollGuard$Drag;

    iget v7, v1, Lcom/cq/popo/core/Action;->x:F

    iget v8, v1, Lcom/cq/popo/core/Action;->y:F

    iget v9, v1, Lcom/cq/popo/core/Action;->x2:F

    iget v10, v1, Lcom/cq/popo/core/Action;->y2:F

    const/4 v13, 0x1

    iget-object v14, v0, Lcom/cq/popo/ShopScrollGuard;->probeKind:Lcom/cq/popo/ShopScrollGuard$Probe;

    const/16 v11, 0x384

    const/16 v12, 0x5dc

    move-object v6, v2

    invoke-direct/range {v6 .. v14}, Lcom/cq/popo/ShopScrollGuard$Drag;-><init>(FFFFIIZLcom/cq/popo/ShopScrollGuard$Probe;)V

    return-object v2

    .line 158
    :cond_1
    iput-object v1, v0, Lcom/cq/popo/ShopScrollGuard;->coreAction:Lcom/cq/popo/core/Action;

    iget-object v3, v2, Lcom/cq/popo/core/Observation;->railPixels:[I

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, v2, Lcom/cq/popo/core/Observation;->railPixels:[I

    invoke-virtual {v3}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, [I

    :goto_0
    iput-object v5, v0, Lcom/cq/popo/ShopScrollGuard;->corePixels:[I

    iget-wide v2, v2, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide v2, v0, Lcom/cq/popo/ShopScrollGuard;->coreSignature:J

    .line 159
    iget v2, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-nez v2, :cond_3

    new-instance v0, Lcom/cq/popo/ShopScrollGuard$Drag;

    iget v4, v1, Lcom/cq/popo/core/Action;->x:F

    iget v5, v1, Lcom/cq/popo/core/Action;->y:F

    iget v6, v1, Lcom/cq/popo/core/Action;->x2:F

    iget v7, v1, Lcom/cq/popo/core/Action;->y2:F

    iget v8, v1, Lcom/cq/popo/core/Action;->duration:I

    iget v9, v1, Lcom/cq/popo/core/Action;->delay:I

    const/4 v10, 0x0

    sget-object v11, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/cq/popo/ShopScrollGuard$Drag;-><init>(FFFFIIZLcom/cq/popo/ShopScrollGuard$Probe;)V

    return-object v0

    .line 160
    :cond_3
    iget v2, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_4

    const v2, 0x3f70a3d7    # 0.94f

    goto :goto_1

    :cond_4
    iget v2, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v2, v3, :cond_5

    const v2, 0x3f6b851f    # 0.92f

    goto :goto_1

    :cond_5
    const v2, 0x3f666666    # 0.9f

    :goto_1
    iget v5, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v5, v4, :cond_6

    const v5, 0x3f35c28f    # 0.71f

    goto :goto_2

    :cond_6
    iget v5, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v5, v3, :cond_7

    const v5, 0x3f3ae148    # 0.73f

    goto :goto_2

    :cond_7
    const v5, 0x3f3d70a4    # 0.74f

    .line 161
    :goto_2
    iget v6, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v6, v4, :cond_8

    const v6, 0x3eb851ec    # 0.36f

    goto :goto_3

    :cond_8
    iget v6, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v6, v3, :cond_9

    const v6, 0x3f051eb8    # 0.52f

    goto :goto_3

    :cond_9
    const v6, 0x3e8f5c29    # 0.28f

    .line 162
    :goto_3
    iget v7, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v7, v4, :cond_a

    const/16 v0, 0x384

    :goto_4
    move v12, v0

    goto :goto_5

    :cond_a
    iget v0, v0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    if-ne v0, v3, :cond_b

    const/16 v0, 0x4b0

    goto :goto_4

    :cond_b
    const/16 v0, 0x28a

    goto :goto_4

    .line 163
    :goto_5
    iget v0, v1, Lcom/cq/popo/core/Action;->x2:F

    iget v1, v1, Lcom/cq/popo/core/Action;->x:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_c

    goto :goto_6

    :cond_c
    const/4 v4, 0x0

    .line 164
    :goto_6
    new-instance v0, Lcom/cq/popo/ShopScrollGuard$Drag;

    if-eqz v4, :cond_d

    move v1, v2

    goto :goto_7

    :cond_d
    move v1, v5

    :goto_7
    mul-float v8, p4, v1

    mul-float v11, p5, v6

    if-eqz v4, :cond_e

    move v2, v5

    :cond_e
    mul-float v10, p4, v2

    const/4 v14, 0x1

    sget-object v15, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    const/16 v13, 0x5dc

    move-object v7, v0

    move v9, v11

    invoke-direct/range {v7 .. v15}, Lcom/cq/popo/ShopScrollGuard$Drag;-><init>(FFFFIIZLcom/cq/popo/ShopScrollGuard$Probe;)V

    return-object v0

    .line 156
    :cond_f
    :goto_8
    return-object v5
.end method

.method reset(Lcom/cq/popo/core/Controller;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/cq/popo/ShopScrollGuard;->cancelCore(Lcom/cq/popo/core/Controller;)V

    invoke-virtual {p0}, Lcom/cq/popo/ShopScrollGuard;->interrupt()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/cq/popo/ShopScrollGuard;->recovery:I

    return-void
.end method
