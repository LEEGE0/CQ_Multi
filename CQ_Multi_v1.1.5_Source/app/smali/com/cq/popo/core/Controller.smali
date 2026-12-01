.class public final Lcom/cq/popo/core/Controller;
.super Ljava/lang/Object;
.source "Controller.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$com$cq$popo$core$Observation$Screen:[I


# instance fields
.field private absentSince:J

.field public cycles:I

.field private final ignored:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public keys:I

.field private lastMerchant:Lcom/cq/popo/core/Observation$Point;

.field private lastRail:J

.field private leftSearchDrags:I

.field private maximumAttempted:Z

.field private merchantExpected:Z

.field private merchantSamples:I

.field private pending:Lcom/cq/popo/core/Observation$Product;

.field private previousRailPixels:[I

.field private pricePressed:Z

.field private railMoved:Z

.field private resetting:Z

.field private rightSearchDrags:I

.field private running:Z

.field private searchingRight:Z

.field private shopActive:Z

.field private stableRail:I

.field private targetStage:I

.field private townHop:Z

.field private townHopX:F

.field private townHopY:F

.field private townMisses:I

.field private townMissSince:J

.field private frameTime:J

.field public tickets:I

.field private waitTimer:Z


# direct methods
.method static synthetic $SWITCH_TABLE$com$cq$popo$core$Observation$Screen()[I
    .locals 3

    .line 4
    sget-object v0, Lcom/cq/popo/core/Controller;->$SWITCH_TABLE$com$cq$popo$core$Observation$Screen:[I

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/cq/popo/core/Observation$Screen;->values()[Lcom/cq/popo/core/Observation$Screen;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    :try_start_1
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    :goto_1
    :try_start_2
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->CLEAR:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v1

    :goto_2
    :try_start_3
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->COMBAT:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v1

    :goto_3
    :try_start_4
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->DELEGATE:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v1

    :goto_4
    :try_start_5
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->PORTALS:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v1

    :goto_5
    :try_start_6
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v1

    :goto_6
    :try_start_7
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RESULT:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    move-exception v1

    :goto_7
    :try_start_8
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_8

    :catch_8
    move-exception v1

    :goto_8
    :try_start_9
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_9

    :catch_9
    move-exception v1

    :goto_9
    :try_start_a
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->TEAM:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    goto :goto_a

    :catch_a
    move-exception v1

    :goto_a
    :try_start_b
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    goto :goto_b

    :catch_b
    move-exception v1

    :goto_b
    :try_start_c
    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {v1}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    goto :goto_c

    :catch_c
    move-exception v1

    :goto_c
    sput-object v0, Lcom/cq/popo/core/Controller;->$SWITCH_TABLE$com$cq$popo$core$Observation$Screen:[I

    return-object v0
.end method

.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    .line 13
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/core/Controller;->ignored:Ljava/util/Set;

    .line 15
    const/4 v0, 0x3

    iput v0, p0, Lcom/cq/popo/core/Controller;->targetStage:I

    .line 4
    return-void
.end method

.method private newShop(Lcom/cq/popo/core/Observation;)V
    .locals 2

    .line 41
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->shopActive:Z

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->resetting:Z

    iget-wide v0, p1, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide v0, p0, Lcom/cq/popo/core/Controller;->lastRail:J

    iget-object p1, p1, Lcom/cq/popo/core/Observation;->railPixels:[I

    iput-object p1, p0, Lcom/cq/popo/core/Controller;->previousRailPixels:[I

    const/4 p1, 0x0

    iput p1, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    iput-boolean p1, p0, Lcom/cq/popo/core/Controller;->railMoved:Z

    iget-object v0, p0, Lcom/cq/popo/core/Controller;->ignored:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iput-boolean p1, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    return-void
.end method

.method private rail(Lcom/cq/popo/core/Observation;Z)Lcom/cq/popo/core/Action;
    .locals 7

    .line 36
    iget v0, p1, Lcom/cq/popo/core/Observation;->width:F

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v1

    iget v1, p1, Lcom/cq/popo/core/Observation;->height:F

    const v2, 0x3edc28f6    # 0.43f

    mul-float/2addr v1, v2

    iget v2, p1, Lcom/cq/popo/core/Observation;->height:F

    iget v3, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    const v3, 0x3e147ae1    # 0.145f

    goto :goto_0

    :cond_0
    const v3, 0x3eca3d71    # 0.395f

    :goto_0
    mul-float/2addr v2, v3

    .line 37
    iget-wide v5, p1, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide v5, p0, Lcom/cq/popo/core/Controller;->lastRail:J

    iget-object p1, p1, Lcom/cq/popo/core/Observation;->railPixels:[I

    iput-object p1, p0, Lcom/cq/popo/core/Controller;->previousRailPixels:[I

    .line 38
    iput-boolean v4, p0, Lcom/cq/popo/core/Controller;->railMoved:Z

    .line 39
    const/high16 p1, 0x40000000    # 2.0f

    div-float v3, v2, p1

    if-eqz p2, :cond_1

    sub-float v3, v0, v3

    goto :goto_1

    :cond_1
    add-float/2addr v3, v0

    :goto_1
    div-float/2addr v2, p1

    if-eqz p2, :cond_2

    add-float/2addr v0, v2

    goto :goto_2

    :cond_2
    sub-float/2addr v0, v2

    :goto_2
    if-eqz p2, :cond_3

    const-string p1, "\ud310\ub9e4\ubaa9\ub85d \uc67c\ucabd \ub05d \ud655\uc778"

    goto :goto_3

    :cond_3
    const-string p1, "\ud310\ub9e4\ubaa9\ub85d \ub2e4\uc74c \uc0c1\ud488 \ud655\uc778"

    :goto_3
    invoke-static {v3, v1, v0, v1, p1}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1
.end method

.method private sameRail(Lcom/cq/popo/core/Observation;)Z
    .locals 11

    .line 43
    iget-object v0, p0, Lcom/cq/popo/core/Controller;->previousRailPixels:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/cq/popo/core/Observation;->railPixels:[I

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/cq/popo/core/Controller;->previousRailPixels:[I

    array-length v0, v0

    iget-object v3, p1, Lcom/cq/popo/core/Observation;->railPixels:[I

    array-length v3, v3

    if-eq v0, v3, :cond_0

    goto :goto_1

    .line 44
    :cond_0
    nop

    .line 45
    const-wide/16 v3, 0x0

    move v0, v2

    move v5, v0

    :goto_0
    iget-object v6, p0, Lcom/cq/popo/core/Controller;->previousRailPixels:[I

    array-length v7, v6

    if-lt v0, v7, :cond_2

    .line 46
    array-length p1, v6

    int-to-long v7, p1

    const-wide/16 v9, 0x3

    mul-long/2addr v7, v9

    cmp-long p1, v3, v7

    if-gez p1, :cond_1

    int-to-double v3, v5

    array-length p1, v6

    int-to-double v5, p1

    const-wide v7, 0x3f9999999999999aL    # 0.025

    mul-double/2addr v5, v7

    cmpg-double p1, v3, v5

    if-gez p1, :cond_1

    return v1

    :cond_1
    return v2

    .line 45
    :cond_2
    aget v6, v6, v0

    iget-object v7, p1, Lcom/cq/popo/core/Observation;->railPixels:[I

    aget v7, v7, v0

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-long v7, v6

    add-long/2addr v3, v7

    const/16 v7, 0x12

    if-le v6, v7, :cond_3

    add-int/lit8 v5, v5, 0x1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 43
    :cond_4
    :goto_1
    iget-wide v3, p0, Lcom/cq/popo/core/Controller;->lastRail:J

    iget-wide v5, p1, Lcom/cq/popo/core/Observation;->railSignature:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_5

    return v1

    :cond_5
    return v2
.end method

.method public static stageName(I)Ljava/lang/String;
    .locals 1

    .line 17
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\uc11d\ubcbd\uacfc \uc131\ubb38"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "\uc900\uc5c4\ud55c \uc815\uc6d0"

    goto :goto_0

    :cond_1
    const-string p0, "\uc6c5\uc7a5\ud55c \ud669\uc2e4"

    :goto_0
    return-object p0
.end method

.method private tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;
    .locals 0

    .line 33
    invoke-virtual {p1, p2}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object p1

    invoke-static {p2, p1, p3}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1
.end method


.method private townSearch(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;
    .locals 4

    # Town Popo search: alternate the bottom-right Start and bottom-left Village buttons.
    # Returning to the village snaps the view where Popo stands, so no drag is needed.
    # leftSearchDrags counts Start/Village round trips; rightSearchDrags>=12 means done.
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->townHop:Z

    iget v0, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    const/16 v1, 0xc

    if-ge v0, v1, :cond_done

    iget v0, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_done

    const-string v1, "townStart"

    invoke-virtual {p1, v1}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v1

    if-eqz v1, :cond_done

    iget v2, p1, Lcom/cq/popo/core/Observation;->width:F

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-lez v3, :cond_done

    iget v3, v1, Lcom/cq/popo/core/Observation$Point;->x:F

    div-float/2addr v3, v2

    iput v3, p0, Lcom/cq/popo/core/Controller;->townHopX:F

    iget v2, p1, Lcom/cq/popo/core/Observation;->height:F

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-lez v3, :cond_done

    iget v3, v1, Lcom/cq/popo/core/Observation$Point;->y:F

    div-float/2addr v3, v2

    iput v3, p0, Lcom/cq/popo/core/Controller;->townHopY:F

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->townHop:Z

    const-string v0, "townStart"

    const-string v2, "\ud3ec\ud3ec \ud0d0\uc0c9 \u00b7 \uc2dc\uc791 \ub204\ub978 \ub4a4 \ub9c8\uc744\ub85c \ubcf5\uadc0"

    invoke-static {v0, v1, v2}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object v0

    return-object v0

    :cond_done
    const/16 v0, 0xc

    iput v0, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->searchingRight:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->townHop:Z

    const-string v0, "townStart"

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v1

    const-string v2, "\ud3ec\ud3ec \ud0d0\uc0c9 \uc644\ub8cc \u00b7 \uc6b0\uce21 \ud558\ub2e8 \uc2dc\uc791 \ub204\ub974\uae30"

    invoke-static {v0, v1, v2}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object v0

    return-object v0
.end method

.method private townAbsent(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;
    .locals 5

    # Popo is judged absent only after its timer stays missing for at least
    # 3 town frames spanning 2 seconds. The countdown changes every second, so
    # this also gives a running timer time to be confirmed by its changing digits.
    # After a purchase (search done) the original immediate Start tap is kept.
    iget v0, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    const/16 v1, 0xc

    if-ge v0, v1, :cond_town_absent

    iget v0, p0, Lcom/cq/popo/core/Controller;->townMisses:I

    if-nez v0, :cond_town_miss_counted

    iget-wide v1, p0, Lcom/cq/popo/core/Controller;->frameTime:J

    iput-wide v1, p0, Lcom/cq/popo/core/Controller;->townMissSince:J

    :cond_town_miss_counted
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cq/popo/core/Controller;->townMisses:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_town_miss_wait

    iget-wide v1, p0, Lcom/cq/popo/core/Controller;->frameTime:J

    iget-wide v3, p0, Lcom/cq/popo/core/Controller;->townMissSince:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x7d0

    cmp-long v0, v1, v3

    if-gez v0, :cond_town_absent

    :cond_town_miss_wait
    const-string p1, "\ud3ec\ud3ec \ud0c0\uc774\uba38 \ud655\uc778 \uc911"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    :cond_town_absent
    const/4 v1, 0x0

    iput v1, p0, Lcom/cq/popo/core/Controller;->townMisses:I

    invoke-direct {p0, p1}, Lcom/cq/popo/core/Controller;->townSearch(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1
.end method

.method private townHopReturn(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;
    .locals 4

    # After a search Start tap, press the bottom-left Village button on the portal screen.
    iget-boolean v0, p0, Lcom/cq/popo/core/Controller;->townHop:Z

    if-eqz v0, :cond_none

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->townHop:Z

    iget v0, p1, Lcom/cq/popo/core/Observation;->width:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-lez v1, :cond_none

    iget v1, p1, Lcom/cq/popo/core/Observation;->height:F

    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-lez v2, :cond_none

    # Village sits bottom-left, mirroring the bottom-right Start button.
    iget v2, p0, Lcom/cq/popo/core/Controller;->townHopX:F

    mul-float/2addr v2, v0

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/cq/popo/core/Controller;->townHopY:F

    mul-float/2addr v1, v2

    new-instance v2, Lcom/cq/popo/core/Observation$Point;

    invoke-direct {v2, v0, v1}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    const-string v0, "townReturn"

    const-string v1, "\ud3ec\ud3ec \ud0d0\uc0c9 \u00b7 \uc88c\uce21 \ud558\ub2e8 \ub9c8\uc744 \ub204\ub974\uae30"

    invoke-static {v0, v2, v1}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object v0

    return-object v0

    :cond_none
    const/4 v0, 0x0

    return-object v0
.end method

# virtual methods
.method public isRunning()Z
    .locals 1

    .line 22
    iget-boolean v0, p0, Lcom/cq/popo/core/Controller;->running:Z

    return v0
.end method

.method public next(JLcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;
    .locals 12

    # Keep the frame time; p1/p2 are reused as scratch registers further down.
    iput-wide p1, p0, Lcom/cq/popo/core/Controller;->frameTime:J

    .line 49
    iget-boolean v0, p0, Lcom/cq/popo/core/Controller;->running:Z

    if-nez v0, :cond_0

    const-string p1, "\uc815\uc9c0\ub428"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 50
    :cond_0
    iget-object v0, p3, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    const-string v2, "close"

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    if-ne v0, v1, :cond_1

    iput v5, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    iput-wide v3, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    const-string p1, "\uc798\ubabb \uc5f4\ub9b0 \ucc3d\uc758 X \ub2eb\uae30"

    invoke-direct {p0, p3, v2, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 51
    :cond_1
    iget-boolean v0, p0, Lcom/cq/popo/core/Controller;->waitTimer:Z

    const-string v1, "timer"

    const/16 v6, 0xc

    const/4 v7, 0x1

    if-eqz v0, :cond_7

    .line 52
    iget-object v0, p3, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v8, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v8, :cond_2

    const-string p1, "\uad6c\ub9e4 \uc644\ub8cc \u00b7 \uc0c1\uc778\ucc3d \ub2eb\uae30"

    invoke-direct {p0, p3, v2, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 53
    :cond_2
    iget-object v0, p3, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v8, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    if-eq v0, v8, :cond_3

    iput-wide v3, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    const-string p1, "\ub9c8\uc744 \ud0c0\uc774\uba38 \ud655\uc778 \ub300\uae30"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 54
    :cond_3
    invoke-virtual {p3, v1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-wide v3, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    const-string p1, "\uad6c\ub9e4 \uc644\ub8cc \u00b7 \ud3ec\ud3ec \ud0c0\uc774\uba38\uac00 \uc0ac\ub77c\uc9c0\uae30\ub97c \uae30\ub2e4\ub9ac\ub294 \uc911"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 55
    :cond_4
    iget-wide v8, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    const-string v10, "\ud0c0\uc774\uba38 \uc18c\uba78 \uc7ac\ud655\uc778"

    if-gez v0, :cond_5

    iput-wide p1, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    invoke-static {v10}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 56
    :cond_5
    sub-long/2addr p1, v8

    const-wide/16 v8, 0x1388

    cmp-long p1, p1, v8

    if-gez p1, :cond_6

    invoke-static {v10}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 57
    :cond_6
    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->waitTimer:Z

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->shopActive:Z

    iget p1, p0, Lcom/cq/popo/core/Controller;->cycles:I

    add-int/2addr p1, v7

    iput p1, p0, Lcom/cq/popo/core/Controller;->cycles:I

    iput-wide v3, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    iput v5, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->searchingRight:Z

    iput v6, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    .line 59
    :cond_7
    invoke-static {}, Lcom/cq/popo/core/Controller;->$SWITCH_TABLE$com$cq$popo$core$Observation$Screen()[I

    move-result-object p1

    iget-object p2, p3, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    invoke-virtual {p2}, Lcom/cq/popo/core/Observation$Screen;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const-string p2, "key"

    const-string v0, "boostOn"

    const/4 v8, 0x2

    const/4 v9, 0x0

    const-string v10, "popo"

    const-string v11, "ticket"

    packed-switch p1, :pswitch_data_0

    .line 135
    const-string p1, "\ud604\uc7ac \ud654\uba74 \ud655\uc778 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 102
    :pswitch_0
    iget-object p1, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    if-eqz p1, :cond_b

    iget-object p1, p1, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    iget-object v0, p3, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p3, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    invoke-virtual {p1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p3, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_1

    .line 106
    :cond_8
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    if-eqz p1, :cond_9

    const-string p1, "\uad6c\ub9e4 \ud655\uc778 \ud6c4 \uc0c1\ud488\ucc3d \ub2eb\uae30"

    invoke-direct {p0, p3, v2, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 107
    :cond_9
    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    .line 108
    iget-object p1, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iget-object p1, p1, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {p1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "\uacb0\ud22c\uc7a5 \ud2f0\ucf13 \uad6c\ub9e4 \ud655\uc778"

    goto :goto_0

    :cond_a
    const-string p1, "\uc5f4\uc1e0 \uad6c\ub9e4 \ud655\uc778"

    :goto_0
    const-string p2, "price"

    invoke-direct {p0, p3, p2, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 103
    :cond_b
    :goto_1
    iget-object p1, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    if-eqz p1, :cond_c

    iget-object p2, p0, Lcom/cq/popo/core/Controller;->ignored:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/cq/popo/core/Observation$Product;->key()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_c
    iput-object v9, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    .line 104
    const-string p1, "\uad6c\ub9e4 \ub300\uc0c1\uacfc \ub2e4\ub978 \ucc3d \ub2eb\uae30"

    invoke-direct {p0, p3, v2, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 110
    :pswitch_1
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->shopActive:Z

    if-nez p1, :cond_d

    invoke-direct {p0, p3}, Lcom/cq/popo/core/Controller;->newShop(Lcom/cq/popo/core/Observation;)V

    .line 111
    :cond_d
    iget-object p1, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    if-eqz p1, :cond_10

    .line 112
    iget-object v0, p0, Lcom/cq/popo/core/Controller;->ignored:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/cq/popo/core/Observation$Product;->key()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 113
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iget-object p1, p1, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {p1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget p1, p0, Lcom/cq/popo/core/Controller;->tickets:I

    add-int/2addr p1, v7

    iput p1, p0, Lcom/cq/popo/core/Controller;->tickets:I

    goto :goto_2

    :cond_e
    iget p1, p0, Lcom/cq/popo/core/Controller;->keys:I

    add-int/2addr p1, v7

    iput p1, p0, Lcom/cq/popo/core/Controller;->keys:I

    .line 114
    :cond_f
    :goto_2
    iput-object v9, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    .line 116
    :cond_10
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->railMoved:Z

    if-eqz p1, :cond_12

    .line 117
    invoke-direct {p0, p3}, Lcom/cq/popo/core/Controller;->sameRail(Lcom/cq/popo/core/Observation;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget p1, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    add-int/2addr p1, v7

    iput p1, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    goto :goto_3

    :cond_11
    iput v5, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    iget-object p1, p0, Lcom/cq/popo/core/Controller;->ignored:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 118
    :goto_3
    iget-wide v0, p3, Lcom/cq/popo/core/Observation;->railSignature:J

    iput-wide v0, p0, Lcom/cq/popo/core/Controller;->lastRail:J

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->railMoved:Z

    .line 120
    :cond_12
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->resetting:Z

    if-eqz p1, :cond_14

    .line 121
    iget p1, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    if-ge p1, v8, :cond_13

    invoke-direct {p0, p3, v7}, Lcom/cq/popo/core/Controller;->rail(Lcom/cq/popo/core/Observation;Z)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 122
    :cond_13
    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->resetting:Z

    iput v5, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    .line 124
    :cond_14
    iget-object p1, p3, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_17

    .line 130
    iget p1, p0, Lcom/cq/popo/core/Controller;->stableRail:I

    if-lt p1, v8, :cond_16

    .line 131
    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->waitTimer:Z

    iput-wide v3, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    .line 132
    const-string p1, "\ud310\ub9e4\ubaa9\ub85d \ud655\uc778 \uc644\ub8cc \u00b7 \uc0c1\uc778\ucc3d \ub2eb\uae30"

    invoke-direct {p0, p3, v2, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 134
    :cond_16
    invoke-direct {p0, p3, v5}, Lcom/cq/popo/core/Controller;->rail(Lcom/cq/popo/core/Observation;Z)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 124
    :cond_17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/core/Observation$Product;

    .line 125
    iget-object v1, v0, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    iget-object v1, v0, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    :cond_18
    iget-object v1, p0, Lcom/cq/popo/core/Controller;->ignored:Ljava/util/Set;

    invoke-virtual {v0}, Lcom/cq/popo/core/Observation$Product;->key()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 126
    iput-object v0, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    .line 127
    iget-object p1, v0, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    new-instance p2, Lcom/cq/popo/core/Observation$Point;

    iget p3, v0, Lcom/cq/popo/core/Observation$Product;->x:F

    iget v1, v0, Lcom/cq/popo/core/Observation$Product;->y:F

    invoke-direct {p2, p3, v1}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    iget-object p3, v0, Lcom/cq/popo/core/Observation$Product;->type:Ljava/lang/String;

    invoke-virtual {p3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_19

    const-string p3, "\uacb0\ud22c\uc7a5 \ud2f0\ucf13 \uc120\ud0dd"

    goto :goto_4

    :cond_19
    const-string p3, "\uc5f4\uc1e0 \uc120\ud0dd"

    :goto_4
    invoke-static {p1, p2, p3}, Lcom/cq/popo/core/Action;->tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 61
    :pswitch_2
    invoke-virtual {p3, v10}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->searchingRight:Z

    iput v5, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    iput v5, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    const-string p1, "return"

    const-string p2, "\ud3ec\ud3ec \ub4f1\uc7a5 \ud655\uc778 \u00b7 \ub9c8\uc744 \uadc0\ud658"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    :cond_1a
    const-string p1, "\ud074\ub9ac\uc5b4 \ud654\uba74\uc758 \ud3ec\ud3ec \ud45c\uc2dc \ub300\uae30"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 60
    :pswitch_3
    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->searchingRight:Z

    iput v5, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    iput v5, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    const-string p1, "confirm"

    const-string p2, "\uc804\ud22c \uc704\uc784 \uacb0\uacfc \ud655\uc778"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 62
    :pswitch_4
    const-string p1, "stopped"

    invoke-virtual {p3, p1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1b

    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    :cond_1b
    invoke-virtual {p3, p1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1c

    const-string p1, "\uc704\uc784 \uc911\ub2e8 \ud655\uc778 \u00b7 \uacb0\uacfc \ub300\uae30"

    goto :goto_5

    :cond_1c
    const-string p1, "\ud3ec\ud3ec \ub4f1\uc7a5\uae4c\uc9c0 \uc804\ud22c \uc704\uc784 \uc911"

    :goto_5
    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 93
    :pswitch_5
    const-string p1, "merchantOn"

    invoke-virtual {p3, p1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1d

    const-string p1, "merchantCheck"

    const-string p2, "\ubc29\ub791 \uc0c1\uc778 \ub4f1\uc7a5 \uc2dc \uc704\uc784 \uc885\ub8cc \ucf1c\uae30"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 94
    :cond_1d
    invoke-virtual {p3, v0}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1e

    const-string p1, "boostCheck"

    const-string p2, "\ubd80\uc2a4\ud2b8 \uc0ac\uc6a9 \ucf1c\uae30"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 95
    :cond_1e
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->maximumAttempted:Z

    if-nez p1, :cond_1f

    .line 96
    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->maximumAttempted:Z

    .line 97
    const-string p1, "max"

    invoke-virtual {p3, p1}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object p1

    .line 98
    const-string p2, "maxOn"

    invoke-virtual {p3, p2}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1f

    if-eqz p1, :cond_1f

    iget p2, p1, Lcom/cq/popo/core/Observation$Point;->x:F

    iget p3, p3, Lcom/cq/popo/core/Observation;->width:F

    const v0, 0x3e9eb852    # 0.31f

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    iget p3, p1, Lcom/cq/popo/core/Observation$Point;->y:F

    iget v0, p1, Lcom/cq/popo/core/Observation$Point;->x:F

    iget p1, p1, Lcom/cq/popo/core/Observation$Point;->y:F

    const-string v1, "\uc704\uc784 \ud69f\uc218 \ucd5c\ub300\ub85c \uc124\uc815 \uc2dc\ub3c4 \u00b7 1\ud68c"

    invoke-static {p2, p3, v0, p1, v1}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 100
    :cond_1f
    const-string p1, "start"

    const-string p2, "\ud604\uc7ac \ud69f\uc218\ub85c \uc804\ud22c \uc704\uc784 \uc2dc\uc791"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 91
    :pswitch_6
    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->maximumAttempted:Z

    const-string p1, "delegate"

    const-string p2, "\uc804\ud22c \uc704\uc784 \uc5f4\uae30"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 87
    :pswitch_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "stage"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/cq/popo/core/Controller;->targetStage:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 88
    invoke-virtual {p3, p1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_20

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "STAGE 0"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/cq/popo/core/Controller;->targetStage:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/cq/popo/core/Controller;->targetStage:I

    invoke-static {v0}, Lcom/cq/popo/core/Controller;->stageName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \uc120\ud0dd"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 89
    :cond_20
    invoke-virtual {p3, v0}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_21

    const-string p1, "boost"

    const-string p2, "\ubd80\uc2a4\ud2b8 \ucf1c\uae30"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 90
    :cond_21
    const-string p1, "prepare"

    const-string p2, "\uc900\ube44"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 84
    :pswitch_8
    const-string p1, "judgement"

    invoke-virtual {p3, p1}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object p2

    if-nez p2, :cond_22

    iget p1, p3, Lcom/cq/popo/core/Observation;->width:F

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    iget v0, p3, Lcom/cq/popo/core/Observation;->height:F

    mul-float/2addr v0, p2

    iget v1, p3, Lcom/cq/popo/core/Observation;->width:F

    const v2, 0x3f547ae1    # 0.83f

    mul-float/2addr v1, v2

    iget p3, p3, Lcom/cq/popo/core/Observation;->height:F

    mul-float/2addr p3, p2

    const-string p2, "\ub3c4\uc804 \ubaa9\ub85d\uc5d0\uc11c \ucd5c\ud6c4\uc758 \uc2ec\ud310 \ucc3e\uae30"

    invoke-static {p1, v0, v1, p3, p2}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 85
    :cond_22
    const-string p2, "\ub3c4\uc804 \u2192 \ucd5c\ud6c4\uc758 \uc2ec\ud310 \uce74\ub4dc \uc120\ud0dd"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 81
    :pswitch_9
    invoke-direct {p0, p3}, Lcom/cq/popo/core/Controller;->townHopReturn(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    move-result-object p1

    if-eqz p1, :cond_town_hop_none

    return-object p1

    :cond_town_hop_none
    iput v5, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    .line 82
    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    const-string p1, "challenge"

    const-string p2, "\ud3ec\ud3ec \uc5c6\uc74c \u00b7 \ub3c4\uc804 \uc5f4\uae30"

    invoke-direct {p0, p3, p1, p2}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 64
    :pswitch_a
    invoke-virtual {p3, v1}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_26

    # A visible Popo timer ends any pending "no Popo" confirmation.
    iput v5, p0, Lcom/cq/popo/core/Controller;->townMisses:I

    .line 65
    invoke-virtual {p3, v10}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object p1

    .line 66
    if-nez p1, :cond_23

    iput v5, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    const-string p1, "\ud0c0\uc774\uba38 \ud655\uc778 \u00b7 \ud3ec\ud3ec \ubaa8\uc2b5 \ub2e4\uc2dc \ud655\uc778"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 67
    :cond_23
    iget-object p2, p0, Lcom/cq/popo/core/Controller;->lastMerchant:Lcom/cq/popo/core/Observation$Point;

    if-eqz p2, :cond_24

    iget p2, p2, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v0, p1, Lcom/cq/popo/core/Observation$Point;->x:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x41400000    # 12.0f

    cmpg-float p2, p2, v0

    if-gez p2, :cond_24

    iget-object p2, p0, Lcom/cq/popo/core/Controller;->lastMerchant:Lcom/cq/popo/core/Observation$Point;

    iget p2, p2, Lcom/cq/popo/core/Observation$Point;->y:F

    iget v1, p1, Lcom/cq/popo/core/Observation$Point;->y:F

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p2, p2, v0

    if-gez p2, :cond_24

    iget p2, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    add-int/2addr p2, v7

    iput p2, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    goto :goto_6

    :cond_24
    iput v7, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    .line 68
    :goto_6
    iput-object p1, p0, Lcom/cq/popo/core/Controller;->lastMerchant:Lcom/cq/popo/core/Observation$Point;

    iput-boolean v7, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    .line 69
    iget p1, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    if-lt p1, v8, :cond_25

    const-string p1, "\ud3ec\ud3ec \ubaa8\uc2b5\u00b7\ud0c0\uc774\uba38 \ud655\uc778 \u00b7 \uc0c1\uc778\ucc3d \uc5f4\uae30"

    invoke-direct {p0, p3, v10, p1}, Lcom/cq/popo/core/Controller;->tap(Lcom/cq/popo/core/Observation;Ljava/lang/String;Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    goto :goto_7

    :cond_25
    const-string p1, "\ud3ec\ud3ec \ubaa8\uc2b5\u00b7\ud0c0\uc774\uba38 \uc7ac\ud655\uc778"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    :goto_7
    return-object p1

    .line 71
    :cond_26
    iput v5, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    iput-object v9, p0, Lcom/cq/popo/core/Controller;->lastMerchant:Lcom/cq/popo/core/Observation$Point;

    .line 72
    iget-boolean p1, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    if-eqz p1, :cond_27

    iput-boolean v5, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    const-string p1, "\ud3ec\ud3ec\uac00 \ubcf4\uc774\uc9c0 \uc54a\uc544 \ub9c8\uc744\uc744 \ub2e4\uc2dc \ud655\uc778"

    invoke-static {p1}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 73
    :cond_27
    invoke-direct {p0, p3}, Lcom/cq/popo/core/Controller;->townAbsent(Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onActionCancelled(Lcom/cq/popo/core/Action;)V
    .locals 3

    .line 25
    iget-object v0, p1, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iput-boolean v2, p0, Lcom/cq/popo/core/Controller;->railMoved:Z

    .line 26
    :cond_0
    iget-object v0, p1, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    const-string v1, "town_scroll"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 27
    iget v0, p1, Lcom/cq/popo/core/Action;->x2:F

    iget v1, p1, Lcom/cq/popo/core/Action;->x:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    if-lez v0, :cond_1

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    .line 28
    :cond_1
    iget v0, p1, Lcom/cq/popo/core/Action;->x2:F

    iget v1, p1, Lcom/cq/popo/core/Action;->x:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    iget v0, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    if-lez v0, :cond_2

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    .line 30
    :cond_2
    iget-object v0, p1, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    const-string v1, "ticket"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p1, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    const-string v1, "key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iput-boolean v2, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    .line 31
    :cond_4
    iget-object p1, p1, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    const-string v0, "price"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iput-boolean v2, p0, Lcom/cq/popo/core/Controller;->pricePressed:Z

    .line 32
    :cond_5
    return-void
.end method

.method public onUnavailable()V
    .locals 2

    .line 23
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    return-void
.end method

.method public resetCounters()V
    .locals 1

    .line 20
    const/4 v0, 0x0

    iput v0, p0, Lcom/cq/popo/core/Controller;->tickets:I

    iput v0, p0, Lcom/cq/popo/core/Controller;->keys:I

    iput v0, p0, Lcom/cq/popo/core/Controller;->cycles:I

    return-void
.end method

.method public setTargetStage(I)V
    .locals 2

    .line 16
    const/4 v0, 0x1

    const/4 v1, 0x3

    if-lt p1, v0, :cond_0

    if-gt p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput p1, p0, Lcom/cq/popo/core/Controller;->targetStage:I

    return-void
.end method

.method public start()V
    .locals 3

    .line 18
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->running:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->waitTimer:Z

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->merchantExpected:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/cq/popo/core/Controller;->absentSince:J

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->shopActive:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cq/popo/core/Controller;->pending:Lcom/cq/popo/core/Observation$Product;

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->searchingRight:Z

    iput v0, p0, Lcom/cq/popo/core/Controller;->leftSearchDrags:I

    iput v0, p0, Lcom/cq/popo/core/Controller;->rightSearchDrags:I

    iput v0, p0, Lcom/cq/popo/core/Controller;->merchantSamples:I

    iput-object v1, p0, Lcom/cq/popo/core/Controller;->lastMerchant:Lcom/cq/popo/core/Observation$Point;

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->maximumAttempted:Z

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->townHop:Z

    iput v0, p0, Lcom/cq/popo/core/Controller;->townMisses:I

    return-void
.end method

.method public stop()V
    .locals 1

    .line 19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/core/Controller;->running:Z

    return-void
.end method

.method public waitingForTimer()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/cq/popo/core/Controller;->waitTimer:Z

    return v0
.end method
