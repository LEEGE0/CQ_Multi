.class Lcom/cq/popo/PopoDuelBridge$1;
.super Ljava/lang/Object;
.source "PopoDuelBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoDuelBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/PopoDuelBridge;


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoDuelBridge;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 533
    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 534
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoDuelBridge;->access$000(Lcom/cq/popo/PopoDuelBridge;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoDuelBridge;->access$100(Lcom/cq/popo/PopoDuelBridge;)Lcom/cq/popo/DuelWaitPolicy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/popo/DuelWaitPolicy;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoDuelBridge;->access$200(Lcom/cq/popo/PopoDuelBridge;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 535
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoDuelBridge;->access$300(Lcom/cq/popo/PopoDuelBridge;)V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoDuelBridge;->access$400(Lcom/cq/popo/PopoDuelBridge;)Lcom/cq/duel/TouchController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cq/duel/TouchController;->refreshCombat()V

    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$1;->this$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-static {v0}, Lcom/cq/popo/PopoDuelBridge;->access$500(Lcom/cq/popo/PopoDuelBridge;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 536
    return-void

    .line 534
    :cond_1
    :goto_0
    return-void
.end method
