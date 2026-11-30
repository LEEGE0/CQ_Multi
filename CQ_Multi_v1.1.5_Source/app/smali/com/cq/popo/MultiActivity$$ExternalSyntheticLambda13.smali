.class public final synthetic Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiService;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiService;ILjava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;->f$0:Lcom/cq/popo/MultiService;

    iput p2, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;->f$1:I

    iput-object p3, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;->f$0:Lcom/cq/popo/MultiService;

    iget v1, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;->f$1:I

    iget-object v2, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/cq/popo/MultiActivity;->lambda$chooseWindow$13(Lcom/cq/popo/MultiService;ILjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
