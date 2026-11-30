.class final Lcom/cq/popo/PopoTownGesture$Pending;
.super Ljava/lang/Object;
.source "PopoTownGesture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoTownGesture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Pending"
.end annotation


# instance fields
.field final action:Lcom/cq/popo/core/Action;

.field final bounds:Landroid/graphics/Rect;

.field finished:Z

.field final generation:J

.field final handler:Landroid/os/Handler;

.field final height:F

.field final ownership:J

.field final synthetic this$0:Lcom/cq/popo/PopoTownGesture;

.field final token:I

.field final watchdog:Ljava/lang/Runnable;

.field final width:F


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoTownGesture;ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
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
            null
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {p1}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->handler:Landroid/os/Handler;

    .line 56
    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {p1}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->generation()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->generation:J

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {p1}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->farmOwnership()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->ownership:J

    .line 57
    new-instance p1, Lcom/cq/popo/PopoTownGesture$Pending$1;

    invoke-direct {p1, p0}, Lcom/cq/popo/PopoTownGesture$Pending$1;-><init>(Lcom/cq/popo/PopoTownGesture$Pending;)V

    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->watchdog:Ljava/lang/Runnable;

    .line 61
    iput p2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->token:I

    iput-object p3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p4}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    .line 62
    iput p5, p0, Lcom/cq/popo/PopoTownGesture$Pending;->width:F

    iput p6, p0, Lcom/cq/popo/PopoTownGesture$Pending;->height:F

    .line 63
    return-void
.end method


