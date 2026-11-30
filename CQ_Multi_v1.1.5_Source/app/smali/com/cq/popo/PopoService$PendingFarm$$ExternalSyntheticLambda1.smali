.class public final synthetic Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoService$PendingFarm;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoService$PendingFarm;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda1;->f$0:Lcom/cq/popo/PopoService$PendingFarm;

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoService$PendingFarm$$ExternalSyntheticLambda1;->f$0:Lcom/cq/popo/PopoService$PendingFarm;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService$PendingFarm;->lambda$run$2$com-cq-popo-PopoService$PendingFarm()Z

    move-result v0

    return v0
.end method
