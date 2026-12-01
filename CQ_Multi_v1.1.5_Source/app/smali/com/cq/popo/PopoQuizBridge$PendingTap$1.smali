.class Lcom/cq/popo/PopoQuizBridge$PendingTap$1;
.super Ljava/lang/Object;
.source "PopoQuizBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoQuizBridge$PendingTap;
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

    .line 170
    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$1;->this$1:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 170
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$1;->this$1:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->finish(Z)V

    return-void
.end method
