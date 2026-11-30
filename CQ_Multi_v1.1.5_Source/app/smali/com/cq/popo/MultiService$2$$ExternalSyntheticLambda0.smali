.class public final synthetic Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService$2;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService$2;JLjava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/MultiService$2;

    iput-wide p2, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iput p5, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/MultiService$2;

    iget-wide v1, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iget v4, p0, Lcom/cq/popo/MultiService$2$$ExternalSyntheticLambda0;->f$3:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cq/popo/MultiService$2;->lambda$onFailure$0$com-cq-popo-MultiService$2(JLjava/util/List;I)V

    return-void
.end method
