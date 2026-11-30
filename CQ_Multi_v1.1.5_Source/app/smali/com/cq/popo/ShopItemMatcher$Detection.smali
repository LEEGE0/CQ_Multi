.class public final Lcom/cq/popo/ShopItemMatcher$Detection;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopItemMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Detection"
.end annotation


# instance fields
.field public final colorError:F

.field public final correlation:F

.field public final height:I

.field public final score:F

.field public final template:Ljava/lang/String;

.field public final type:Ljava/lang/String;

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method private constructor <init>(Ljava/lang/String;IILcom/cq/popo/ShopItemMatcher$Variant;FF)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->template:Ljava/lang/String;

    const-string v0, "ticket"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "key"

    :goto_0
    iput-object v0, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->type:Ljava/lang/String;

    .line 48
    iput p2, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->x:I

    iput p3, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->y:I

    iget p1, p4, Lcom/cq/popo/ShopItemMatcher$Variant;->width:I

    iput p1, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->width:I

    iget p1, p4, Lcom/cq/popo/ShopItemMatcher$Variant;->height:I

    iput p1, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->height:I

    iput p5, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->colorError:F

    iput p6, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->correlation:F

    .line 49
    const/high16 p1, 0x437f0000    # 255.0f

    div-float/2addr p5, p1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p5

    const p2, 0x3ee66666    # 0.45f

    mul-float/2addr p1, p2

    const p2, 0x3f0ccccd    # 0.55f

    mul-float/2addr p6, p2

    add-float/2addr p1, p6

    iput p1, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    .line 50
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IILcom/cq/popo/ShopItemMatcher$Variant;FFLcom/cq/popo/ShopItemMatcher$1;)V
    .locals 0

    .line 42
    invoke-direct/range {p0 .. p6}, Lcom/cq/popo/ShopItemMatcher$Detection;-><init>(Ljava/lang/String;IILcom/cq/popo/ShopItemMatcher$Variant;FF)V

    return-void
.end method


# virtual methods
.method public centerX()F
    .locals 3

    .line 51
    iget v0, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->x:I

    int-to-float v0, v0

    iget v1, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->width:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public centerY()F
    .locals 3

    .line 52
    iget v0, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->y:I

    int-to-float v0, v0

    iget v1, p0, Lcom/cq/popo/ShopItemMatcher$Detection;->height:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method
