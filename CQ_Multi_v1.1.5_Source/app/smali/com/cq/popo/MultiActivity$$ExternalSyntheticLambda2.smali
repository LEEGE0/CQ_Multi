.class public final synthetic Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lcom/cq/popo/MultiActivity$DiagnosticExport;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiActivity;Landroid/net/Uri;Lcom/cq/popo/MultiActivity$DiagnosticExport;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;->f$0:Lcom/cq/popo/MultiActivity;

    iput-object p2, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;->f$2:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;->f$0:Lcom/cq/popo/MultiActivity;

    iget-object v1, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;->f$2:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/MultiActivity;->lambda$onActivityResult$12$com-cq-popo-MultiActivity(Landroid/net/Uri;Lcom/cq/popo/MultiActivity$DiagnosticExport;)V

    return-void
.end method
