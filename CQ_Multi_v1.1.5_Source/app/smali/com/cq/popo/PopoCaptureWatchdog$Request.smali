.class public final Lcom/cq/popo/PopoCaptureWatchdog$Request;
.super Ljava/lang/Object;
.source "PopoCaptureWatchdog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoCaptureWatchdog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Request"
.end annotation


# instance fields
.field private final id:J

.field private final session:I

.field final synthetic this$0:Lcom/cq/popo/PopoCaptureWatchdog;


# direct methods
.method private constructor <init>(Lcom/cq/popo/PopoCaptureWatchdog;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->session:I

    iput-wide p3, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->id:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/popo/PopoCaptureWatchdog;IJLcom/cq/popo/PopoCaptureWatchdog$1;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cq/popo/PopoCaptureWatchdog$Request;-><init>(Lcom/cq/popo/PopoCaptureWatchdog;IJ)V

    return-void
.end method

.method static synthetic access$100(Lcom/cq/popo/PopoCaptureWatchdog$Request;)J
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->id:J

    return-wide v0
.end method


# virtual methods
.method public current()Z
    .locals 3

    .line 41
    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    monitor-enter v0

    .line 42
    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-static {v1}, Lcom/cq/popo/PopoCaptureWatchdog;->access$200(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoCaptureWatchdog$Request;

    move-result-object v1

    if-ne v1, p0, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-static {v1}, Lcom/cq/popo/PopoCaptureWatchdog;->access$300(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoService;

    move-result-object v1

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    .line 43
    invoke-static {v1}, Lcom/cq/popo/PopoCaptureWatchdog;->access$300(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoService;

    move-result-object v1

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v1

    iget v2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->session:I

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    .line 42
    return v1

    .line 44
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public finish()Z
    .locals 4

    .line 46
    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    monitor-enter v0

    .line 47
    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-static {v1}, Lcom/cq/popo/PopoCaptureWatchdog;->access$200(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoCaptureWatchdog$Request;

    move-result-object v1

    if-eq v1, p0, :cond_0

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/cq/popo/PopoCaptureWatchdog$Request;->current()Z

    move-result v1

    .line 49
    iget-object v2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-static {v2}, Lcom/cq/popo/PopoCaptureWatchdog;->access$400(Lcom/cq/popo/PopoCaptureWatchdog;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cq/popo/PopoCaptureWatchdog;->access$202(Lcom/cq/popo/PopoCaptureWatchdog;Lcom/cq/popo/PopoCaptureWatchdog$Request;)Lcom/cq/popo/PopoCaptureWatchdog$Request;

    .line 50
    monitor-exit v0

    return v1

    .line 51
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public run()V
    .locals 4

    .line 53
    invoke-virtual {p0}, Lcom/cq/popo/PopoCaptureWatchdog$Request;->finish()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    iget-wide v2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->id:J

    invoke-static {v1, v2, v3}, Lcom/cq/popo/PopoCaptureWatchdog;->access$502(Lcom/cq/popo/PopoCaptureWatchdog;J)J

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    const-string v0, "CQ_Capture"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "timeout id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->id:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " session="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->session:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-static {v0}, Lcom/cq/popo/PopoCaptureWatchdog;->access$300(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoService;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cq/popo/PopoService;->access$6(Lcom/cq/popo/PopoService;Z)V

    .line 58
    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog$Request;->this$0:Lcom/cq/popo/PopoCaptureWatchdog;

    invoke-static {v0}, Lcom/cq/popo/PopoCaptureWatchdog;->access$300(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoService;

    move-result-object v0

    const-string v1, "\ud654\uba74 \ucea1\ucc98 \uc751\ub2f5 \ub300\uae30 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    const/16 v2, 0x1c2

    invoke-static {v0, v1, v2}, Lcom/cq/popo/PopoService;->access$8(Lcom/cq/popo/PopoService;Ljava/lang/String;I)V

    .line 59
    return-void

    .line 54
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
