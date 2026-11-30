.class final Lcom/cq/popo/MultiActivity$DiagnosticState;
.super Ljava/lang/Object;
.source "MultiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DiagnosticState"
.end annotation


# instance fields
.field final game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

.field final lease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

.field final pending:Lcom/cq/popo/MultiActivity$DiagnosticExport;


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiActivity$DiagnosticExport;Lcom/cq/popo/MultiDiagnostics$Snapshot;Lcom/cq/popo/GameDiagnosticsArchive$Lease;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiActivity$DiagnosticState;->pending:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    iput-object p2, p0, Lcom/cq/popo/MultiActivity$DiagnosticState;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iput-object p3, p0, Lcom/cq/popo/MultiActivity$DiagnosticState;->lease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    return-void
.end method
