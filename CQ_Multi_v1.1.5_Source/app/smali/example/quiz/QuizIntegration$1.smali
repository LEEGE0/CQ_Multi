.class Lexample/quiz/QuizIntegration$1;
.super Ljava/lang/Object;
.source "QuizIntegration.java"

# interfaces
.implements Lexample/quiz/QuizIntegration$Guard;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexample/quiz/QuizIntegration;->onObservation(Lkr/cq/common/quiz/QuizVision$Observation;JLexample/quiz/QuizIntegration$Coordinates;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lexample/quiz/QuizIntegration;

.field final synthetic val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

.field final synthetic val$requestGeneration:J

.field final synthetic val$requestId:J

.field final synthetic val$source:Lkr/cq/common/quiz/QuizVision$Observation;


# direct methods
.method constructor <init>(Lexample/quiz/QuizIntegration;JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 124
    iput-object p1, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    iput-wide p2, p0, Lexample/quiz/QuizIntegration$1;->val$requestGeneration:J

    iput-wide p4, p0, Lexample/quiz/QuizIntegration$1;->val$requestId:J

    iput-object p6, p0, Lexample/quiz/QuizIntegration$1;->val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object p7, p0, Lexample/quiz/QuizIntegration$1;->val$source:Lkr/cq/common/quiz/QuizVision$Observation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allowed()Z
    .locals 6

    .line 126
    iget-object v0, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    invoke-static {v0}, Lexample/quiz/QuizIntegration;->access$000(Lexample/quiz/QuizIntegration;)Lexample/quiz/QuizIntegration$Host;

    move-result-object v0

    invoke-interface {v0}, Lexample/quiz/QuizIntegration$Host;->nowMillis()J

    move-result-wide v0

    .line 127
    iget-wide v2, p0, Lexample/quiz/QuizIntegration$1;->val$requestGeneration:J

    iget-object v4, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    invoke-static {v4}, Lexample/quiz/QuizIntegration;->access$100(Lexample/quiz/QuizIntegration;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    iget-wide v2, p0, Lexample/quiz/QuizIntegration$1;->val$requestId:J

    iget-object v4, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    invoke-static {v4}, Lexample/quiz/QuizIntegration;->access$200(Lexample/quiz/QuizIntegration;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    iget-object v2, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    invoke-static {v2}, Lexample/quiz/QuizIntegration;->access$300(Lexample/quiz/QuizIntegration;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    invoke-static {v2}, Lexample/quiz/QuizIntegration;->access$000(Lexample/quiz/QuizIntegration;)Lexample/quiz/QuizIntegration$Host;

    move-result-object v2

    invoke-interface {v2}, Lexample/quiz/QuizIntegration$Host;->gameActive()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    .line 128
    invoke-static {v2}, Lexample/quiz/QuizIntegration;->access$400(Lexample/quiz/QuizIntegration;)J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gtz v2, :cond_1

    iget-object v2, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    invoke-static {v2}, Lexample/quiz/QuizIntegration;->access$400(Lexample/quiz/QuizIntegration;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x258

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    iget-object v0, p0, Lexample/quiz/QuizIntegration$1;->val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

    iget v0, v0, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    .line 129
    invoke-static {v0}, Lexample/quiz/QuizIntegration;->access$500(Lexample/quiz/QuizIntegration;)Lkr/cq/common/quiz/QuizGate;

    move-result-object v0

    iget-object v1, p0, Lexample/quiz/QuizIntegration$1;->val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

    iget v1, v1, Lkr/cq/common/quiz/QuizGate$Decision;->answerRank:I

    invoke-virtual {v0, v1}, Lkr/cq/common/quiz/QuizGate;->answerPending(I)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lexample/quiz/QuizIntegration$1;->val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

    iget-object v1, p0, Lexample/quiz/QuizIntegration$1;->val$source:Lkr/cq/common/quiz/QuizVision$Observation;

    iget-object v2, p0, Lexample/quiz/QuizIntegration$1;->this$0:Lexample/quiz/QuizIntegration;

    .line 130
    invoke-static {v2}, Lexample/quiz/QuizIntegration;->access$600(Lexample/quiz/QuizIntegration;)Lkr/cq/common/quiz/QuizVision$Observation;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lexample/quiz/QuizIntegration;->access$700(Lkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Lkr/cq/common/quiz/QuizVision$Observation;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 127
    :goto_0
    return v0
.end method
