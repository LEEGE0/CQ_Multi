.class final Lcom/cq/popo/PopoQuizBridge$PendingTap;
.super Ljava/lang/Object;
.source "PopoQuizBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoQuizBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PendingTap"
.end annotation


# instance fields
.field final completion:Lexample/quiz/QuizIntegration$Completion;

.field dispatched:Z

.field final duration:J

.field finished:Z

.field final guard:Lexample/quiz/QuizIntegration$Guard;

.field final requestEpoch:J

.field final synthetic this$0:Lcom/cq/popo/PopoQuizBridge;

.field final waitUntil:J

.field final watchdog:Ljava/lang/Runnable;

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoQuizBridge;FFJLexample/quiz/QuizIntegration$Guard;Lexample/quiz/QuizIntegration$Completion;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {p1}, Lcom/cq/popo/PopoQuizBridge;->access$000(Lcom/cq/popo/PopoQuizBridge;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->requestEpoch:J

    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {p1}, Lcom/cq/popo/PopoQuizBridge;->nowMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3c

    add-long/2addr v0, v2

    const-wide/16 v2, 0x79

    add-long/2addr v0, v2

    const-wide/16 v2, 0x384

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->waitUntil:J

    .line 170
    new-instance p1, Lcom/cq/popo/PopoQuizBridge$PendingTap$1;

    invoke-direct {p1, p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap$1;-><init>(Lcom/cq/popo/PopoQuizBridge$PendingTap;)V

    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->watchdog:Ljava/lang/Runnable;

    .line 173
    iput p2, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->x:F

    iput p3, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->y:F

    iput-wide p4, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->duration:J

    iput-object p6, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->guard:Lexample/quiz/QuizIntegration$Guard;

    iput-object p7, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->completion:Lexample/quiz/QuizIntegration$Completion;

    .line 174
    return-void
.end method


# virtual methods
.method eligible()Z
    .locals 4

    .line 175
    iget-wide v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->requestEpoch:J

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v2}, Lcom/cq/popo/PopoQuizBridge;->access$000(Lcom/cq/popo/PopoQuizBridge;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$100(Lcom/cq/popo/PopoQuizBridge;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->guard:Lexample/quiz/QuizIntegration$Guard;

    invoke-interface {v0}, Lexample/quiz/QuizIntegration$Guard;->allowed()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->gameActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$200(Lcom/cq/popo/PopoQuizBridge;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    iget v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->x:F

    iget v2, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->y:F

    invoke-static {v0, v1, v2}, Lcom/cq/popo/PopoQuizBridge;->access$300(Lcom/cq/popo/PopoQuizBridge;FF)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method finish(Z)V
    .locals 7

    .line 203
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 204
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finished:Z

    .line 205
    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v1}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v1

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 206
    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v1}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v1

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 207
    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v1}, Lcom/cq/popo/PopoQuizBridge;->access$400(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoQuizBridge$PendingTap;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v1, p0, :cond_1

    .line 208
    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/cq/popo/PopoQuizBridge;->access$402(Lcom/cq/popo/PopoQuizBridge;Lcom/cq/popo/PopoQuizBridge$PendingTap;)Lcom/cq/popo/PopoQuizBridge$PendingTap;

    .line 209
    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v1, v2}, Lcom/cq/popo/PopoQuizBridge;->access$602(Lcom/cq/popo/PopoQuizBridge;Z)Z

    .line 211
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->completion:Lexample/quiz/QuizIntegration$Completion;

    if-eqz p1, :cond_2

    iget-wide v3, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->requestEpoch:J

    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {p1}, Lcom/cq/popo/PopoQuizBridge;->access$000(Lcom/cq/popo/PopoQuizBridge;)J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    invoke-interface {v1, v0}, Lexample/quiz/QuizIntegration$Completion;->completed(Z)V

    .line 212
    iget-wide v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->requestEpoch:J

    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {p1}, Lcom/cq/popo/PopoQuizBridge;->access$000(Lcom/cq/popo/PopoQuizBridge;)J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {p1}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object p1

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$700(Lcom/cq/popo/PopoQuizBridge;)I

    move-result v0

    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v1}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v1

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 213
    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {p1}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object p1

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/cq/popo/PopoService;->scheduleQuizCapture(I)V

    .line 214
    :cond_3
    return-void
.end method

.method synthetic lambda$run$0$com-cq-popo-PopoQuizBridge$PendingTap()V
    .locals 4

    .line 195
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 196
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->dispatched:Z

    .line 197
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v0

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 198
    return-void
.end method

.method synthetic lambda$run$1$com-cq-popo-PopoQuizBridge$PendingTap()Z
    .locals 1

    .line 198
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$400(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoQuizBridge$PendingTap;

    move-result-object v0

    if-ne v0, p0, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->eligible()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public run()V
    .locals 9

    .line 177
    iget-boolean v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$400(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoQuizBridge$PendingTap;

    move-result-object v0

    const/4 v1, 0x0

    if-eq v0, p0, :cond_1

    invoke-virtual {p0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    return-void

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$200(Lcom/cq/popo/PopoQuizBridge;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-wide v2, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->requestEpoch:J

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$000(Lcom/cq/popo/PopoQuizBridge;)J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$100(Lcom/cq/popo/PopoQuizBridge;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->nowMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->waitUntil:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    .line 181
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v0

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x28

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 183
    :cond_2
    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->eligible()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    return-void

    .line 184
    :cond_3
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->releaseNormalGesture()V

    .line 185
    invoke-virtual {p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->eligible()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    return-void

    .line 186
    :cond_4
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iget v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->x:F

    iget v2, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->y:F

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 187
    new-instance v0, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v0}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v8, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    iget-wide v6, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->duration:J

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v0, v8}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v0

    .line 188
    invoke-virtual {v0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v3

    .line 189
    new-instance v4, Lcom/cq/popo/PopoQuizBridge$PendingTap$2;

    invoke-direct {v4, p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap$2;-><init>(Lcom/cq/popo/PopoQuizBridge$PendingTap;)V

    .line 194
    :try_start_0
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v2

    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap;->this$0:Lcom/cq/popo/PopoQuizBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoQuizBridge;->access$500(Lcom/cq/popo/PopoQuizBridge;)Lcom/cq/popo/PopoService;

    move-result-object v0

    invoke-static {v0}, Lcom/cq/popo/PopoService;->access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/PopoQuizBridge$PendingTap;)V

    new-instance v7, Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0}, Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/PopoQuizBridge$PendingTap;)V

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/cq/popo/PopoService;->submitGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)Z

    move-result v0

    .line 199
    if-nez v0, :cond_5

    invoke-virtual {p0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 200
    :cond_5
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    .line 201
    :goto_0
    return-void
.end method
