.class Lcom/cq/popo/PopoService$3;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "PopoService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/PopoService;->gesture(ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/PopoService;

.field private final synthetic val$action:Lcom/cq/popo/core/Action;

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    iput p2, p0, Lcom/cq/popo/PopoService$3;->val$token:I

    iput-object p3, p0, Lcom/cq/popo/PopoService$3;->val$action:Lcom/cq/popo/core/Action;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 2

    .line 159
    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result p1

    iget v0, p0, Lcom/cq/popo/PopoService$3;->val$token:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;

    move-result-object p1

    iget-object v0, p0, Lcom/cq/popo/PopoService$3;->val$action:Lcom/cq/popo/core/Action;

    invoke-virtual {p1, v0}, Lcom/cq/popo/core/Controller;->onActionCancelled(Lcom/cq/popo/core/Action;)V

    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    const-string v0, "\ud130\uce58 \uc7ac\uc2dc\ub3c4"

    const/16 v1, 0x578

    invoke-static {p1, v0, v1}, Lcom/cq/popo/PopoService;->access$8(Lcom/cq/popo/PopoService;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 2

    .line 158
    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result p1

    iget v0, p0, Lcom/cq/popo/PopoService$3;->val$token:I

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/PopoService$3;->val$token:I

    iget-object v1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {v1}, Lcom/cq/popo/PopoService;->access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    iget-object v0, p0, Lcom/cq/popo/PopoService$3;->val$action:Lcom/cq/popo/core/Action;

    iget v0, v0, Lcom/cq/popo/core/Action;->delay:I

    invoke-static {p1, v0}, Lcom/cq/popo/PopoService;->access$11(Lcom/cq/popo/PopoService;I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    invoke-static {p1}, Lcom/cq/popo/PopoService;->access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/cq/popo/PopoService$3;->this$0:Lcom/cq/popo/PopoService;

    const-string v0, "\uac8c\uc784 \ud654\uba74 \ub300\uae30"

    const/16 v1, 0x578

    invoke-static {p1, v0, v1}, Lcom/cq/popo/PopoService;->access$8(Lcom/cq/popo/PopoService;Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method
