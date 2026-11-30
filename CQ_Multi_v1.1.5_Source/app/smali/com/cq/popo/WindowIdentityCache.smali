.class public final Lcom/cq/popo/WindowIdentityCache;
.super Ljava/lang/Object;
.source "WindowIdentityCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/WindowIdentityCache$Entry;,
        Lcom/cq/popo/WindowIdentityCache$Key;,
        Lcom/cq/popo/WindowIdentityCache$Job;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final REFRESH_CONTINUITY_MS:J = 0x4b0L


# instance fields
.field private epoch:J

.field private final inFlight:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/cq/popo/WindowIdentityCache$Job;",
            ">;"
        }
    .end annotation
.end field

.field private final live:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/cq/popo/WindowIdentityCache$Entry<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private sequence:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    return-void
.end method

.method private current(Lcom/cq/popo/WindowIdentityCache$Job;)Lcom/cq/popo/WindowIdentityCache$Entry;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/WindowIdentityCache$Job;",
            ")",
            "Lcom/cq/popo/WindowIdentityCache$Entry<",
            "TT;>;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget-object v1, p1, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v1, v1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    .line 76
    invoke-static {p1}, Lcom/cq/popo/WindowIdentityCache$Job;->access$200(Lcom/cq/popo/WindowIdentityCache$Job;)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/cq/popo/WindowIdentityCache;->epoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget-object v2, p1, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {v1, v2}, Lcom/cq/popo/WindowIdentityCache$Key;->access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->pending:J

    invoke-static {p1}, Lcom/cq/popo/WindowIdentityCache$Job;->access$300(Lcom/cq/popo/WindowIdentityCache$Job;)J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method


