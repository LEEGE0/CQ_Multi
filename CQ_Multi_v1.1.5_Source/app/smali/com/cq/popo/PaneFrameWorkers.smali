.class public final Lcom/cq/popo/PaneFrameWorkers;
.super Ljava/lang/Object;
.source "PaneFrameWorkers.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/PaneFrameWorkers$Job;,
        Lcom/cq/popo/PaneFrameWorkers$Task;
    }
.end annotation


# instance fields
.field private closed:Z

.field private final executors:[Ljava/util/concurrent/ExecutorService;

.field private final jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

.field private final lock:Ljava/lang/Object;

.field private final onIdle:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    .line 17
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/util/concurrent/ExecutorService;

    iput-object v1, p0, Lcom/cq/popo/PaneFrameWorkers;->executors:[Ljava/util/concurrent/ExecutorService;

    .line 18
    new-array v0, v0, [Lcom/cq/popo/PaneFrameWorkers$Job;

    iput-object v0, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    .line 22
    iput-object p1, p0, Lcom/cq/popo/PaneFrameWorkers;->onIdle:Ljava/lang/Runnable;

    .line 23
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers;->executors:[Ljava/util/concurrent/ExecutorService;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 24
    add-int/lit8 v0, p1, 0x1

    .line 25
    iget-object v1, p0, Lcom/cq/popo/PaneFrameWorkers;->executors:[Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/cq/popo/PaneFrameWorkers$1;

    invoke-direct {v2, p0, v0}, Lcom/cq/popo/PaneFrameWorkers$1;-><init>(Lcom/cq/popo/PaneFrameWorkers;I)V

    invoke-static {v2}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    aput-object v2, v1, p1

    .line 23
    move p1, v0

    goto :goto_0

    .line 33
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Object;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$100(Lcom/cq/popo/PaneFrameWorkers;)[Lcom/cq/popo/PaneFrameWorkers$Job;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    return-object p0
.end method

.method static synthetic access$200(Lcom/cq/popo/PaneFrameWorkers;)Z
    .locals 0

    .line 9
    iget-boolean p0, p0, Lcom/cq/popo/PaneFrameWorkers;->closed:Z

    return p0
.end method

.method static synthetic access$300(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Runnable;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/cq/popo/PaneFrameWorkers;->onIdle:Ljava/lang/Runnable;

    return-object p0
.end method

.method private static discard(Lcom/cq/popo/PaneFrameWorkers$Task;)V
    .locals 0

    .line 93
    :try_start_0
    invoke-interface {p0}, Lcom/cq/popo/PaneFrameWorkers$Task;->discard()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    goto :goto_0

    .line 94
    :catchall_0
    move-exception p0

    .line 97
    :goto_0
    return-void
.end method

.method private discardAndRelease(Lcom/cq/popo/PaneFrameWorkers$Job;)V
    .locals 5

    .line 101
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p1, Lcom/cq/popo/PaneFrameWorkers$Job;->task:Lcom/cq/popo/PaneFrameWorkers$Task;

    invoke-static {v1}, Lcom/cq/popo/PaneFrameWorkers;->discard(Lcom/cq/popo/PaneFrameWorkers$Task;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 103
    iget-object v1, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 104
    :try_start_1
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    iget v3, p1, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aget-object v2, v2, v3

    if-ne v2, p1, :cond_0

    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    iget p1, p1, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aput-object v0, v2, p1

    .line 105
    :cond_0
    monitor-exit v1

    .line 106
    nop

    .line 107
    return-void

    .line 105
    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 103
    :catchall_1
    move-exception v1

    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 104
    :try_start_2
    iget-object v3, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    iget v4, p1, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aget-object v3, v3, v4

    if-ne v3, p1, :cond_1

    iget-object v3, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    iget p1, p1, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aput-object v0, v3, p1

    .line 105
    :cond_1
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 106
    throw v1

    .line 105
    :catchall_2
    move-exception p1

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p1
.end method

.method private static index(I)I
    .locals 2

    .line 87
    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/4 v1, 0x2

    if-gt p0, v1, :cond_0

    .line 88
    sub-int/2addr p0, v0

    return p0

    .line 87
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "slot must be 1 or 2"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public busy(I)Z
    .locals 2

    .line 36
    invoke-static {p1}, Lcom/cq/popo/PaneFrameWorkers;->index(I)I

    move-result p1

    .line 37
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 38
    :try_start_0
    iget-object v1, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    aget-object p1, v1, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit v0

    return p1

    .line 39
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public close()V
    .locals 7

    .line 67
    const/4 v0, 0x2

    new-array v1, v0, [Lcom/cq/popo/PaneFrameWorkers$Job;

    .line 68
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 69
    :try_start_0
    iget-boolean v3, p0, Lcom/cq/popo/PaneFrameWorkers;->closed:Z

    if-eqz v3, :cond_0

    monitor-exit v2

    return-void

    .line 70
    :cond_0
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/cq/popo/PaneFrameWorkers;->closed:Z

    .line 71
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    iget-object v5, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    array-length v5, v5

    if-ge v4, v5, :cond_2

    .line 72
    iget-object v5, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    aget-object v5, v5, v4

    .line 73
    if-eqz v5, :cond_1

    iget v6, v5, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    if-nez v6, :cond_1

    .line 74
    iput v0, v5, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    .line 75
    aput-object v5, v1, v4

    .line 71
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 78
    :cond_2
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->executors:[Ljava/util/concurrent/ExecutorService;

    array-length v4, v2

    move v5, v3

    :goto_1
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    invoke-interface {v6}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 83
    :cond_3
    nop

    :goto_2
    if-ge v3, v0, :cond_5

    aget-object v2, v1, v3

    if-eqz v2, :cond_4

    invoke-direct {p0, v2}, Lcom/cq/popo/PaneFrameWorkers;->discardAndRelease(Lcom/cq/popo/PaneFrameWorkers$Job;)V

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 84
    :cond_5
    return-void

    .line 78
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public submit(ILcom/cq/popo/PaneFrameWorkers$Task;)Z
    .locals 3

    .line 44
    invoke-static {p1}, Lcom/cq/popo/PaneFrameWorkers;->index(I)I

    move-result p1

    .line 45
    if-eqz p2, :cond_2

    .line 46
    nop

    .line 47
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 48
    :try_start_0
    iget-boolean v1, p0, Lcom/cq/popo/PaneFrameWorkers;->closed:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    aget-object v1, v1, p1

    if-nez v1, :cond_0

    .line 49
    new-instance v1, Lcom/cq/popo/PaneFrameWorkers$Job;

    invoke-direct {v1, p0, p1, p2}, Lcom/cq/popo/PaneFrameWorkers$Job;-><init>(Lcom/cq/popo/PaneFrameWorkers;ILcom/cq/popo/PaneFrameWorkers$Task;)V

    .line 50
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->jobs:[Lcom/cq/popo/PaneFrameWorkers$Job;

    aput-object v1, v2, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :try_start_1
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers;->executors:[Ljava/util/concurrent/ExecutorService;

    aget-object p1, v2, p1

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    :try_start_2
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    .line 54
    :catch_0
    move-exception p1

    .line 55
    const/4 p1, 0x2

    iput p1, v1, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    .line 56
    goto :goto_0

    .line 59
    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 60
    if-eqz v1, :cond_1

    invoke-direct {p0, v1}, Lcom/cq/popo/PaneFrameWorkers;->discardAndRelease(Lcom/cq/popo/PaneFrameWorkers$Job;)V

    goto :goto_1

    .line 61
    :cond_1
    invoke-static {p2}, Lcom/cq/popo/PaneFrameWorkers;->discard(Lcom/cq/popo/PaneFrameWorkers$Task;)V

    .line 62
    :goto_1
    const/4 p1, 0x0

    return p1

    .line 59
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    .line 45
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "task"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
