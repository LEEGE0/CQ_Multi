.class public final Lcom/cq/popo/GameWindowPolicy$Cover;
.super Ljava/lang/Object;
.source "GameWindowPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/GameWindowPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Cover"
.end annotation


# instance fields
.field public final bottom:I

.field public final id:I

.field public final layer:I

.field public final left:I

.field public final ownOverlay:Z

.field public final right:I

.field public final top:I


# direct methods
.method public constructor <init>(IIIIIIZ)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->id:I

    iput p2, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->layer:I

    iput p3, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->left:I

    iput p4, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->top:I

    iput p5, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->right:I

    iput p6, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->bottom:I

    iput-boolean p7, p0, Lcom/cq/popo/GameWindowPolicy$Cover;->ownOverlay:Z

    .line 36
    return-void
.end method
