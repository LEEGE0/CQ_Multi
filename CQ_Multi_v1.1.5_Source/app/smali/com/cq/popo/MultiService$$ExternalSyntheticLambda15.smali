.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:Lcom/cq/popo/PopoService$FrameRequest;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;->f$0:Lcom/cq/popo/MultiService;

    iput-object p2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;->f$1:Lcom/cq/popo/PopoService$FrameRequest;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;->f$0:Lcom/cq/popo/MultiService;

    iget-object v1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda15;->f$1:Lcom/cq/popo/PopoService$FrameRequest;

    invoke-virtual {v0, v1}, Lcom/cq/popo/MultiService;->lambda$analyzeFrame$14$com-cq-popo-MultiService(Lcom/cq/popo/PopoService$FrameRequest;)V

    return-void
.end method
