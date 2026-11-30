.class Lcom/cq/popo/ShopItemMatcher$1;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/ShopItemMatcher;->refine(Lcom/cq/popo/core/RgbImage;Lcom/cq/popo/core/Observation;)Lcom/cq/popo/core/Observation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/cq/popo/ShopItemMatcher$Detection;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/ShopItemMatcher;


# direct methods
.method constructor <init>(Lcom/cq/popo/ShopItemMatcher;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/cq/popo/ShopItemMatcher$1;->this$0:Lcom/cq/popo/ShopItemMatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/cq/popo/ShopItemMatcher$Detection;Lcom/cq/popo/ShopItemMatcher$Detection;)I
    .locals 0

    .line 84
    iget p2, p2, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    iget p1, p1, Lcom/cq/popo/ShopItemMatcher$Detection;->score:F

    invoke-static {p2, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 84
    check-cast p1, Lcom/cq/popo/ShopItemMatcher$Detection;

    check-cast p2, Lcom/cq/popo/ShopItemMatcher$Detection;

    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/ShopItemMatcher$1;->compare(Lcom/cq/popo/ShopItemMatcher$Detection;Lcom/cq/popo/ShopItemMatcher$Detection;)I

    move-result p1

    return p1
.end method