# virtual methods
.method current()Z
    .locals 4

    .line 65
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v0}, Lcom/cq/popo/PopoTownGesture;->access$100(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoTownGesture$Pending;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->finished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    iget v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->token:I

    invoke-static {v0, v1}, Lcom/cq/popo/PopoTownGesture;->access$200(Lcom/cq/popo/PopoTownGesture;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->generation:J

    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->generation()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->ownership:J

    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cq/popo/PopoService;->farmOwnership()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v0}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->duelIsActive()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v1}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cq/popo/PopoService;->quizCurrentBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method dispatch()V
    .locals 12

    .line 68
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/PopoTownGesture$Pending;->current()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v2

    invoke-static {v2}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v2

    iget v3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->token:I

    iget-object v4, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v4}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v4

    invoke-static {v4}, Lcom/cq/popo/PopoService;->access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 69
    invoke-virtual {p0}, Lcom/cq/popo/PopoTownGesture$Pending;->validDimensions()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v3}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cq/popo/PopoService;->quizCurrentBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 72
    :cond_0
    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v2

    const-string v3, "power"

    invoke-virtual {v2, v3}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 73
    iget-object v3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v3}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v3

    const-string v4, "keyguard"

    invoke-virtual {v3, v4}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/KeyguardManager;

    .line 74
    if-eqz v2, :cond_4

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v3}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_0

    .line 77
    :cond_1
    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v2, v2, Lcom/cq/popo/core/Action;->x:F

    invoke-virtual {p0, v2}, Lcom/cq/popo/PopoTownGesture$Pending;->screenX(F)F

    move-result v2

    iget-object v3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v3, v3, Lcom/cq/popo/core/Action;->y:F

    invoke-virtual {p0, v3}, Lcom/cq/popo/PopoTownGesture$Pending;->screenY(F)F

    move-result v3

    iget-object v4, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v4, v4, Lcom/cq/popo/core/Action;->x2:F

    invoke-virtual {p0, v4}, Lcom/cq/popo/PopoTownGesture$Pending;->screenX(F)F

    move-result v4

    iget-object v5, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v5, v5, Lcom/cq/popo/core/Action;->y2:F

    invoke-virtual {p0, v5}, Lcom/cq/popo/PopoTownGesture$Pending;->screenY(F)F

    move-result v5

    .line 78
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/cq/popo/PopoTownGesture$Pending;->safeSegment(FFFF)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {p0, v1, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    return-void

    .line 79
    :cond_2
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v6, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 80
    new-instance v2, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v9, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iget-object v3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v3, v3, Lcom/cq/popo/core/Action;->duration:I

    int-to-long v7, v3

    const-wide/16 v10, 0x0

    move-object v3, v9

    move-object v4, v6

    move-wide v5, v10

    invoke-direct/range {v3 .. v8}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v2, v9}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v2

    .line 81
    invoke-virtual {v2}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v4

    .line 82
    new-instance v5, Lcom/cq/popo/PopoTownGesture$Pending$2;

    invoke-direct {v5, p0}, Lcom/cq/popo/PopoTownGesture$Pending$2;-><init>(Lcom/cq/popo/PopoTownGesture$Pending;)V

    .line 88
    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/cq/popo/PopoTownGesture$Pending;->watchdog:Ljava/lang/Runnable;

    iget-object v6, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v6, v6, Lcom/cq/popo/core/Action;->duration:I

    int-to-long v6, v6

    const-wide/16 v8, 0xbb8

    add-long/2addr v6, v8

    invoke-virtual {v2, v3, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 89
    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v3

    iget-object v6, p0, Lcom/cq/popo/PopoTownGesture$Pending;->handler:Landroid/os/Handler;

    new-instance v7, Lcom/cq/popo/PopoTownGesture$Pending$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/cq/popo/PopoTownGesture$Pending$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/PopoTownGesture$Pending;)V

    new-instance v8, Lcom/cq/popo/PopoTownGesture$Pending$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0}, Lcom/cq/popo/PopoTownGesture$Pending$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/PopoTownGesture$Pending;)V

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/cq/popo/PopoService;->submitGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z

    move-result v2

    if-nez v2, :cond_3

    .line 91
    invoke-virtual {p0, v1, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    .line 92
    :cond_3
    goto :goto_2

    .line 75
    :cond_4
    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    return-void

    .line 70
    :cond_5
    :goto_1
    invoke-virtual {p0, v1, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 92
    :catch_0
    move-exception v2

    invoke-virtual {p0, v1, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    .line 93
    :goto_2
    return-void
.end method

.method finish(ZZ)V
    .locals 3

    .line 109
    iget-boolean v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 110
    :cond_0
    invoke-virtual {p0}, Lcom/cq/popo/PopoTownGesture$Pending;->current()Z

    move-result v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->finished:Z

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 111
    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v1}, Lcom/cq/popo/PopoTownGesture;->access$100(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoTownGesture$Pending;

    move-result-object v1

    if-eq v1, p0, :cond_1

    return-void

    .line 112
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/cq/popo/PopoTownGesture;->access$102(Lcom/cq/popo/PopoTownGesture;Lcom/cq/popo/PopoTownGesture$Pending;)Lcom/cq/popo/PopoTownGesture$Pending;

    .line 113
    if-nez v0, :cond_2

    return-void

    .line 114
    :cond_2
    if-nez p1, :cond_3

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v0}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v0

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    invoke-virtual {v0, v1}, Lcom/cq/popo/core/Controller;->onActionCancelled(Lcom/cq/popo/core/Action;)V

    .line 115
    :cond_3
    if-eqz p2, :cond_6

    .line 116
    if-nez p1, :cond_4

    iget-object p2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {p2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object p2

    const-string v0, "\ub9c8\uc744 \uc2a4\ud06c\ub864 \uc7ac\uc2dc\ub3c4 \u00b7 \uc790\ub3d9\uc73c\ub85c \uacc4\uc18d"

    invoke-static {p2, v0}, Lcom/cq/popo/PopoService;->access$10(Lcom/cq/popo/PopoService;Ljava/lang/String;)V

    .line 117
    :cond_4
    iget-object p2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {p2}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object p2

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget p1, p1, Lcom/cq/popo/core/Action;->delay:I

    goto :goto_0

    :cond_5
    const/16 p1, 0x12c

    :goto_0
    invoke-static {p2, p1}, Lcom/cq/popo/PopoService;->access$11(Lcom/cq/popo/PopoService;I)V

    .line 119
    :cond_6
    return-void
.end method

.method finite(F)Z
    .locals 1

    .line 106
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$dispatch$0$com-cq-popo-PopoTownGesture$Pending()V
    .locals 6

    .line 90
    invoke-virtual {p0}, Lcom/cq/popo/PopoTownGesture$Pending;->current()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->watchdog:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v2, v2, Lcom/cq/popo/core/Action;->duration:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    :cond_0
    return-void
.end method

.method synthetic lambda$dispatch$1$com-cq-popo-PopoTownGesture$Pending()Z
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/cq/popo/PopoTownGesture$Pending;->current()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->this$0:Lcom/cq/popo/PopoTownGesture;

    invoke-static {v0}, Lcom/cq/popo/PopoTownGesture;->access$000(Lcom/cq/popo/PopoTownGesture;)Lcom/cq/popo/PopoService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->physicalAllowed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method safeSegment(FFFF)Z
    .locals 1

    .line 101
    invoke-virtual {p0, p1}, Lcom/cq/popo/PopoTownGesture$Pending;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p2}, Lcom/cq/popo/PopoTownGesture$Pending;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p3}, Lcom/cq/popo/PopoTownGesture$Pending;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p4}, Lcom/cq/popo/PopoTownGesture$Pending;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    cmpg-float p1, p3, p1

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->right:I

    int-to-float p1, p1

    cmpl-float p1, p3, p1

    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    cmpg-float p1, p4, p1

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    cmpl-float p1, p4, p1

    if-ltz p1, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    const/4 p1, 0x1

    return p1

    .line 103
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method screenX(F)F
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->width:F

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method screenY(F)F
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/cq/popo/PopoTownGesture$Pending;->height:F

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method validDimensions()Z
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->width:F

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->height:F

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->width:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->height:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending;->action:Lcom/cq/popo/core/Action;

    iget v0, v0, Lcom/cq/popo/core/Action;->duration:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
