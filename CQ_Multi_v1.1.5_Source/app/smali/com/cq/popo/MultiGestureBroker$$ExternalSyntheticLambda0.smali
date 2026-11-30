.class public final synthetic Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/cq/popo/MultiGestureBroker$Request;


# direct methods
.method public synthetic constructor <init>(ZLcom/cq/popo/MultiGestureBroker$Request;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;->f$0:Z

    iput-object p2, p0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;->f$1:Lcom/cq/popo/MultiGestureBroker$Request;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-boolean v0, p0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;->f$0:Z

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker$$ExternalSyntheticLambda0;->f$1:Lcom/cq/popo/MultiGestureBroker$Request;

    invoke-static {v0, v1}, Lcom/cq/popo/MultiGestureBroker;->lambda$postResult$4(ZLcom/cq/popo/MultiGestureBroker$Request;)V

    return-void
.end method
