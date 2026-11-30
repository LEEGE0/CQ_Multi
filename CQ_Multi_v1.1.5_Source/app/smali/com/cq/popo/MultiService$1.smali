.class Lcom/cq/popo/MultiService$1;
.super Ljava/lang/Object;
.source "MultiService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/MultiService;


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcom/cq/popo/MultiService$1;->this$0:Lcom/cq/popo/MultiService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/cq/popo/MultiService$1;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$000(Lcom/cq/popo/MultiService;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiService$1;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$100(Lcom/cq/popo/MultiService;)V

    iget-object v0, p0, Lcom/cq/popo/MultiService$1;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$200(Lcom/cq/popo/MultiService;)V

    iget-object v0, p0, Lcom/cq/popo/MultiService$1;->this$0:Lcom/cq/popo/MultiService;

    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    iget-object v0, p0, Lcom/cq/popo/MultiService$1;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$300(Lcom/cq/popo/MultiService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    return-void
.end method
