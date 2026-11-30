.class public final Lcom/cq/popo/WindowMetadataCache;
.super Ljava/lang/Object;
.source "WindowMetadataCache.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final MAX_AGE_MS:J = 0x4b0L


# instance fields
.field private capturedAt:J

.field private epoch:J

.field private value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized epoch()J
    .locals 2

    monitor-enter p0

    .line 12
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->epoch:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 12
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized fresh(J)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    monitor-enter p0

    .line 31
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->capturedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->capturedAt:J

    cmp-long v0, v0, p1

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->capturedAt:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x4b0

    cmp-long p1, p1, v0

    if-gtz p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/WindowMetadataCache;->value:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return-object p1

    .line 31
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized invalidate()V
    .locals 4

    monitor-enter p0

    .line 16
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->epoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->epoch:J

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/WindowMetadataCache;->value:Ljava/lang/Object;

    .line 18
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->capturedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    monitor-exit p0

    return-void

    .line 15
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized publish(Ljava/lang/Object;JJ)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JJ)Z"
        }
    .end annotation

    monitor-enter p0

    .line 23
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowMetadataCache;->epoch:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p4, p4, v0

    if-eqz p4, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 24
    :cond_0
    :try_start_1
    iput-object p1, p0, Lcom/cq/popo/WindowMetadataCache;->value:Ljava/lang/Object;

    .line 25
    iput-wide p2, p0, Lcom/cq/popo/WindowMetadataCache;->capturedAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 22
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
