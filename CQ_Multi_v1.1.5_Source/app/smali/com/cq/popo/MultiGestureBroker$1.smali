.class Lcom/cq/popo/MultiGestureBroker$1;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/MultiGestureBroker;->advance(Lcom/cq/popo/MultiGestureBroker$Flight;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/MultiGestureBroker;

.field final synthetic val$active:Lcom/cq/popo/MultiGestureBroker$Flight;

.field final synthetic val$batch:Lcom/cq/popo/MultiGestureBroker$Batch;


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker$1;->this$0:Lcom/cq/popo/MultiGestureBroker;

    iput-object p2, p0, Lcom/cq/popo/MultiGestureBroker$1;->val$active:Lcom/cq/popo/MultiGestureBroker$Flight;

    iput-object p3, p0, Lcom/cq/popo/MultiGestureBroker$1;->val$batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCancelled$1$com-cq-popo-MultiGestureBroker$1(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$1;->this$0:Lcom/cq/popo/MultiGestureBroker;

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lcom/cq/popo/MultiGestureBroker;->access$100(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V

    return-void
.end method

.method synthetic lambda$onCompleted$0$com-cq-popo-MultiGestureBroker$1(Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$1;->this$0:Lcom/cq/popo/MultiGestureBroker;

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Lcom/cq/popo/MultiGestureBroker;->access$100(Lcom/cq/popo/MultiGestureBroker;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;Z)V

    return-void
.end method

.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 3

    .line 175
    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$1;->this$0:Lcom/cq/popo/MultiGestureBroker;

    invoke-static {p1}, Lcom/cq/popo/MultiGestureBroker;->access$000(Lcom/cq/popo/MultiGestureBroker;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$1;->val$active:Lcom/cq/popo/MultiGestureBroker$Flight;

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker$1;->val$batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    new-instance v2, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/MultiGestureBroker$1;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 3

    .line 174
    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$1;->this$0:Lcom/cq/popo/MultiGestureBroker;

    invoke-static {p1}, Lcom/cq/popo/MultiGestureBroker;->access$000(Lcom/cq/popo/MultiGestureBroker;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$1;->val$active:Lcom/cq/popo/MultiGestureBroker$Flight;

    iget-object v1, p0, Lcom/cq/popo/MultiGestureBroker$1;->val$batch:Lcom/cq/popo/MultiGestureBroker$Batch;

    new-instance v2, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, v1}, Lcom/cq/popo/MultiGestureBroker$1$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/MultiGestureBroker$1;Lcom/cq/popo/MultiGestureBroker$Flight;Lcom/cq/popo/MultiGestureBroker$Batch;)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
