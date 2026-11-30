.class public final synthetic Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiGestureBroker$1;

.field public final synthetic f$1:Lcom/cq/popo/MultiGestureBroker$Flight;

.field public final synthetic f$2:Lcom/cq/popo/MultiGestureBroker$Batch;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiGestureBroker$1;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/MultiGestureBroker$1;

    iput-object p2, p0, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;->f$1:Lcom/cq/popo/MultiGestureBroker$Flight;

    iput-object p3, p0, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;->f$2:Lcom/cq/popo/MultiGestureBroker$Batch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/MultiGestureBroker$1;

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;->f$1:Lcom/cq/popo/MultiGestureBroker$Flight;

    iget-object v2, p0, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;->f$2:Lcom/cq/popo/MultiGestureBroker$Batch;

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/MultiGestureBroker$1;->lambda$onCancelled$1$com-cq-popo-MultiGestureBroker$1(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V

    return-void
.end method
