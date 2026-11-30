.class public final synthetic Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Guard;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoService;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/PopoService;

    return-void
.end method


# virtual methods
.method public final allowed()Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;->f$0:Lcom/cq/popo/PopoService;

    invoke-virtual {v0}, Lcom/cq/popo/PopoService;->lambda$dispatchGesture$0$com-cq-popo-PopoService()Z

    move-result v0

    return v0
.end method
