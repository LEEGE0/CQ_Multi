.class final Lcom/cq/popo/TownMerchantAdapter$Pill;
.super Ljava/lang/Object;
.source "TownMerchantAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/TownMerchantAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pill"
.end annotation


# instance fields
.field changed:Z

.field final h:I

.field final ink:[Z

.field final left:I

.field final top:I

.field unchanged:I

.field final w:I


# direct methods
.method constructor <init>(IIII[Z)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->left:I

    iput p2, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->top:I

    iput p3, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->w:I

    iput p4, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->h:I

    iput-object p5, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->ink:[Z

    return-void
.end method


# virtual methods
.method center()Lcom/cq/popo/core/Observation$Point;
    .locals 5

    .line 28
    new-instance v0, Lcom/cq/popo/core/Observation$Point;

    iget v1, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->left:I

    int-to-float v1, v1

    iget v2, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->w:I

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->top:I

    int-to-float v2, v2

    iget v4, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->h:I

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    return-object v0
.end method

.method same(Lcom/cq/popo/TownMerchantAdapter$Pill;)Z
    .locals 3

    .line 27
    iget v0, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->left:I

    iget v1, p1, Lcom/cq/popo/TownMerchantAdapter$Pill;->left:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->top:I

    iget v2, p1, Lcom/cq/popo/TownMerchantAdapter$Pill;->top:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->w:I

    iget v2, p1, Lcom/cq/popo/TownMerchantAdapter$Pill;->w:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_0

    iget v0, p0, Lcom/cq/popo/TownMerchantAdapter$Pill;->h:I

    iget p1, p1, Lcom/cq/popo/TownMerchantAdapter$Pill;->h:I

    sub-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
