.class final Lcom/cq/popo/GameDiagnosticsArchive$Lease;
.super Ljava/lang/Object;
.source "GameDiagnosticsArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/GameDiagnosticsArchive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Lease"
.end annotation


# instance fields
.field private closed:Z

.field final game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

.field private final owner:Lcom/cq/popo/GameDiagnosticsArchive;


# direct methods
.method private constructor <init>(Lcom/cq/popo/GameDiagnosticsArchive;Lcom/cq/popo/MultiDiagnostics$Snapshot;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->owner:Lcom/cq/popo/GameDiagnosticsArchive;

    iput-object p2, p0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/popo/GameDiagnosticsArchive;Lcom/cq/popo/MultiDiagnostics$Snapshot;Lcom/cq/popo/GameDiagnosticsArchive$1;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/GameDiagnosticsArchive$Lease;-><init>(Lcom/cq/popo/GameDiagnosticsArchive;Lcom/cq/popo/MultiDiagnostics$Snapshot;)V

    return-void
.end method

.method static synthetic access$100(Lcom/cq/popo/GameDiagnosticsArchive$Lease;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->closed:Z

    return p0
.end method

.method static synthetic access$102(Lcom/cq/popo/GameDiagnosticsArchive$Lease;Z)Z
    .locals 0

    .line 32
    iput-boolean p1, p0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->closed:Z

    return p1
.end method


# virtual methods
.method close(J)V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->owner:Lcom/cq/popo/GameDiagnosticsArchive;

    invoke-static {v0, p0, p1, p2}, Lcom/cq/popo/GameDiagnosticsArchive;->access$200(Lcom/cq/popo/GameDiagnosticsArchive;Lcom/cq/popo/GameDiagnosticsArchive$Lease;J)V

    return-void
.end method
