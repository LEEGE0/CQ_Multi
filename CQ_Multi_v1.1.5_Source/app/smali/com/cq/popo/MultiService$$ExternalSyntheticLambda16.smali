.class public final synthetic Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:Landroid/view/accessibility/AccessibilityWindowInfo;

.field public final synthetic f$2:Lcom/cq/popo/WindowIdentityCache$Job;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Job;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;->f$0:Lcom/cq/popo/MultiService;

    iput-object p2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;->f$1:Landroid/view/accessibility/AccessibilityWindowInfo;

    iput-object p3, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;->f$2:Lcom/cq/popo/WindowIdentityCache$Job;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;->f$0:Lcom/cq/popo/MultiService;

    iget-object v1, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;->f$1:Landroid/view/accessibility/AccessibilityWindowInfo;

    iget-object v2, p0, Lcom/cq/popo/MultiService$$ExternalSyntheticLambda16;->f$2:Lcom/cq/popo/WindowIdentityCache$Job;

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/MultiService;->lambda$requestIdentityDiscovery$4$com-cq-popo-MultiService(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/cq/popo/WindowIdentityCache$Job;)V

    return-void
.end method
