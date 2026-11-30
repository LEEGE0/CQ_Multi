.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:J


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;Ljava/lang/String;IJJJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$2:I

    iput-wide p4, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$3:J

    iput-wide p6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$4:J

    iput-wide p8, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$5:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$2:I

    iget-wide v3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$3:J

    iget-wide v5, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$4:J

    iget-wide v7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda11;->f$5:J

    invoke-virtual/range {v0 .. v8}, Lcom/cq/popo/PopoDuelBridge;->lambda$requestForeground$14$com-cq-popo-PopoDuelBridge(Ljava/lang/String;IJJJ)V

    return-void
.end method