# virtual methods
.method public declared-synchronized abandon(Lcom/cq/popo/WindowIdentityCache$Job;)Z
    .locals 3

    monitor-enter p0

    .line 85
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    iget-object v1, p1, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v1, v1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    iget-object v2, p1, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v2, v2, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    invoke-direct {p0, p1}, Lcom/cq/popo/WindowIdentityCache;->current(Lcom/cq/popo/WindowIdentityCache$Job;)Lcom/cq/popo/WindowIdentityCache$Entry;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_1

    monitor-exit p0

    return v1

    :cond_1
    const-wide/16 v0, 0x0

    :try_start_2
    iput-wide v0, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->pending:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 84
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized begin(Lcom/cq/popo/WindowIdentityCache$Key;J)Lcom/cq/popo/WindowIdentityCache$Job;
    .locals 8

    monitor-enter p0

    .line 70
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    .line 71
    if-eqz v0, :cond_2

    iget-object v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {v1, p1}, Lcom/cq/popo/WindowIdentityCache$Key;->access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->value:Ljava/lang/Object;

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2

    :cond_0
    iget-object v1, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    iget v2, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-wide v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->retryAt:J

    cmp-long p2, p2, v1

    if-gez p2, :cond_1

    goto :goto_0

    .line 72
    :cond_1
    iget-wide p2, p0, Lcom/cq/popo/WindowIdentityCache;->sequence:J

    const-wide/16 v1, 0x1

    add-long/2addr p2, v1

    iput-wide p2, p0, Lcom/cq/popo/WindowIdentityCache;->sequence:J

    iput-wide p2, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->pending:J

    new-instance p2, Lcom/cq/popo/WindowIdentityCache$Job;

    iget-object v2, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget-wide v3, p0, Lcom/cq/popo/WindowIdentityCache;->epoch:J

    iget-wide v5, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->pending:J

    const/4 v7, 0x0

    move-object v1, p2

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/WindowIdentityCache$Job;-><init>(Lcom/cq/popo/WindowIdentityCache$Key;JJLcom/cq/popo/WindowIdentityCache$1;)V

    iget-object p3, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    iget p1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p2

    .line 71
    :cond_2
    :goto_0
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 69
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized complete(Lcom/cq/popo/WindowIdentityCache$Job;Ljava/lang/Object;J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/WindowIdentityCache$Job;",
            "TT;J)Z"
        }
    .end annotation

    monitor-enter p0

    .line 79
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    iget-object v1, p1, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v1, v1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->inFlight:Ljava/util/Map;

    iget-object v2, p1, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iget v2, v2, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-direct {p0, p1}, Lcom/cq/popo/WindowIdentityCache;->current(Lcom/cq/popo/WindowIdentityCache$Job;)Lcom/cq/popo/WindowIdentityCache$Entry;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_1

    monitor-exit p0

    return v1

    .line 81
    :cond_1
    const-wide/16 v0, 0x0

    :try_start_2
    iput-wide v0, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->pending:J

    iput-object p2, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->value:Ljava/lang/Object;

    iput-wide v0, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J

    if-nez p2, :cond_2

    const-wide/16 v0, 0x1f4

    add-long/2addr v0, p3

    :cond_2
    iput-wide v0, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->retryAt:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 78
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized epoch()J
    .locals 2

    monitor-enter p0

    .line 34
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowIdentityCache;->epoch:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 34
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized get(Lcom/cq/popo/WindowIdentityCache$Key;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/WindowIdentityCache$Key;",
            ")TT;"
        }
    .end annotation

    monitor-enter p0

    .line 61
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {v1, p1}, Lcom/cq/popo/WindowIdentityCache$Key;->access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-wide v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_0

    iget-object p1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->value:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return-object p1

    .line 61
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized invalidate()V
    .locals 4

    monitor-enter p0

    .line 35
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowIdentityCache;->epoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/WindowIdentityCache;->epoch:J

    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 35
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized invalidateWindow(I)V
    .locals 3

    monitor-enter p0

    .line 37
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v2, Lcom/cq/popo/WindowIdentityCache$Entry;

    iget-object v0, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-direct {v2, v0}, Lcom/cq/popo/WindowIdentityCache$Entry;-><init>(Lcom/cq/popo/WindowIdentityCache$Key;)V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    :cond_0
    monitor-exit p0

    return-void

    .line 36
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized known(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    monitor-enter p0

    .line 40
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/popo/WindowIdentityCache$Entry;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->value:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p1

    .line 40
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized reconcile(Ljava/util/List;J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cq/popo/WindowIdentityCache$Key;",
            ">;J)Z"
        }
    .end annotation

    monitor-enter p0

    .line 53
    :try_start_0
    iget-wide v0, p0, Lcom/cq/popo/WindowIdentityCache;->epoch:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p2, p2, v0

    if-eqz p2, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 54
    :cond_0
    :try_start_1
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 55
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/popo/WindowIdentityCache$Key;

    .line 56
    iget v0, p3, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget v1, p3, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    .line 57
    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {v0, p3}, Lcom/cq/popo/WindowIdentityCache$Key;->access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget v1, p3, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/cq/popo/WindowIdentityCache$Entry;

    invoke-direct {v2, p3}, Lcom/cq/popo/WindowIdentityCache$Entry;-><init>(Lcom/cq/popo/WindowIdentityCache$Key;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :cond_2
    goto :goto_0

    .line 59
    :cond_3
    iget-object p1, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 52
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized refreshDeadline(Lcom/cq/popo/WindowIdentityCache$Key;)J
    .locals 2

    monitor-enter p0

    .line 67
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {v1, p1}, Lcom/cq/popo/WindowIdentityCache$Key;->access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-wide v0, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    monitor-exit p0

    return-wide v0

    .line 67
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized refreshWindow(IJ)V
    .locals 4

    monitor-enter p0

    .line 43
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/popo/WindowIdentityCache$Entry;

    .line 44
    if-eqz p1, :cond_1

    iget-object v0, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->value:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 45
    iget-wide v0, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide/16 v0, 0x4b0

    add-long/2addr p2, v0

    iput-wide p2, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J

    .line 48
    :cond_0
    iput-wide v2, p1, Lcom/cq/popo/WindowIdentityCache$Entry;->pending:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    :cond_1
    monitor-exit p0

    return-void

    .line 42
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized refreshing(Lcom/cq/popo/WindowIdentityCache$Key;J)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/WindowIdentityCache$Key;",
            "J)TT;"
        }
    .end annotation

    monitor-enter p0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/WindowIdentityCache;->live:Ljava/util/Map;

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/WindowIdentityCache$Entry;

    .line 65
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    invoke-static {v1, p1}, Lcom/cq/popo/WindowIdentityCache$Key;->access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-wide v1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->refreshUntil:J

    cmp-long p1, v1, p2

    if-lez p1, :cond_0

    iget-object p1, v0, Lcom/cq/popo/WindowIdentityCache$Entry;->value:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return-object p1

    .line 63
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
