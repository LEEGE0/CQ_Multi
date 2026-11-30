.class public final Lcom/cq/popo/core/SessionGate;
.super Ljava/lang/Object;
.source "SessionGate.java"


# instance fields
.field private generation:I

.field private running:Z

.field private target:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/core/SessionGate;->target:Ljava/lang/String;

    .line 2
    return-void
.end method


# virtual methods
.method public declared-synchronized accepts(ILjava/lang/String;)Z
    .locals 1

    monitor-enter p0

    .line 8
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/popo/core/SessionGate;->running:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cq/popo/core/SessionGate;->generation:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/cq/popo/core/SessionGate;->target:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :cond_0
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 8
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized running()Z
    .locals 1

    monitor-enter p0

    .line 10
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/popo/core/SessionGate;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 10
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized start(Ljava/lang/String;)I
    .locals 1

    monitor-enter p0

    .line 6
    :try_start_0
    iput-object p1, p0, Lcom/cq/popo/core/SessionGate;->target:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/core/SessionGate;->running:Z

    iget v0, p0, Lcom/cq/popo/core/SessionGate;->generation:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cq/popo/core/SessionGate;->generation:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 6
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 7
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/cq/popo/core/SessionGate;->running:Z

    iget v0, p0, Lcom/cq/popo/core/SessionGate;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cq/popo/core/SessionGate;->generation:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 7
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized target()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 11
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/core/SessionGate;->target:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 11
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized token()I
    .locals 1

    monitor-enter p0

    .line 9
    :try_start_0
    iget v0, p0, Lcom/cq/popo/core/SessionGate;->generation:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 9
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
