.class Lcom/cq/popo/PopoTownGesture$Pending$2;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "PopoTownGesture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/PopoTownGesture$Pending;->dispatch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cq/popo/PopoTownGesture$Pending;


# direct methods
.method constructor <init>(Lcom/cq/popo/PopoTownGesture$Pending;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending$2;->this$1:Lcom/cq/popo/PopoTownGesture$Pending;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 2

    .line 84
    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending$2;->this$1:Lcom/cq/popo/PopoTownGesture$Pending;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 83
    iget-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending$2;->this$1:Lcom/cq/popo/PopoTownGesture$Pending;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    return-void
.end method
