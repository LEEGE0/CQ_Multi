.class public final Lcom/cq/duel/core/AsyncFrameGate;
.super Ljava/lang/Object;
.source "AsyncFrameGate.java"


# instance fields
.field private closed:Z

.field private epoch:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 2

    monitor-enter p0

    .line 11
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->closed:Z

    iget v1, p0, Lcom/cq/duel/core/AsyncFrameGate;->epoch:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/cq/duel/core/AsyncFrameGate;->epoch:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 11
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized current(I)Z
    .locals 1

    monitor-enter p0

    .line 8
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->closed:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->epoch:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    .line 8
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized invalidate()V
    .locals 1

    monitor-enter p0

    .line 9
    :try_start_0
    iget v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->epoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->epoch:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 9
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isOpen()Z
    .locals 1

    monitor-enter p0

    .line 10
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v0, v0, 0x1

    monitor-exit p0

    return v0

    .line 10
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized token()I
    .locals 1

    monitor-enter p0

    .line 7
    :try_start_0
    iget v0, p0, Lcom/cq/duel/core/AsyncFrameGate;->epoch:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 7
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
