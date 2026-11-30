.class final Lcom/cq/popo/MultiActivity$DiagnosticExport;
.super Ljava/lang/Object;
.source "MultiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DiagnosticExport"
.end annotation


# instance fields
.field final current:Lcom/cq/popo/MultiDiagnostics$Snapshot;

.field final game:Lcom/cq/popo/MultiDiagnostics$Snapshot;


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiDiagnostics$Snapshot;Lcom/cq/popo/MultiDiagnostics$Snapshot;)V
    .locals 0

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport;->current:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iput-object p2, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    return-void
.end method


# virtual methods
.method writeTo(Ljava/io/OutputStream;Lcom/cq/popo/MultiDiagnostics$FrameEncoder;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Lcom/cq/popo/MultiActivity$DiagnosticExport$1;

    invoke-direct {v1, p0, p1}, Lcom/cq/popo/MultiActivity$DiagnosticExport$1;-><init>(Lcom/cq/popo/MultiActivity$DiagnosticExport;Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 122
    :try_start_0
    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string v1, "current-record.zip"

    invoke-direct {p1, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    iget-object p1, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport;->current:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    invoke-virtual {p1, v0, p2}, Lcom/cq/popo/MultiDiagnostics$Snapshot;->writeZip(Ljava/io/OutputStream;Lcom/cq/popo/MultiDiagnostics$FrameEncoder;)V

    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 123
    iget-object p1, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    if-eqz p1, :cond_0

    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string v1, "game-record.zip"

    invoke-direct {p1, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    iget-object p1, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    invoke-virtual {p1, v0, p2}, Lcom/cq/popo/MultiDiagnostics$Snapshot;->writeZip(Ljava/io/OutputStream;Lcom/cq/popo/MultiDiagnostics$FrameEncoder;)V

    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    :cond_0
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 125
    return-void

    .line 121
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method
