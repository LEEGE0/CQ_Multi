.class final Lcom/cq/popo/GameDiagnosticsArchive;
.super Ljava/lang/Object;
.source "GameDiagnosticsArchive.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/GameDiagnosticsArchive$Lease;
    }
.end annotation


# instance fields
.field private blockedThrough:J

.field private latest:Lcom/cq/popo/MultiDiagnostics$Snapshot;

.field private openLeases:I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->blockedThrough:J

    return-void
.end method

.method static synthetic access$200(Lcom/cq/popo/GameDiagnosticsArchive;Lcom/cq/popo/GameDiagnosticsArchive$Lease;J)V
    .locals 0

    .line 4
    invoke-direct {p0, p1, p2, p3}, Lcom/cq/popo/GameDiagnosticsArchive;->close(Lcom/cq/popo/GameDiagnosticsArchive$Lease;J)V

    return-void
.end method

.method private declared-synchronized close(Lcom/cq/popo/GameDiagnosticsArchive$Lease;J)V
    .locals 2

    monitor-enter p0

    .line 25
    :try_start_0
    invoke-static {p1}, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->access$100(Lcom/cq/popo/GameDiagnosticsArchive$Lease;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 26
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1, v0}, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->access$102(Lcom/cq/popo/GameDiagnosticsArchive$Lease;Z)Z

    .line 27
    iget p1, p0, Lcom/cq/popo/GameDiagnosticsArchive;->openLeases:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/cq/popo/GameDiagnosticsArchive;->openLeases:I

    .line 29
    iget-wide v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->blockedThrough:J

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/cq/popo/GameDiagnosticsArchive;->blockedThrough:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    monitor-exit p0

    return-void

    .line 24
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method declared-synchronized latest()Lcom/cq/popo/MultiDiagnostics$Snapshot;
    .locals 1

    monitor-enter p0

    .line 9
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->latest:Lcom/cq/popo/MultiDiagnostics$Snapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 9
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized open()Lcom/cq/popo/GameDiagnosticsArchive$Lease;
    .locals 3

    monitor-enter p0

    .line 12
    :try_start_0
    iget v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->openLeases:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->openLeases:I

    .line 13
    new-instance v0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    iget-object v1, p0, Lcom/cq/popo/GameDiagnosticsArchive;->latest:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/cq/popo/GameDiagnosticsArchive$Lease;-><init>(Lcom/cq/popo/GameDiagnosticsArchive;Lcom/cq/popo/MultiDiagnostics$Snapshot;Lcom/cq/popo/GameDiagnosticsArchive$1;)V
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

.method declared-synchronized reset()V
    .locals 1

    monitor-enter p0

    .line 22
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->latest:Lcom/cq/popo/MultiDiagnostics$Snapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 22
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized sample(IJLcom/cq/popo/MultiDiagnostics$Snapshot;)V
    .locals 2

    monitor-enter p0

    .line 17
    const/4 v0, 0x1

    if-lt p1, v0, :cond_2

    const/4 v0, 0x2

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 18
    :cond_0
    :try_start_0
    iget v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->openLeases:I

    if-nez v0, :cond_1

    iget-wide v0, p0, Lcom/cq/popo/GameDiagnosticsArchive;->blockedThrough:J

    cmp-long p2, p2, v0

    if-lez p2, :cond_1

    if-eqz p4, :cond_1

    iget-object p2, p0, Lcom/cq/popo/GameDiagnosticsArchive;->latest:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    invoke-virtual {p4, p1, p2}, Lcom/cq/popo/MultiDiagnostics$Snapshot;->withFreshFrame(ILcom/cq/popo/MultiDiagnostics$Snapshot;)Lcom/cq/popo/MultiDiagnostics$Snapshot;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/GameDiagnosticsArchive;->latest:Lcom/cq/popo/MultiDiagnostics$Snapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    :cond_1
    monitor-exit p0

    return-void

    .line 16
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 17
    :cond_2
    :goto_0
    monitor-exit p0

    return-void
.end method
