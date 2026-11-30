.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:[Lcom/cq/popo/PopoService;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:[Lcom/cq/popo/ShopViewportAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;[Lcom/cq/popo/PopoService;Ljava/util/Map;[Lcom/cq/popo/ShopViewportAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$0:Lcom/cq/popo/MultiService;

    iput-object p2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$1:[Lcom/cq/popo/PopoService;

    iput-object p3, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$2:Ljava/util/Map;

    iput-object p4, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$3:[Lcom/cq/popo/ShopViewportAdapter;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$0:Lcom/cq/popo/MultiService;

    iget-object v1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$1:[Lcom/cq/popo/PopoService;

    iget-object v2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$2:Ljava/util/Map;

    iget-object v3, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda9;->f$3:[Lcom/cq/popo/ShopViewportAdapter;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cq/popo/MultiService;->lambda$onServiceConnected$1$com-cq-popo-MultiService([Lcom/cq/popo/PopoService;Ljava/util/Map;[Lcom/cq/popo/ShopViewportAdapter;)V

    return-void
.end method
