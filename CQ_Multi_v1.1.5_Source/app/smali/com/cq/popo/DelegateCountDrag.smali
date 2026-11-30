.class public final Lcom/cq/popo/DelegateCountDrag;
.super Ljava/lang/Object;
.source "DelegateCountDrag.java"


# static fields
.field public static final MESSAGE:Ljava/lang/String; = "\uc704\uc784 \ud69f\uc218 \ub298\ub9ac\uae30 \u00b7 \ub4dc\ub798\uadf8 \uc644\ub8cc \ud655\uc778"


# instance fields
.field private active:Lcom/cq/popo/core/Action;

.field private armed:Z

.field private completed:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static finite(F)Z
    .locals 1

    .line 40
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isControlDrag(Lcom/cq/popo/core/Action;)Z
    .locals 2

    .line 47
    if-eqz p0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-ne v0, v1, :cond_0

    const-string v0, "\uc704\uc784 \ud69f\uc218 \ub298\ub9ac\uae30 \u00b7 \ub4dc\ub798\uadf8 \uc644\ub8cc \ud655\uc778"

    iget-object p0, p0, Lcom/cq/popo/core/Action;->message:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private waitForLocation()Lcom/cq/popo/core/Action;
    .locals 1

    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    const-string v0, "\uc704\uc784 \ud69f\uc218 \uc704\uce58 \uc7ac\ud655\uc778 \uc911"

    invoke-static {v0}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public next(Lcom/cq/popo/core/Controller;JLcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;
    .locals 11

    .line 14
    if-eqz p4, :cond_8

    iget-object v0, p4, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    sget-object v1, Lcom/cq/popo/core/Observation$Screen;->DELEGATE:Lcom/cq/popo/core/Observation$Screen;

    if-ne v0, v1, :cond_8

    invoke-virtual {p1}, Lcom/cq/popo/core/Controller;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 17
    :cond_0
    const-string v0, "merchantOn"

    invoke-virtual {p4, v0}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "boostOn"

    invoke-virtual {p4, v0}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "maxOn"

    invoke-virtual {p4, v0}, Lcom/cq/popo/core/Observation;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/cq/popo/DelegateCountDrag;->completed:Z

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 20
    :cond_1
    const-string v0, "max"

    invoke-virtual {p4, v0}, Lcom/cq/popo/core/Observation;->p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;

    move-result-object v0

    .line 21
    iget v1, p4, Lcom/cq/popo/core/Observation;->width:F

    iget v2, p4, Lcom/cq/popo/core/Observation;->height:F

    .line 22
    if-eqz v0, :cond_6

    invoke-static {v1}, Lcom/cq/popo/DelegateCountDrag;->finite(F)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {v2}, Lcom/cq/popo/DelegateCountDrag;->finite(F)Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_6

    cmpg-float v4, v2, v3

    if-lez v4, :cond_6

    iget v4, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    invoke-static {v4}, Lcom/cq/popo/DelegateCountDrag;->finite(F)Z

    move-result v4

    if-eqz v4, :cond_6

    iget v4, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    invoke-static {v4}, Lcom/cq/popo/DelegateCountDrag;->finite(F)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 24
    :cond_2
    iget v4, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    const v5, 0x3e9eb852    # 0.31f

    mul-float/2addr v5, v1

    sub-float/2addr v4, v5

    .line 27
    float-to-double v5, v1

    const-wide v7, 0x3fb6f96f96f96f97L    # 0.08974358974358974

    mul-double/2addr v7, v5

    const-wide v9, 0x3fed20d20d20d20dL    # 0.9102564102564102

    mul-double/2addr v5, v9

    .line 28
    invoke-static {v4}, Lcom/cq/popo/DelegateCountDrag;->finite(F)Z

    move-result v1

    if-eqz v1, :cond_5

    float-to-double v9, v4

    cmpg-double v1, v9, v7

    if-ltz v1, :cond_5

    iget v1, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    float-to-double v7, v1

    cmpl-double v1, v7, v5

    if-gez v1, :cond_5

    iget v1, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_5

    iget v1, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_3

    goto :goto_0

    .line 30
    :cond_3
    iget-boolean v1, p0, Lcom/cq/popo/DelegateCountDrag;->armed:Z

    if-nez v1, :cond_4

    .line 33
    invoke-virtual {p1, p2, p3, p4}, Lcom/cq/popo/core/Controller;->next(JLcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/DelegateCountDrag;->armed:Z

    .line 35
    :cond_4
    iget p1, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    iget p2, v0, Lcom/cq/popo/core/Observation$Point;->x:F

    iget p3, v0, Lcom/cq/popo/core/Observation$Point;->y:F

    const-string p4, "\uc704\uc784 \ud69f\uc218 \ub298\ub9ac\uae30 \u00b7 \ub4dc\ub798\uadf8 \uc644\ub8cc \ud655\uc778"

    invoke-static {v4, p1, p2, p3, p4}, Lcom/cq/popo/core/Action;->swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    .line 36
    iget-object p1, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    return-object p1

    .line 29
    :cond_5
    :goto_0
    invoke-direct {p0}, Lcom/cq/popo/DelegateCountDrag;->waitForLocation()Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 23
    :cond_6
    :goto_1
    invoke-direct {p0}, Lcom/cq/popo/DelegateCountDrag;->waitForLocation()Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 18
    :cond_7
    :goto_2
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    invoke-virtual {p1, p2, p3, p4}, Lcom/cq/popo/core/Controller;->next(JLcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1

    .line 15
    :cond_8
    :goto_3
    invoke-virtual {p0}, Lcom/cq/popo/DelegateCountDrag;->reset()V

    invoke-virtual {p1, p2, p3, p4}, Lcom/cq/popo/core/Controller;->next(JLcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Action;

    move-result-object p1

    return-object p1
.end method

.method public onFinished(Lcom/cq/popo/core/Action;Z)V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    if-ne v0, p1, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 44
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/DelegateCountDrag;->completed:Z

    .line 45
    :cond_1
    return-void

    .line 43
    :cond_2
    :goto_0
    return-void
.end method

.method public reset()V
    .locals 1

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/DelegateCountDrag;->armed:Z

    iput-boolean v0, p0, Lcom/cq/popo/DelegateCountDrag;->completed:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/DelegateCountDrag;->active:Lcom/cq/popo/core/Action;

    return-void
.end method
