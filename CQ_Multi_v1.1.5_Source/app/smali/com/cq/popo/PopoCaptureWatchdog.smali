.class public final Lcom/cq/popo/PopoCaptureWatchdog;
.super Ljava/lang/Object;
.source "PopoCaptureWatchdog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/PopoCaptureWatchdog$Request;
    }
.end annotation


# static fields
.field private static final TIMEOUT_MS:J = 0x1770L


# instance fields
.field private active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

.field private final handler:Landroid/os/Handler;

.field private lastTimedOut:J

.field private sequence:J

.field private final service:Lcom/cq/popo/PopoService;


# direct methods
.method public constructor <init>(Lcom/cq/popo/PopoService;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->service:Lcom/cq/popo/PopoService;

    .line 16
    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->handler:Landroid/os/Handler;

    .line 17
    return-void
.end method

.method static synthetic access$200(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoCaptureWatchdog$Request;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    return-object p0
.end method

.method static synthetic access$202(Lcom/cq/popo/PopoCaptureWatchdog;Lcom/cq/popo/PopoCaptureWatchdog$Request;)Lcom/cq/popo/PopoCaptureWatchdog$Request;
    .locals 0

    .line 7
    iput-object p1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    return-object p1
.end method

.method static synthetic access$300(Lcom/cq/popo/PopoCaptureWatchdog;)Lcom/cq/popo/PopoService;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->service:Lcom/cq/popo/PopoService;

    return-object p0
.end method

.method static synthetic access$400(Lcom/cq/popo/PopoCaptureWatchdog;)Landroid/os/Handler;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$502(Lcom/cq/popo/PopoCaptureWatchdog;J)J
    .locals 0

    .line 7
    iput-wide p1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->lastTimedOut:J

    return-wide p1
.end method


# virtual methods
.method public declared-synchronized begin(I)Lcom/cq/popo/PopoCaptureWatchdog$Request;
    .locals 7

    monitor-enter p0

    .line 21
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/PopoCaptureWatchdog;->cancel()V

    .line 22
    new-instance v6, Lcom/cq/popo/PopoCaptureWatchdog$Request;

    iget-wide v0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->sequence:J

    const-wide/16 v2, 0x1

    add-long v3, v0, v2

    iput-wide v3, p0, Lcom/cq/popo/PopoCaptureWatchdog;->sequence:J

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/cq/popo/PopoCaptureWatchdog$Request;-><init>(Lcom/cq/popo/PopoCaptureWatchdog;IJLcom/cq/popo/PopoCaptureWatchdog$1;)V

    iput-object v6, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    .line 23
    iget-wide v0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->lastTimedOut:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 24
    const-string v0, "CQ_Capture"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retry id="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    invoke-static {v4}, Lcom/cq/popo/PopoCaptureWatchdog$Request;->access$100(Lcom/cq/popo/PopoCaptureWatchdog$Request;)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " session="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " after-timeout="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v4, p0, Lcom/cq/popo/PopoCaptureWatchdog;->lastTimedOut:J

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    iput-wide v2, p0, Lcom/cq/popo/PopoCaptureWatchdog;->lastTimedOut:J

    .line 27
    :cond_0
    iget-object p1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    const-wide/16 v1, 0x1770

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 28
    iget-object p1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 20
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized cancel()V
    .locals 2

    monitor-enter p0

    .line 33
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoCaptureWatchdog;->active:Lcom/cq/popo/PopoCaptureWatchdog$Request;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    :cond_0
    monitor-exit p0

    return-void

    .line 32
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
