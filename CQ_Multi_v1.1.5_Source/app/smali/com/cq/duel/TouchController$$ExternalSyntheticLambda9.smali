.class public final synthetic Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/duel/TouchController;

.field public final synthetic f$1:J

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/cq/duel/TouchController$Guard;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Lcom/cq/duel/core/Coordinates$Point;

.field public final synthetic f$6:Ljava/lang/Runnable;

.field public final synthetic f$7:Ljava/lang/Runnable;

.field public final synthetic f$8:Lcom/cq/duel/TouchController$Guard;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/duel/TouchController;JILcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/Coordinates$Point;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$0:Lcom/cq/duel/TouchController;

    iput-wide p2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$1:J

    iput p4, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$2:I

    iput-object p5, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$3:Lcom/cq/duel/TouchController$Guard;

    iput-boolean p6, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$4:Z

    iput-object p7, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$5:Lcom/cq/duel/core/Coordinates$Point;

    iput-object p8, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$6:Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$7:Ljava/lang/Runnable;

    iput-object p10, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$8:Lcom/cq/duel/TouchController$Guard;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$0:Lcom/cq/duel/TouchController;

    iget-wide v1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$1:J

    iget v3, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$2:I

    iget-object v4, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$3:Lcom/cq/duel/TouchController$Guard;

    iget-boolean v5, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$4:Z

    iget-object v6, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$5:Lcom/cq/duel/core/Coordinates$Point;

    iget-object v7, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$6:Ljava/lang/Runnable;

    iget-object v8, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$7:Ljava/lang/Runnable;

    iget-object v9, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda9;->f$8:Lcom/cq/duel/TouchController$Guard;

    invoke-virtual/range {v0 .. v9}, Lcom/cq/duel/TouchController;->lambda$queueAction$5$com-cq-duel-TouchController(JILcom/cq/duel/TouchController$Guard;ZLcom/cq/duel/core/Coordinates$Point;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V

    return-void
.end method
