.class public final synthetic Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/duel/TouchController;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/duel/TouchController;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;->f$0:Lcom/cq/duel/TouchController;

    iput-object p2, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;->f$0:Lcom/cq/duel/TouchController;

    iget-object v1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/cq/duel/TouchController;->lambda$refreshCombat$0$com-cq-duel-TouchController(Ljava/lang/Runnable;)V

    return-void
.end method
