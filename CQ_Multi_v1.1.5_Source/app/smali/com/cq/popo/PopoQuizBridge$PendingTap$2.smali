.class Lcom/cq/popo/PopoQuizBridge$PendingTap$2;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "PopoQuizBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/PopoQuizBridge$PendingTap;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cq/popo/PopoQuizBridge$PendingTap;


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoQuizBridge$PendingTap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$2;->this$1:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 180
    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$2;->this$1:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 179
    iget-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$2;->this$1:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    return-void
.end method
