.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;->f$0:Lcom/cq/popo/MultiService;

    iput-wide p2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;->f$0:Lcom/cq/popo/MultiService;

    iget-wide v1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda12;->f$1:J

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/MultiService;->lambda$processScreenshot$11$com-cq-popo-MultiService(J)V

    return-void
.end method
