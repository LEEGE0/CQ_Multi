.class public final Lcom/cq/popo/DuelControlBindings;
.super Ljava/lang/Object;
.source "DuelControlBindings.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bind(Landroid/widget/Button;Lcom/cq/popo/PopoService;Z)V
    .locals 1

    .line 11
    new-instance v0, Lcom/cq/popo/DuelControlBindings$1;

    invoke-direct {v0, p1, p2}, Lcom/cq/popo/DuelControlBindings$1;-><init>(Lcom/cq/popo/PopoService;Z)V

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 24
    return-void
.end method
