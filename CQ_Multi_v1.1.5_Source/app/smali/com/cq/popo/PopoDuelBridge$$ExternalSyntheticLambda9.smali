.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:Lcom/cq/popo/PopoDuelBridge$StartAttempt;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/popo/PopoDuelBridge$StartAttempt;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput-object p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;->f$1:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-object v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda9;->f$1:Lcom/cq/popo/PopoDuelBridge$StartAttempt;

    invoke-virtual {v0, v1}, Lcom/cq/popo/PopoDuelBridge;->lambda$onFrame$7$com-cq-popo-PopoDuelBridge(Lcom/cq/popo/PopoDuelBridge$StartAttempt;)Z

    move-result v0

    return v0
.end method
