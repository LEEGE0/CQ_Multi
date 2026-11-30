.class public final synthetic Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoQuizBridge$PendingTap;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoQuizBridge$PendingTap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda1;->f$0:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$PendingTap$$ExternalSyntheticLambda1;->f$0:Lcom/cq/popo/PopoQuizBridge$PendingTap;

    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge$PendingTap;->lambda$run$1$com-cq-popo-PopoQuizBridge$PendingTap()Z

    move-result v0

    return v0
.end method
