.class Lcom/cq/popo/DuelControlBindings$1;
.super Ljava/lang/Object;
.source "DuelControlBindings.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/DuelControlBindings;->bind(Landroid/widget/Button;Lcom/cq/popo/PopoService;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private consumed:Z

.field final synthetic val$hide:Z

.field final synthetic val$service:Lcom/cq/popo/PopoService;


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoService;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    iput-object p1, p0, Lcom/cq/popo/DuelControlBindings$1;->val$service:Lcom/cq/popo/PopoService;

    iput-boolean p2, p0, Lcom/cq/popo/DuelControlBindings$1;->val$hide:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 14
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 15
    if-nez p1, :cond_1

    .line 16
    iget-object p2, p0, Lcom/cq/popo/DuelControlBindings$1;->val$service:Lcom/cq/popo/PopoService;

    invoke-virtual {p2}, Lcom/cq/popo/PopoService;->duelIsActive()Z

    move-result p2

    iput-boolean p2, p0, Lcom/cq/popo/DuelControlBindings$1;->consumed:Z

    .line 17
    iget-boolean p2, p0, Lcom/cq/popo/DuelControlBindings$1;->consumed:Z

    if-eqz p2, :cond_1

    iget-boolean p2, p0, Lcom/cq/popo/DuelControlBindings$1;->val$hide:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/cq/popo/DuelControlBindings$1;->val$service:Lcom/cq/popo/PopoService;

    invoke-virtual {p2}, Lcom/cq/popo/PopoService;->stopAndHidePanel()V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/cq/popo/DuelControlBindings$1;->val$service:Lcom/cq/popo/PopoService;

    invoke-virtual {p2}, Lcom/cq/popo/PopoService;->stopRun()V

    .line 19
    :cond_1
    :goto_0
    iget-boolean p2, p0, Lcom/cq/popo/DuelControlBindings$1;->consumed:Z

    .line 20
    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    :cond_2
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/DuelControlBindings$1;->consumed:Z

    .line 21
    :cond_3
    return p2
.end method
