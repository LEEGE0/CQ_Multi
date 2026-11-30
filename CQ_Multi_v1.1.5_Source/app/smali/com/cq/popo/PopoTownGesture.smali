.class public final Lcom/cq/popo/PopoTownGesture;
.super Ljava/lang/Object;
.source "PopoTownGesture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/PopoTownGesture$Pending;
    }
.end annotation


# instance fields
.field private active:Lcom/cq/popo/PopoTownGesture$Pending;

.field private final service:Lcom/cq/popo/PopoService;


# direct methods
.method public constructor <init>(Lcom/cq/popo/PopoService;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture;->service:Lcom/cq/popo/PopoService;

    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/cq/popo/PopoTownGesture;->service:Lcom/cq/popo/PopoService;

    return-object p0
.end method

.method static synthetic access$100(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoTownGesture$Pending;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    return-object p0
.end method

.method static synthetic access$102(Lcom/cq/popo/PopoTownGesture;Lcom/cq/popo/PopoTownGesture$Pending;)Lcom/cq/popo/PopoTownGesture$Pending;
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    return-object p1
.end method

.method static synthetic access$200(Lcom/cq/popo/PopoTownGesture;I)Z
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoTownGesture;->sameRun(I)Z

    move-result p0

    return p0
.end method

.method private sameRun(I)Z
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->service:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public active()Z
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onAction(ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)Z
    .locals 9

    .line 22
    iget-object v0, p2, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5

    const-string v0, "town_scroll"

    iget-object v1, p2, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    iget v0, v0, Lcom/cq/popo/PopoTownGesture$Pending;->token:I

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    iget v0, v0, Lcom/cq/popo/PopoTownGesture$Pending;->token:I

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoTownGesture;->sameRun(I)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    invoke-virtual {v0, v2, v2}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    .line 24
    :cond_2
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 27
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoTownGesture;->sameRun(I)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture;->service:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/cq/popo/core/Controller;->onActionCancelled(Lcom/cq/popo/core/Action;)V

    .line 28
    :cond_3
    return v1

    .line 30
    :cond_4
    new-instance v0, Lcom/cq/popo/PopoTownGesture$Pending;

    move-object v2, v0

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/PopoTownGesture$Pending;-><init>(Lcom/cq/popo/PopoTownGesture;ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)V

    .line 31
    iput-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    .line 32
    invoke-virtual {v0}, Lcom/cq/popo/PopoTownGesture$Pending;->dispatch()V

    .line 33
    return v1

    .line 22
    :cond_5
    :goto_0
    return v2
.end method

.method public onObservation(Lcom/cq/popo/core/Observation$Screen;)Z
    .locals 4

    .line 42
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    sget-object v2, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    const/4 v3, 0x1

    if-eq p1, v2, :cond_1

    invoke-virtual {v0, v1, v3}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    .line 44
    :cond_1
    return v3
.end method

.method public reset()V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture;->active:Lcom/cq/popo/PopoTownGesture$Pending;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    :cond_0
    return-void
.end method
