.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda22;->f$0:Lcom/cq/popo/MultiService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda22;->f$0:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->lambda$discoverIdentity$5$com-cq-popo-MultiService()V

    return-void
.end method
