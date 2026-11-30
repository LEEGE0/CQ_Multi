.class public final synthetic Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/duel/TouchController;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/cq/duel/TouchController;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;->f$0:Lcom/cq/duel/TouchController;

    iput-wide p2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;->f$0:Lcom/cq/duel/TouchController;

    iget-wide v1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda3;->f$1:J

    invoke-virtual {v0, v1, v2}, Lcom/cq/duel/TouchController;->lambda$send$7$com-cq-duel-TouchController(J)V

    return-void
.end method
