.class Lcom/cq/popo/MultiActivity$1;
.super Ljava/lang/Object;
.source "MultiActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/MultiActivity;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/MultiActivity;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;

.field final synthetic val$selectedSlot:I


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiActivity;Landroid/content/SharedPreferences;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/cq/popo/MultiActivity$1;->this$0:Lcom/cq/popo/MultiActivity;

    iput-object p2, p0, Lcom/cq/popo/MultiActivity$1;->val$prefs:Landroid/content/SharedPreferences;

    iput p3, p0, Lcom/cq/popo/MultiActivity$1;->val$selectedSlot:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 96
    iget-object p1, p0, Lcom/cq/popo/MultiActivity$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    add-int/lit8 p3, p3, 0x1

    const-string p2, "target_stage"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object p1, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p1, :cond_0

    iget p2, p0, Lcom/cq/popo/MultiActivity$1;->val$selectedSlot:I

    invoke-virtual {p1, p2}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/cq/popo/PopoService;->setTargetStage(I)V

    :cond_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 97
    return-void
.end method
