.class Lcom/cq/popo/MultiService$2;
.super Ljava/lang/Object;
.source "MultiService.java"

# interfaces
.implements Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/MultiService;->captureIfDue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/MultiService;

.field final synthetic val$requests:Ljava/util/List;

.field final synthetic val$sequence:J


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiService;JLjava/util/List;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 507
    iput-object p1, p0, Lcom/cq/popo/MultiService$2;->this$0:Lcom/cq/popo/MultiService;

    iput-wide p2, p0, Lcom/cq/popo/MultiService$2;->val$sequence:J

    iput-object p4, p0, Lcom/cq/popo/MultiService$2;->val$requests:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onFailure$0$com-cq-popo-MultiService$2(JLjava/util/List;I)V
    .locals 3

    .line 509
    iget-object v0, p0, Lcom/cq/popo/MultiService$2;->this$0:Lcom/cq/popo/MultiService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud654\uba74 \ucea1\ucc98 \ub300\uae30 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, ")"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v0, p1, p2, p3, p4}, Lcom/cq/popo/MultiService;->access$500(Lcom/cq/popo/MultiService;JLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public onFailure(I)V
    .locals 8

    .line 509
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failure code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "capture"

    invoke-static {v1, v0}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cq/popo/MultiService$2;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$300(Lcom/cq/popo/MultiService;)Landroid/os/Handler;

    move-result-object v0

    iget-wide v3, p0, Lcom/cq/popo/MultiService$2;->val$sequence:J

    iget-object v5, p0, Lcom/cq/popo/MultiService$2;->val$requests:Ljava/util/List;

    new-instance v7, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/MultiService$2;JLjava/util/List;I)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSuccess(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
    .locals 4

    .line 508
    iget-object v0, p0, Lcom/cq/popo/MultiService$2;->this$0:Lcom/cq/popo/MultiService;

    iget-wide v1, p0, Lcom/cq/popo/MultiService$2;->val$sequence:J

    iget-object v3, p0, Lcom/cq/popo/MultiService$2;->val$requests:Ljava/util/List;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/cq/popo/MultiService;->access$400(Lcom/cq/popo/MultiService;JLjava/util/List;Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V

    return-void
.end method
