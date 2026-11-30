.class final Lcom/cq/popo/PopoService$FrameRequest;
.super Ljava/lang/Object;
.source "PopoService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FrameRequest"
.end annotation


# instance fields
.field volatile analysisQueued:Z

.field volatile capturedAt:J

.field final controls:Landroid/graphics/Rect;

.field final coverage:Lcom/cq/popo/PaneOcclusion;

.field volatile farmOffsetX:F

.field final generation:J

.field final geometry:Lcom/cq/popo/PaneGeometry;

.field final pane:Lcom/cq/popo/PopoService;

.field final quizToken:Lcom/cq/popo/QuizCaptureSession$Token;

.field volatile rawFarmScreen:Ljava/lang/String;

.field volatile shopSample:Ljava/lang/Object;

.field final stageChoice:I

.field final token:I


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoService;IJLcom/cq/popo/PaneGeometry;Landroid/graphics/Rect;)V
    .locals 1

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    const-string v0, "not-inspected"

    iput-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->rawFarmScreen:Ljava/lang/String;

    .line 161
    iput-object p1, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iput p2, p0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$000(Lcom/cq/popo/PopoService;)I

    move-result v0

    iput v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->stageChoice:I

    iput-wide p3, p0, Lcom/cq/popo/PopoService$FrameRequest;->generation:J

    iput-object p5, p0, Lcom/cq/popo/PopoService$FrameRequest;->geometry:Lcom/cq/popo/PaneGeometry;

    iput-object p6, p0, Lcom/cq/popo/PopoService$FrameRequest;->controls:Landroid/graphics/Rect;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$100(Lcom/cq/popo/PopoService;)Lcom/cq/popo/PaneOcclusion;

    move-result-object p3

    iput-object p3, p0, Lcom/cq/popo/PopoService$FrameRequest;->coverage:Lcom/cq/popo/PaneOcclusion;

    .line 162
    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$200(Lcom/cq/popo/PopoService;)Lcom/cq/popo/QuizSnapshot$Recognition;

    move-result-object p1

    new-instance p3, Landroid/graphics/Rect;

    const/16 p4, 0x492

    const/16 p5, 0x21c

    const/4 v0, 0x0

    invoke-direct {p3, v0, v0, p4, p5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, p2, p3, p6}, Lcom/cq/popo/QuizSnapshot$Recognition;->captureToken(ILandroid/graphics/Rect;Landroid/graphics/Rect;)Lcom/cq/popo/QuizCaptureSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/PopoService$FrameRequest;->quizToken:Lcom/cq/popo/QuizCaptureSession$Token;

    .line 163
    return-void
.end method


# virtual methods
.method current()Z
    .locals 4

    .line 164
    iget-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$300(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v0

    iget v1, p0, Lcom/cq/popo/PopoService$FrameRequest;->token:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$400(Lcom/cq/popo/PopoService;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/cq/popo/PopoService$FrameRequest;->generation:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->windowVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->coverage:Lcom/cq/popo/PaneOcclusion;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget-object v0, v0, Lcom/cq/popo/PopoService;->host:Lcom/cq/popo/MultiService;

    iget-object v1, p0, Lcom/cq/popo/PopoService$FrameRequest;->pane:Lcom/cq/popo/PopoService;

    iget-object v2, p0, Lcom/cq/popo/PopoService$FrameRequest;->coverage:Lcom/cq/popo/PaneOcclusion;

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/MultiService;->frameMaskCurrent(Lcom/cq/popo/PopoService;Lcom/cq/popo/PaneOcclusion;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
