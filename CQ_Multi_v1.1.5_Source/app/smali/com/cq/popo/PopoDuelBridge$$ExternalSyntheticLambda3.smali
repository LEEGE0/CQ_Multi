.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/cq/duel/core/DuelEngine$Screen;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Lcom/cq/duel/core/TapTarget;

.field public final synthetic f$6:Z


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;JJLcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/String;Lcom/cq/duel/core/TapTarget;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput-wide p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$1:J

    iput-wide p4, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$2:J

    iput-object p6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$3:Lcom/cq/duel/core/DuelEngine$Screen;

    iput-object p7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iput-object p8, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$5:Lcom/cq/duel/core/TapTarget;

    iput-boolean p9, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$6:Z

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-wide v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$1:J

    iget-wide v3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$2:J

    iget-object v5, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$3:Lcom/cq/duel/core/DuelEngine$Screen;

    iget-object v6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iget-object v7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$5:Lcom/cq/duel/core/TapTarget;

    iget-boolean v8, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda3;->f$6:Z

    invoke-virtual/range {v0 .. v8}, Lcom/cq/popo/PopoDuelBridge;->lambda$queueAux$10$com-cq-popo-PopoDuelBridge(JJLcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/String;Lcom/cq/duel/core/TapTarget;Z)Z

    move-result v0

    return v0
.end method
