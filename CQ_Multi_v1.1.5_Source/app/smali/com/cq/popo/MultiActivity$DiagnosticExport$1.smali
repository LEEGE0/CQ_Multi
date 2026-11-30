.class Lcom/cq/popo/MultiActivity$DiagnosticExport$1;
.super Ljava/io/FilterOutputStream;
.source "MultiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/MultiActivity$DiagnosticExport;->writeTo(Ljava/io/OutputStream;Lcom/cq/popo/MultiDiagnostics$FrameEncoder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/MultiActivity$DiagnosticExport;


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiActivity$DiagnosticExport;Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport$1;->this$0:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    invoke-direct {p0, p2}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity$DiagnosticExport$1;->flush()V

    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/cq/popo/MultiActivity$DiagnosticExport$1;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
