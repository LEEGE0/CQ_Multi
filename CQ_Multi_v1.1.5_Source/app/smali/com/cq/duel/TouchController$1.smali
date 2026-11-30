.class Lcom/cq/duel/TouchController$1;
.super Ljava/lang/Object;
.source "TouchController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/TouchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/duel/TouchController;


# direct methods
.method constructor <init>(Lcom/cq/duel/TouchController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0()Z
    .locals 1

    .line 70
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 61
    iget-object v0, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    monitor-enter v0

    .line 62
    :try_start_0
    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$000(Lcom/cq/duel/TouchController;)Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 63
    :cond_0
    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$100(Lcom/cq/duel/TouchController;)Lcom/cq/duel/TouchController$Guard;

    move-result-object v1

    invoke-interface {v1}, Lcom/cq/duel/TouchController$Guard;->allowed()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$200(Lcom/cq/duel/TouchController;)V

    monitor-exit v0

    return-void

    .line 64
    :cond_1
    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$300(Lcom/cq/duel/TouchController;)Z

    move-result v1

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    .line 65
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 66
    iget-object v3, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v3}, Lcom/cq/duel/TouchController;->access$400(Lcom/cq/duel/TouchController;)J

    move-result-wide v3

    cmp-long v3, v1, v3

    if-gez v3, :cond_3

    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$500(Lcom/cq/duel/TouchController;)V

    monitor-exit v0

    return-void

    .line 67
    :cond_3
    iget-object v3, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v3}, Lcom/cq/duel/TouchController;->access$600(Lcom/cq/duel/TouchController;)I

    move-result v3

    iget-object v4, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v4}, Lcom/cq/duel/TouchController;->access$700(Lcom/cq/duel/TouchController;)I

    move-result v4

    iget-object v5, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v5}, Lcom/cq/duel/TouchController;->access$800(Lcom/cq/duel/TouchController;)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v6}, Lcom/cq/duel/TouchController;->access$900(Lcom/cq/duel/TouchController;)I

    move-result v6

    int-to-float v6, v6

    invoke-static {v3, v4, v5, v6}, Lcom/cq/duel/core/Coordinates;->referencePoint(IIFF)Lcom/cq/duel/core/Coordinates$Point;

    move-result-object v3

    .line 68
    iget-object v4, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v4}, Lcom/cq/duel/TouchController;->access$600(Lcom/cq/duel/TouchController;)I

    move-result v4

    iget-object v5, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v5}, Lcom/cq/duel/TouchController;->access$700(Lcom/cq/duel/TouchController;)I

    move-result v5

    iget-object v6, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v6}, Lcom/cq/duel/TouchController;->access$1000(Lcom/cq/duel/TouchController;)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v7}, Lcom/cq/duel/TouchController;->access$1100(Lcom/cq/duel/TouchController;)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v4, v5, v6, v7}, Lcom/cq/duel/core/Coordinates;->referencePoint(IIFF)Lcom/cq/duel/core/Coordinates$Point;

    move-result-object v4

    .line 69
    iget-object v5, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    iget-object v6, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v6}, Lcom/cq/duel/TouchController;->access$1200(Lcom/cq/duel/TouchController;)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v1, v6

    invoke-static {v5, v1, v2}, Lcom/cq/duel/TouchController;->access$402(Lcom/cq/duel/TouchController;J)J

    .line 70
    iget-object v6, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    const/4 v1, 0x2

    new-array v7, v1, [Lcom/cq/duel/core/Coordinates$Point;

    const/4 v1, 0x0

    aput-object v3, v7, v1

    const/4 v1, 0x1

    aput-object v4, v7, v1

    new-instance v11, Lcom/cq/duel/TouchController$1$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcom/cq/duel/TouchController$1$$ExternalSyntheticLambda0;-><init>()V

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v6 .. v11}, Lcom/cq/duel/TouchController;->access$1300(Lcom/cq/duel/TouchController;[Lcom/cq/duel/core/Coordinates$Point;ZLjava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    .line 73
    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$000(Lcom/cq/duel/TouchController;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$300(Lcom/cq/duel/TouchController;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/cq/duel/TouchController$1;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$500(Lcom/cq/duel/TouchController;)V

    .line 74
    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
