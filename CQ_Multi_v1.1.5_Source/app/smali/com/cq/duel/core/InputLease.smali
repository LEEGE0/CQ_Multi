.class public final Lcom/cq/duel/core/InputLease;
.super Ljava/lang/Object;
.source "InputLease.java"


# instance fields
.field private captureAt:J

.field private generation:J

.field private module:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/duel/core/InputLease;->captureAt:J

    return-void
.end method

.method private static recent(JJ)Z
    .locals 2

    .line 7
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    cmp-long v0, p2, p0

    if-ltz v0, :cond_0

    sub-long/2addr p2, p0

    const-wide/16 p0, 0x708

    cmp-long p0, p2, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public declared-synchronized acceptFrame(JJ)Z
    .locals 0

    monitor-enter p0

    .line 9
    :try_start_0
    invoke-static {p1, p2, p3, p4}, Lcom/cq/duel/core/InputLease;->recent(JJ)Z

    move-result p3

    if-nez p3, :cond_0

    invoke-virtual {p0}, Lcom/cq/duel/core/InputLease;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 10
    :cond_0
    :try_start_1
    iput-wide p1, p0, Lcom/cq/duel/core/InputLease;->captureAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 8
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized activate(Ljava/lang/Object;)J
    .locals 4

    monitor-enter p0

    .line 13
    :try_start_0
    iget-object v0, p0, Lcom/cq/duel/core/InputLease;->module:Ljava/lang/Object;

    if-eq p1, v0, :cond_0

    iget-wide v0, p0, Lcom/cq/duel/core/InputLease;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/InputLease;->generation:J

    iput-object p1, p0, Lcom/cq/duel/core/InputLease;->module:Ljava/lang/Object;

    :cond_0
    iget-wide v0, p0, Lcom/cq/duel/core/InputLease;->generation:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 13
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized endModule()V
    .locals 4

    monitor-enter p0

    .line 15
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/cq/duel/core/InputLease;->module:Ljava/lang/Object;

    iget-wide v0, p0, Lcom/cq/duel/core/InputLease;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/InputLease;->generation:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 15
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized fresh(J)Z
    .locals 2

    monitor-enter p0

    .line 12
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/InputLease;->captureAt:J

    invoke-static {v0, v1, p1, p2}, Lcom/cq/duel/core/InputLease;->recent(JJ)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 12
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized invalidate()V
    .locals 2

    monitor-enter p0

    .line 16
    const-wide/16 v0, -0x1

    :try_start_0
    iput-wide v0, p0, Lcom/cq/duel/core/InputLease;->captureAt:J

    invoke-virtual {p0}, Lcom/cq/duel/core/InputLease;->endModule()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 16
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized permits(JJJ)Z
    .locals 2

    monitor-enter p0

    .line 14
    :try_start_0
    iget-object v0, p0, Lcom/cq/duel/core/InputLease;->module:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/cq/duel/core/InputLease;->generation:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_0

    invoke-virtual {p0, p5, p6}, Lcom/cq/duel/core/InputLease;->fresh(J)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p3, p4, p5, p6}, Lcom/cq/duel/core/InputLease;->recent(JJ)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    .line 14
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
