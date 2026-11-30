.class Lcom/cq/popo/PopoService$PendingFarm$1;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "PopoService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/PopoService$PendingFarm;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cq/popo/PopoService$PendingFarm;


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoService$PendingFarm;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 276
    iput-object p1, p0, Lcom/cq/popo/PopoService$PendingFarm$1;->this$1:Lcom/cq/popo/PopoService$PendingFarm;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 2

    .line 278
    iget-object p1, p0, Lcom/cq/popo/PopoService$PendingFarm$1;->this$1:Lcom/cq/popo/PopoService$PendingFarm;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 277
    iget-object p1, p0, Lcom/cq/popo/PopoService$PendingFarm$1;->this$1:Lcom/cq/popo/PopoService$PendingFarm;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Lcom/cq/popo/PopoService$PendingFarm;->finish(ZZ)V

    return-void
.end method
