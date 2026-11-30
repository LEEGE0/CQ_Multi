.class public final Lcom/cq/popo/DuelWaitPolicy;
.super Ljava/lang/Object;
.source "DuelWaitPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/DuelWaitPolicy$Phase;
    }
.end annotation


# instance fields
.field private admitted:Z

.field private noTickets:Z

.field private pending:Z

.field private phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

.field private returnCommitted:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    return-void
.end method


# virtual methods
.method public declared-synchronized active()Z
    .locals 2

    monitor-enter p0

    .line 8
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 8
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized admit()V
    .locals 1

    monitor-enter p0

    .line 55
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    .line 55
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized emptyEntry()V
    .locals 1

    monitor-enter p0

    .line 57
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cq/popo/DuelWaitPolicy;->returnToTown(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    .line 57
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized leftTown()V
    .locals 2

    monitor-enter p0

    .line 44
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    .line 44
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized observeEnabled(Z)V
    .locals 0

    monitor-enter p0

    .line 58
    if-nez p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    if-nez p1, :cond_0

    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 58
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 58
    :cond_0
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized observeWaiting(Z)V
    .locals 0

    monitor-enter p0

    .line 11
    if-nez p1, :cond_0

    const/4 p1, 0x0

    :try_start_0
    iput-boolean p1, p0, Lcom/cq/popo/DuelWaitPolicy;->noTickets:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 11
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 11
    :cond_0
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized onDuelMenu(ZZ)V
    .locals 2

    monitor-enter p0

    .line 29
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/cq/popo/DuelWaitPolicy;->observeWaiting(Z)V

    .line 30
    iget-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne v0, v1, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    iget-boolean p1, p0, Lcom/cq/popo/DuelWaitPolicy;->noTickets:Z

    if-nez p1, :cond_0

    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    :cond_0
    monitor-exit p0

    return-void

    .line 28
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onManualDuel(Z)Z
    .locals 2

    monitor-enter p0

    .line 34
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    :try_start_0
    iget-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    .line 36
    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->noTickets:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 33
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 34
    :cond_1
    :goto_0
    monitor-exit p0

    return v0
.end method

.method public declared-synchronized onTown(ZZZ)Z
    .locals 3

    monitor-enter p0

    .line 14
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/cq/popo/DuelWaitPolicy;->observeWaiting(Z)V

    .line 15
    iget-object p3, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne p3, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/cq/popo/DuelWaitPolicy;->observeEnabled(Z)V

    .line 16
    :cond_0
    iget-object p3, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;

    const/4 v1, 0x0

    if-ne p3, v0, :cond_1

    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v1

    .line 17
    :cond_1
    :try_start_1
    iget-object p3, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x1

    if-ne p3, v0, :cond_2

    monitor-exit p0

    return v2

    .line 18
    :cond_2
    :try_start_2
    iget-object p3, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne p3, v0, :cond_4

    .line 19
    if-nez p1, :cond_3

    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v1

    .line 20
    :cond_3
    monitor-exit p0

    return v2

    .line 24
    :cond_4
    if-eqz p1, :cond_5

    if-eqz p2, :cond_5

    :try_start_3
    iget-boolean p1, p0, Lcom/cq/popo/DuelWaitPolicy;->noTickets:Z

    if-nez p1, :cond_5

    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v2

    .line 25
    :cond_5
    monitor-exit p0

    return v1

    .line 13
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized pendingAdmission()V
    .locals 1

    monitor-enter p0

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    .line 53
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized phase()Lcom/cq/popo/DuelWaitPolicy$Phase;
    .locals 1

    monitor-enter p0

    .line 10
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 10
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized reset()V
    .locals 1

    monitor-enter p0

    .line 67
    :try_start_0
    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->noTickets:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 67
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized result(Z)V
    .locals 1

    monitor-enter p0

    .line 59
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/DuelWaitPolicy;->result(ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 59
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized result(ZZ)V
    .locals 3

    monitor-enter p0

    .line 61
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    :try_start_0
    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->noTickets:Z

    .line 62
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    .line 63
    iget-boolean v2, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    if-nez v2, :cond_2

    if-nez p1, :cond_2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :cond_2
    :goto_0
    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    .line 64
    iget-boolean p1, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    if-eqz p1, :cond_3

    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;

    goto :goto_1

    :cond_3
    sget-object p1, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    :goto_1
    iput-object p1, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    monitor-exit p0

    return-void

    .line 60
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized resumeTownDeparture()Z
    .locals 2

    monitor-enter p0

    .line 41
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 41
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 40
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized returnToTown(Z)V
    .locals 1

    monitor-enter p0

    .line 66
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/DuelWaitPolicy;->result(ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 66
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized returning()Z
    .locals 2

    monitor-enter p0

    .line 9
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 9
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized settleAdmission(Z)V
    .locals 1

    monitor-enter p0

    .line 54
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/DuelWaitPolicy;->admit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    .line 54
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized yieldUnchargedFarm()Z
    .locals 2

    monitor-enter p0

    .line 48
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->admitted:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/popo/DuelWaitPolicy;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-object v0, p0, Lcom/cq/popo/DuelWaitPolicy;->phase:Lcom/cq/popo/DuelWaitPolicy$Phase;

    iput-boolean v1, p0, Lcom/cq/popo/DuelWaitPolicy;->returnCommitted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 48
    :cond_1
    :goto_0
    monitor-exit p0

    return v1

    .line 47
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
