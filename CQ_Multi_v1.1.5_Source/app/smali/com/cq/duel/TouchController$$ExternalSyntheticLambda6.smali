.class public final synthetic Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/duel/TouchController;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/cq/duel/TouchController$Guard;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/cq/duel/TouchController;IJLcom/cq/duel/TouchController$Guard;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$0:Lcom/cq/duel/TouchController;

    iput p2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$1:I

    iput-wide p3, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$2:J

    iput-object p5, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$3:Lcom/cq/duel/TouchController$Guard;

    iput-boolean p6, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$4:Z

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$0:Lcom/cq/duel/TouchController;

    iget v1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$1:I

    iget-wide v2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$2:J

    iget-object v4, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$3:Lcom/cq/duel/TouchController$Guard;

    iget-boolean v5, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda6;->f$4:Z

    invoke-virtual/range {v0 .. v5}, Lcom/cq/duel/TouchController;->lambda$send$6$com-cq-duel-TouchController(IJLcom/cq/duel/TouchController$Guard;Z)Z

    move-result v0

    return v0
.end method
