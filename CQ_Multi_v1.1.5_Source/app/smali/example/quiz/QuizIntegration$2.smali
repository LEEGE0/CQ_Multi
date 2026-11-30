.class Lexample/quiz/QuizIntegration$2;
.super Ljava/lang/Object;
.source "QuizIntegration.java"

# interfaces
.implements Lexample/quiz/QuizIntegration$Completion;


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

    .line 132
    iput-object p1, p0, Lexample/quiz/QuizIntegration$2;->this$0:Lexample/quiz/QuizIntegration;

    iput-wide p2, p0, Lexample/quiz/QuizIntegration$2;->val$requestGeneration:J

    iput-wide p4, p0, Lexample/quiz/QuizIntegration$2;->val$requestId:J

    iput-object p6, p0, Lexample/quiz/QuizIntegration$2;->val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

    iput-object p7, p0, Lexample/quiz/QuizIntegration$2;->val$source:Lkr/cq/common/quiz/QuizVision$Observation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public completed(Z)V
    .locals 8

    .line 134
    iget-object v0, p0, Lexample/quiz/QuizIntegration$2;->this$0:Lexample/quiz/QuizIntegration;

    iget-wide v1, p0, Lexample/quiz/QuizIntegration$2;->val$requestGeneration:J

    iget-wide v3, p0, Lexample/quiz/QuizIntegration$2;->val$requestId:J

    iget-object v5, p0, Lexample/quiz/QuizIntegration$2;->val$decision:Lkr/cq/common/quiz/QuizGate$Decision;

    iget-object v6, p0, Lexample/quiz/QuizIntegration$2;->val$source:Lkr/cq/common/quiz/QuizVision$Observation;

    move v7, p1

    invoke-static/range {v0 .. v7}, Lexample/quiz/QuizIntegration;->access$800(Lexample/quiz/QuizIntegration;JJLkr/cq/common/quiz/QuizGate$Decision;Lkr/cq/common/quiz/QuizVision$Observation;Z)V

    .line 135
    return-void
.end method
