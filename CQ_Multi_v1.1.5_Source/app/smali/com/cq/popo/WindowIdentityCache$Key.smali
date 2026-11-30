.class public final Lcom/cq/popo/WindowIdentityCache$Key;
.super Ljava/lang/Object;
.source "WindowIdentityCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/WindowIdentityCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Key"
.end annotation


# instance fields
.field public final bottom:I

.field public final id:I

.field public final left:I

.field public final right:I

.field public final top:I

.field public final type:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    iput p2, p0, Lcom/cq/popo/WindowIdentityCache$Key;->type:I

    iput p3, p0, Lcom/cq/popo/WindowIdentityCache$Key;->left:I

    iput p4, p0, Lcom/cq/popo/WindowIdentityCache$Key;->top:I

    iput p5, p0, Lcom/cq/popo/WindowIdentityCache$Key;->right:I

    iput p6, p0, Lcom/cq/popo/WindowIdentityCache$Key;->bottom:I

    .line 16
    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/WindowIdentityCache$Key;)Z
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lcom/cq/popo/WindowIdentityCache$Key;->same(Lcom/cq/popo/WindowIdentityCache$Key;)Z

    move-result p0

    return p0
.end method

.method private same(Lcom/cq/popo/WindowIdentityCache$Key;)Z
    .locals 2

    .line 18
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->id:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/WindowIdentityCache$Key;->type:I

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->type:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/WindowIdentityCache$Key;->left:I

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->left:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/WindowIdentityCache$Key;->top:I

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->top:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/WindowIdentityCache$Key;->right:I

    iget v1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->right:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/WindowIdentityCache$Key;->bottom:I

    iget p1, p1, Lcom/cq/popo/WindowIdentityCache$Key;->bottom:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
