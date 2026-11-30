.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/cq/popo/PopoService$FrameRequest;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;JLcom/cq/popo/PopoService$FrameRequest;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;->f$0:Lcom/cq/popo/MultiService;

    iput-wide p2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;->f$1:J

    iput-object p4, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;->f$2:Lcom/cq/popo/PopoService$FrameRequest;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;->f$0:Lcom/cq/popo/MultiService;

    iget-wide v1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;->f$1:J

    iget-object v3, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda11;->f$2:Lcom/cq/popo/PopoService$FrameRequest;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cq/popo/MultiService;->lambda$processScreenshot$10$com-cq-popo-MultiService(JLcom/cq/popo/PopoService$FrameRequest;)V

    return-void
.end method
