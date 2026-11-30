.class Lcom/cq/popo/PopoTownGesture$Pending$1;
.super Ljava/lang/Object;
.source "PopoTownGesture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoTownGesture$Pending;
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

    .line 57
    iput-object p1, p0, Lcom/cq/popo/PopoTownGesture$Pending$1;->this$1:Lcom/cq/popo/PopoTownGesture$Pending;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 57
    iget-object v0, p0, Lcom/cq/popo/PopoTownGesture$Pending$1;->this$1:Lcom/cq/popo/PopoTownGesture$Pending;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/PopoTownGesture$Pending;->finish(ZZ)V

    return-void
.end method
