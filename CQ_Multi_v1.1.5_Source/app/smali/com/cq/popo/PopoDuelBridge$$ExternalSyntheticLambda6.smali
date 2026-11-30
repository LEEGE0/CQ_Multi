.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/core/Vision$AssetSource;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda6;->f$0:Lcom/cq/popo/PopoDuelBridge;

    return-void
.end method


# virtual methods
.method public final open(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda6;->f$0:Lcom/cq/popo/PopoDuelBridge;

    invoke-virtual {v0, p1}, Lcom/cq/popo/PopoDuelBridge;->lambda$capture$3$com-cq-popo-PopoDuelBridge(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method
