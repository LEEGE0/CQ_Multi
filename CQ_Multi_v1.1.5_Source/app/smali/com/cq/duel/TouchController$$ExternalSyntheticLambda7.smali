.class public final synthetic Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/duel/TouchController;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/duel/TouchController;IJZLjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$0:Lcom/cq/duel/TouchController;

    iput p2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$1:I

    iput-wide p3, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$2:J

    iput-boolean p5, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$3:Z

    iput-object p6, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$0:Lcom/cq/duel/TouchController;

    iget v1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$1:I

    iget-wide v2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$2:J

    iget-boolean v4, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$3:Z

    iget-object v5, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda7;->f$4:Ljava/lang/Runnable;

    invoke-virtual/range {v0 .. v5}, Lcom/cq/duel/TouchController;->lambda$send$8$com-cq-duel-TouchController(IJZLjava/lang/Runnable;)V

    return-void
.end method
