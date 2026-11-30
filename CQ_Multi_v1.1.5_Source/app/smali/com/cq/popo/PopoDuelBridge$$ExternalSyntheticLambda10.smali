.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:Ljava/lang/Integer;

.field public final synthetic f$2:I

.field public final synthetic f$3:J

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;Ljava/lang/Integer;IJJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$1:Ljava/lang/Integer;

    iput p3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$2:I

    iput-wide p4, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$3:J

    iput-wide p6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$4:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$1:Ljava/lang/Integer;

    iget v2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$2:I

    iget-wide v3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$3:J

    iget-wide v5, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda10;->f$4:J

    invoke-virtual/range {v0 .. v6}, Lcom/cq/popo/PopoDuelBridge;->lambda$onFrame$8$com-cq-popo-PopoDuelBridge(Ljava/lang/Integer;IJJ)V

    return-void
.end method
