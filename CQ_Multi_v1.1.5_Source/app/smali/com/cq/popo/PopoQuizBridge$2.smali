.class Lcom/cq/popo/PopoQuizBridge$2;
.super Ljava/lang/Object;
.source "PopoQuizBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/PopoQuizBridge;-><init>(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoQuizBridge$Entropy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/PopoQuizBridge;

.field final synthetic val$service:Lcom/cq/popo/PopoService;


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoQuizBridge;Lcom/cq/popo/PopoService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge$2;->this$0:Lcom/cq/popo/PopoQuizBridge;

    iput-object p2, p0, Lcom/cq/popo/PopoQuizBridge$2;->val$service:Lcom/cq/popo/PopoService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$2;->val$service:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->quizRecognition()Lcom/cq/popo/QuizSnapshot$Recognition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/QuizSnapshot$Recognition;->resetRecognition()V

    return-void
.end method
