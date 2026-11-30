.class Lcom/cq/popo/MultiService$3;
.super Ljava/lang/Object;
.source "MultiService.java"

# interfaces
.implements Lcom/cq/popo/PaneFrameWorkers$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/MultiService;->processScreenshot(JLjava/util/List;Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/MultiService;

.field final synthetic val$owned:Landroid/graphics/Bitmap;

.field final synthetic val$request:Lcom/cq/popo/PopoService$FrameRequest;

.field final synthetic val$timestamp:J


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 529
    iput-object p1, p0, Lcom/cq/popo/MultiService$3;->this$0:Lcom/cq/popo/MultiService;

    iput-object p2, p0, Lcom/cq/popo/MultiService$3;->val$request:Lcom/cq/popo/PopoService$FrameRequest;

    iput-object p3, p0, Lcom/cq/popo/MultiService$3;->val$owned:Landroid/graphics/Bitmap;

    iput-wide p4, p0, Lcom/cq/popo/MultiService$3;->val$timestamp:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public discard()V
    .locals 3

    .line 532
    iget-object v0, p0, Lcom/cq/popo/MultiService$3;->val$owned:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 533
    iget-object v0, p0, Lcom/cq/popo/MultiService$3;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$300(Lcom/cq/popo/MultiService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/MultiService$3;->val$request:Lcom/cq/popo/PopoService$FrameRequest;

    new-instance v2, Lcom/cq/popo/MultiService$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/cq/popo/MultiService$3$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/MultiService$3;Lcom/cq/popo/PopoService$FrameRequest;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 534
    return-void
.end method

.method synthetic lambda$discard$0$com-cq-popo-MultiService$3(Lcom/cq/popo/PopoService$FrameRequest;)V
    .locals 2

    .line 533
    iget-object v0, p0, Lcom/cq/popo/MultiService$3;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$000(Lcom/cq/popo/MultiService;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/cq/popo/PopoService$FrameRequest;->current()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    const-string v0, "\ud654\uba74 \ud310\ub3c5 \ub300\uae30 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    const/16 v1, 0x15e

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 5

    .line 530
    iget-object v0, p0, Lcom/cq/popo/MultiService$3;->this$0:Lcom/cq/popo/MultiService;

    iget-object v1, p0, Lcom/cq/popo/MultiService$3;->val$request:Lcom/cq/popo/PopoService$FrameRequest;

    iget-object v2, p0, Lcom/cq/popo/MultiService$3;->val$owned:Landroid/graphics/Bitmap;

    iget-wide v3, p0, Lcom/cq/popo/MultiService$3;->val$timestamp:J

    invoke-static {v0, v1, v2, v3, v4}, Lcom/cq/popo/MultiService;->access$600(Lcom/cq/popo/MultiService;Lcom/cq/popo/PopoService$FrameRequest;Landroid/graphics/Bitmap;J)V

    return-void
.end method
