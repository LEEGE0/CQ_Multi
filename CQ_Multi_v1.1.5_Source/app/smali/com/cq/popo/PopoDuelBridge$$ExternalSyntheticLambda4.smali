.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:Lcom/cq/duel/TouchController$Guard;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/cq/duel/core/TapTarget;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/TapTarget;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$1:Lcom/cq/duel/TouchController$Guard;

    iput-boolean p3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$2:Z

    iput-object p4, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$3:Lcom/cq/duel/core/TapTarget;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$1:Lcom/cq/duel/TouchController$Guard;

    iget-boolean v2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$2:Z

    iget-object v3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda4;->f$3:Lcom/cq/duel/core/TapTarget;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cq/popo/PopoDuelBridge;->lambda$queueAux$11$com-cq-popo-PopoDuelBridge(Lcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/TapTarget;)V

    return-void
.end method
