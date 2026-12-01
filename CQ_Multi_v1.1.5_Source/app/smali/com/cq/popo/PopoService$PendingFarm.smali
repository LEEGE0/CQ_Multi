.class final Lcom/cq/popo/PopoService$PendingFarm;
.super Ljava/lang/Object;
.source "PopoService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PendingFarm"
.end annotation


# instance fields
.field volatile accepted:Z

.field final action:Lcom/cq/popo/core/Action;

.field final fence:Lcom/cq/popo/PaneActionFence;

.field finished:Z

.field final height:F

.field final offsetX:F

.field final stageChoice:I

.field final stageSelection:Z

.field final synthetic this$0:Lcom/cq/popo/PopoService;

.field final token:I

.field final watchdog:Ljava/lang/Runnable;

.field final width:F


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;FFJLjava/lang/String;F)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 271
    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v10}, Lcom/cq/popo/PopoService$PendingFarm;-><init>(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;FFJLjava/lang/String;FZ)V

    return-void
.end method

.method constructor <init>(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;FFJLjava/lang/String;FZ)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 272
    move-object v0, p0

    move-object/from16 v9, p8

    move-object v1, p1

    iput-object v1, v0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 269
    new-instance v2, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda2;-><init>(Lcom/cq/popo/PopoService$PendingFarm;)V

    iput-object v2, v0, Lcom/cq/popo/PopoService$PendingFarm;->watchdog:Ljava/lang/Runnable;

    .line 272
    move v2, p2

    iput v2, v0, Lcom/cq/popo/PopoService$PendingFarm;->token:I

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$000(Lcom/cq/popo/PopoService;)I

    move-result v3

    iput v3, v0, Lcom/cq/popo/PopoService$PendingFarm;->stageChoice:I

    if-nez p10, :cond_1

    const-string v3, "CHALLENGE"

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "STAGE"

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    :goto_1
    iput-boolean v3, v0, Lcom/cq/popo/PopoService$PendingFarm;->stageSelection:Z

    move-object v3, p3

    iput-object v3, v0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    move v3, p4

    iput v3, v0, Lcom/cq/popo/PopoService$PendingFarm;->width:F

    move/from16 v3, p5

    iput v3, v0, Lcom/cq/popo/PopoService$PendingFarm;->height:F

    move/from16 v3, p9

    iput v3, v0, Lcom/cq/popo/PopoService$PendingFarm;->offsetX:F

    new-instance v10, Lcom/cq/popo/PaneActionFence;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$400(Lcom/cq/popo/PopoService;)J

    move-result-wide v3

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$500(Lcom/cq/popo/PopoService;)J

    move-result-wide v5

    move-object v1, v10

    move v2, p2

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/cq/popo/PaneActionFence;-><init>(IJJJLjava/lang/String;)V

    iput-object v10, v0, Lcom/cq/popo/PopoService$PendingFarm;->fence:Lcom/cq/popo/PaneActionFence;

    return-void
.end method

.method private farmX(F)F
    .locals 1

    .line 273
    iget v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->offsetX:F

    sub-float/2addr p1, v0

    const v0, 0x44924000    # 1170.0f

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->width:F

    div-float/2addr p1, v0

    return p1
.end method

.method private rejected(Ljava/lang/String;)V
    .locals 3

    .line 274
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    iget-object v0, v0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "farm-result"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    iget v1, v1, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "before-submit reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " target="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget-object v1, v1, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " farmOffsetX="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->offsetX:F

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    return-void
.end method


