.class public final synthetic Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/MultiActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/MultiActivity;ILandroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;->f$0:Lcom/cq/popo/MultiActivity;

    iput p2, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;->f$1:I

    iput-object p3, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;->f$2:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;->f$0:Lcom/cq/popo/MultiActivity;

    iget v1, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;->f$1:I

    iget-object v2, p0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;->f$2:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1, v2, p1}, Lcom/cq/popo/MultiActivity;->lambda$render$7$com-cq-popo-MultiActivity(ILandroid/content/SharedPreferences;Landroid/view/View;)V

    return-void
.end method
