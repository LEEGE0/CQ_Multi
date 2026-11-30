.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/cq/popo/MultiService$WindowScan;

.field public final synthetic f$3:J

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;JLcom/cq/popo/MultiService$WindowScan;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/MultiService;

    iput-wide p2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$2:Lcom/cq/popo/MultiService$WindowScan;

    iput-wide p5, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$3:J

    iput-wide p7, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$4:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/MultiService;

    iget-wide v1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$2:Lcom/cq/popo/MultiService$WindowScan;

    iget-wide v4, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$3:J

    iget-wide v6, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda0;->f$4:J

    invoke-virtual/range {v0 .. v7}, Lcom/cq/popo/MultiService;->lambda$requestMetadataRefresh$7$com-cq-popo-MultiService(JLcom/cq/popo/MultiService$WindowScan;JJ)V

    return-void
.end method
