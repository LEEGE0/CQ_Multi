.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/cq/duel/core/DuelEngine$Screen;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Lcom/cq/duel/core/DuelEngine$Decision;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;JJLcom/cq/duel/core/DuelEngine$Screen;ZLcom/cq/duel/core/DuelEngine$Decision;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput-wide p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$1:J

    iput-wide p4, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$2:J

    iput-object p6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$3:Lcom/cq/duel/core/DuelEngine$Screen;

    iput-boolean p7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$4:Z

    iput-object p8, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$5:Lcom/cq/duel/core/DuelEngine$Decision;

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$1:J

    iget-wide v3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$2:J

    iget-object v5, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$3:Lcom/cq/duel/core/DuelEngine$Screen;

    iget-boolean v6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$4:Z

    iget-object v7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda1;->f$5:Lcom/cq/duel/core/DuelEngine$Decision;

    invoke-virtual/range {v0 .. v7}, Lcom/cq/popo/PopoDuelBridge;->lambda$onFrame$4$com-cq-popo-PopoDuelBridge(JJLcom/cq/duel/core/DuelEngine$Screen;ZLcom/cq/duel/core/DuelEngine$Decision;)Z

    move-result v0

    return v0
.end method