# virtual methods
.method current()Z
    .locals 9

    .line 276
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$600(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PopoService$PendingFarm;

    move-result-object v0

    if-ne v0, p0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->stageSelection:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->stageChoice:I

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$000(Lcom/cq/popo/PopoService;)I

    move-result v1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->stageChoice:I

    invoke-static {v0}, Lcom/cq/popo/ChallengeStages;->east(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$000(Lcom/cq/popo/PopoService;)I

    move-result v0

    invoke-static {v0}, Lcom/cq/popo/ChallengeStages;->east(I)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->fence:Lcom/cq/popo/PaneActionFence;

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$300(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v2

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$400(Lcom/cq/popo/PopoService;)J

    move-result-wide v3

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$500(Lcom/cq/popo/PopoService;)J

    move-result-wide v5

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$300(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v7

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->duelIsActive()Z

    move-result v8

    invoke-virtual/range {v1 .. v8}, Lcom/cq/popo/PaneActionFence;->owns(IJJZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method finish(ZZ)V
    .locals 5

    .line 302
    iget-boolean v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->finished:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    iget-object v0, v0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "farm-result"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    iget v1, v1, Lcom/cq/popo/PopoService;->slot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delivered="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rollback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " current="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->current()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->finished:Z

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$800(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$800(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 303
    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->current()Z

    move-result v1

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$600(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PopoService$PendingFarm;

    move-result-object v2

    if-ne v2, p0, :cond_1

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cq/popo/PopoService;->access$602(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoService$PendingFarm;)Lcom/cq/popo/PopoService$PendingFarm;

    .line 304
    :cond_1
    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$900(Lcom/cq/popo/PopoService;)Lcom/cq/popo/DelegateCountDrag;

    move-result-object v2

    iget-object v3, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    if-eqz p1, :cond_2

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v2, v3, v0}, Lcom/cq/popo/DelegateCountDrag;->onFinished(Lcom/cq/popo/core/Action;Z)V

    .line 305
    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$1000(Lcom/cq/popo/PopoService;)Lcom/cq/popo/ShopScanGuard;

    move-result-object v0

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    invoke-virtual {v0, v2, p1}, Lcom/cq/popo/ShopScanGuard;->onFinished(Lcom/cq/popo/core/Action;Z)V

    .line 306
    :cond_3
    if-nez v1, :cond_4

    return-void

    .line 307
    :cond_4
    if-nez p1, :cond_5

    if-eqz p2, :cond_5

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$1100(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/Controller;->onActionCancelled(Lcom/cq/popo/core/Action;)V

    .line 308
    :cond_5
    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v3, v3, Lcom/cq/popo/core/Action;->delay:I

    const/16 v4, 0x64

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/cq/popo/PopoService;->access$1202(Lcom/cq/popo/PopoService;J)J

    .line 309
    :cond_6
    if-eqz p2, :cond_8

    iget-object p2, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget p1, p1, Lcom/cq/popo/core/Action;->delay:I

    goto :goto_1

    :cond_7
    const/16 p1, 0x15e

    :goto_1
    invoke-virtual {p2, p1}, Lcom/cq/popo/PopoService;->schedule(I)V

    .line 310
    :cond_8
    return-void
.end method

.method fresh()Z
    .locals 3

    .line 275
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->fence:Lcom/cq/popo/PaneActionFence;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/PaneActionFence;->fresh(J)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$new$0$com-cq-popo-PopoService$PendingFarm()V
    .locals 2

    .line 269
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    return-void
.end method

.method synthetic lambda$run$1$com-cq-popo-PopoService$PendingFarm()V
    .locals 1

    .line 297
    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->current()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->accepted:Z

    .line 298
    :cond_0
    return-void
.end method

.method synthetic lambda$run$2$com-cq-popo-PopoService$PendingFarm()Z
    .locals 1

    .line 298
    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->current()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->accepted:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->fence:Lcom/cq/popo/PaneActionFence;

    invoke-virtual {v0}, Lcom/cq/popo/PaneActionFence;->sceneCurrent()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->fresh()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->physicalAllowed()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public run()V
    .locals 11

    .line 278
    iget-boolean v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 279
    :cond_0
    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->current()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "owner-or-generation"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->rejected(Ljava/lang/String;)V

    return-void

    .line 280
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->fence:Lcom/cq/popo/PaneActionFence;

    invoke-virtual {v0}, Lcom/cq/popo/PaneActionFence;->sceneCurrent()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "scene-changed"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->rejected(Ljava/lang/String;)V

    return-void

    .line 281
    :cond_2
    invoke-virtual {p0}, Lcom/cq/popo/PopoService$PendingFarm;->fresh()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "source-frame-age"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->rejected(Ljava/lang/String;)V

    return-void

    .line 282
    :cond_3
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->physicalAllowed()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "physical-guard"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->rejected(Ljava/lang/String;)V

    return-void

    .line 283
    :cond_4
    iget v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->width:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_b

    iget v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->height:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_5

    goto/16 :goto_3

    .line 284
    :cond_5
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    invoke-static {v0}, Lcom/cq/popo/DelegateCountDrag;->isControlDrag(Lcom/cq/popo/core/Action;)Z

    move-result v0

    .line 285
    const/4 v2, 0x5

    if-eqz v0, :cond_6

    move v3, v1

    goto :goto_0

    :cond_6
    iget-object v3, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v3}, Lcom/cq/popo/PopoService;->access$700(Lcom/cq/popo/PopoService;)Ljava/util/Random;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    int-to-float v3, v3

    :goto_0
    if-eqz v0, :cond_7

    goto :goto_1

    :cond_7
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$700(Lcom/cq/popo/PopoService;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    int-to-float v1, v0

    .line 286
    :goto_1
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v0, v0, Lcom/cq/popo/core/Action;->x:F

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->farmX(F)F

    move-result v0

    add-float/2addr v0, v3

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v2, v2, Lcom/cq/popo/core/Action;->y:F

    const/high16 v4, 0x44070000    # 540.0f

    mul-float/2addr v2, v4

    iget v5, p0, Lcom/cq/popo/PopoService$PendingFarm;->height:F

    div-float/2addr v2, v5

    add-float/2addr v2, v1

    .line 287
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v6, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 288
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget-object v0, v0, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object v2, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-ne v0, v2, :cond_8

    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v0, v0, Lcom/cq/popo/core/Action;->x2:F

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->farmX(F)F

    move-result v0

    add-float/2addr v0, v3

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v2, v2, Lcom/cq/popo/core/Action;->y2:F

    mul-float/2addr v2, v4

    iget v3, p0, Lcom/cq/popo/PopoService$PendingFarm;->height:F

    div-float/2addr v2, v3

    add-float/2addr v2, v1

    invoke-virtual {v6, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 289
    :cond_8
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-virtual {v0, v6}, Lcom/cq/popo/PopoService;->isSafePath(Landroid/graphics/Path;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "covered-or-outside-content"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->rejected(Ljava/lang/String;)V

    return-void

    .line 291
    :cond_9
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    new-instance v2, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v3, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iget-object v4, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v4, v4, Lcom/cq/popo/core/Action;->duration:I

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v9, v4

    const-wide/16 v7, 0x0

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v2, v3}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v4

    .line 292
    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$800(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/cq/popo/PopoService$PendingFarm;->watchdog:Ljava/lang/Runnable;

    iget-object v5, p0, Lcom/cq/popo/PopoService$PendingFarm;->action:Lcom/cq/popo/core/Action;

    iget v5, v5, Lcom/cq/popo/core/Action;->duration:I

    add-int/lit16 v5, v5, 0xbb8

    const/16 v6, 0x5dc

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-long v5, v5

    invoke-virtual {v2, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 293
    iget-object v3, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    new-instance v5, Lcom/cq/popo/PopoService$PendingFarm$1;

    invoke-direct {v5, p0}, Lcom/cq/popo/PopoService$PendingFarm$1;-><init>(Lcom/cq/popo/PopoService$PendingFarm;)V

    iget-object v2, p0, Lcom/cq/popo/PopoService$PendingFarm;->this$0:Lcom/cq/popo/PopoService;

    .line 296
    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$800(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v6

    new-instance v7, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/PopoService$PendingFarm;)V

    new-instance v8, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0}, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/PopoService$PendingFarm;)V

    .line 293
    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/cq/popo/PopoService;->submitGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z

    move-result v2

    if-nez v2, :cond_a

    .line 298
    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 299
    :cond_a
    goto :goto_2

    :catch_0
    move-exception v2

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    .line 300
    :goto_2
    return-void

    .line 283
    :cond_b
    :goto_3
    const-string v0, "dimensions"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->rejected(Ljava/lang/String;)V

    return-void
.end method
