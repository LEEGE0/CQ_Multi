.class public final Lcom/cq/duel/core/CombatInputGate;
.super Ljava/lang/Object;
.source "CombatInputGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/CombatInputGate$Foreground;
    }
.end annotation


# instance fields
.field private armed:Z

.field private combatEpoch:J

.field private confirmedGame:Z

.field private height:I

.field private latest:Lcom/cq/duel/core/CombatInputGate$Foreground;

.field private observationEpoch:J

.field private running:Z

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    iput-object v0, p0, Lcom/cq/duel/core/CombatInputGate;->latest:Lcom/cq/duel/core/CombatInputGate$Foreground;

    return-void
.end method

.method private landscape()Z
    .locals 2

    .line 71
    iget v0, p0, Lcom/cq/duel/core/CombatInputGate;->height:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cq/duel/core/CombatInputGate;->width:I

    iget v1, p0, Lcom/cq/duel/core/CombatInputGate;->height:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public declared-synchronized arm(Lcom/cq/duel/core/DuelEngine$Screen;)Z
    .locals 4

    monitor-enter p0

    .line 48
    :try_start_0
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, v0, :cond_1

    :cond_0
    iget-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/cq/duel/core/CombatInputGate;->landscape()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z

    .line 49
    :cond_1
    iget-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 47
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized armAfterStart()Z
    .locals 4

    monitor-enter p0

    .line 53
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/cq/duel/core/CombatInputGate;->landscape()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z

    .line 54
    :cond_1
    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 52
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized armAfterStart(J)Z
    .locals 2

    monitor-enter p0

    .line 58
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/cq/duel/core/CombatInputGate;->armAfterStart()Z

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

    .line 58
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized armed()Z
    .locals 1

    monitor-enter p0

    .line 70
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 70
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized begin()V
    .locals 1

    monitor-enter p0

    .line 12
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/duel/core/CombatInputGate;->stop()V

    .line 13
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    monitor-exit p0

    return-void

    .line 11
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized combatAllowed()Z
    .locals 1

    monitor-enter p0

    .line 67
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/cq/duel/core/CombatInputGate;->landscape()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 67
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized combatEpoch()J
    .locals 2

    monitor-enter p0

    .line 60
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 60
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized commandsAllowed()Z
    .locals 2

    monitor-enter p0

    .line 69
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/duel/core/CombatInputGate;->latest:Lcom/cq/duel/core/CombatInputGate$Foreground;

    sget-object v1, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/cq/duel/core/CombatInputGate;->landscape()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 69
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized endCombat()V
    .locals 4

    monitor-enter p0

    .line 66
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 66
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized mayObserveGame()Z
    .locals 1

    monitor-enter p0

    .line 68
    :try_start_0
    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 68
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized observationEpoch()J
    .locals 2

    monitor-enter p0

    .line 34
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->observationEpoch:J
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

.method public declared-synchronized observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V
    .locals 4

    monitor-enter p0

    .line 25
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->observationEpoch:J

    .line 26
    iput-object p1, p0, Lcom/cq/duel/core/CombatInputGate;->latest:Lcom/cq/duel/core/CombatInputGate$Foreground;

    .line 27
    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z

    goto :goto_0

    .line 28
    :cond_0
    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    if-ne p1, v0, :cond_1

    .line 29
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z

    .line 30
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    .line 31
    iput-boolean p1, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 24
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized observeForeground(JLcom/cq/duel/core/CombatInputGate$Foreground;)Z
    .locals 2

    monitor-enter p0

    .line 36
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->observationEpoch:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 37
    :cond_0
    :try_start_1
    invoke-virtual {p0, p3}, Lcom/cq/duel/core/CombatInputGate;->observeForeground(Lcom/cq/duel/core/CombatInputGate$Foreground;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 35
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized observeScene(Lcom/cq/duel/core/DuelEngine$Screen;J)V
    .locals 0

    monitor-enter p0

    .line 63
    :try_start_0
    sget-object p2, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p2, :cond_1

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, p2, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    sget-object p2, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p2, :cond_2

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p2, :cond_2

    invoke-virtual {p0}, Lcom/cq/duel/core/CombatInputGate;->endCombat()V

    goto :goto_1

    .line 63
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/cq/duel/core/CombatInputGate;->arm(Lcom/cq/duel/core/DuelEngine$Screen;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    .line 62
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop()V
    .locals 4

    monitor-enter p0

    .line 16
    :try_start_0
    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->observationEpoch:J

    iget-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    .line 17
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->running:Z

    .line 18
    iput-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->confirmedGame:Z

    .line 19
    iput-boolean v0, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z

    .line 20
    sget-object v1, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    iput-object v1, p0, Lcom/cq/duel/core/CombatInputGate;->latest:Lcom/cq/duel/core/CombatInputGate$Foreground;

    .line 21
    iput v0, p0, Lcom/cq/duel/core/CombatInputGate;->width:I

    .line 22
    iput v0, p0, Lcom/cq/duel/core/CombatInputGate;->height:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    monitor-exit p0

    return-void

    .line 15
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized updateGeometry(II)Z
    .locals 4

    monitor-enter p0

    .line 41
    :try_start_0
    iget v0, p0, Lcom/cq/duel/core/CombatInputGate;->width:I

    const/4 v1, 0x0

    if-ne v0, p1, :cond_1

    iget v0, p0, Lcom/cq/duel/core/CombatInputGate;->height:I

    if-eq v0, p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 42
    :goto_1
    iput p1, p0, Lcom/cq/duel/core/CombatInputGate;->width:I

    .line 43
    iput p2, p0, Lcom/cq/duel/core/CombatInputGate;->height:I

    .line 44
    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/cq/duel/core/CombatInputGate;->landscape()Z

    move-result p1

    if-nez p1, :cond_3

    :cond_2
    iget-wide p1, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/cq/duel/core/CombatInputGate;->combatEpoch:J

    iput-boolean v1, p0, Lcom/cq/duel/core/CombatInputGate;->armed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    :cond_3
    monitor-exit p0

    return v0

    .line 40
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
