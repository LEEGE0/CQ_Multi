.class Lcom/cq/popo/ShopItemMatcher$Variant$1;
.super Ljava/lang/Object;
.source "ShopItemMatcher.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/ShopItemMatcher$Variant;-><init>(Lcom/cq/popo/ShopItemMatcher$Pattern;IIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/popo/ShopItemMatcher$Variant;


# direct methods
.method constructor <init>(Lcom/cq/popo/ShopItemMatcher$Variant;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 286
    iput-object p1, p0, Lcom/cq/popo/ShopItemMatcher$Variant$1;->this$0:Lcom/cq/popo/ShopItemMatcher$Variant;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Integer;Ljava/lang/Integer;)I
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/cq/popo/ShopItemMatcher$Variant$1;->this$0:Lcom/cq/popo/ShopItemMatcher$Variant;

    iget-object v0, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aget p2, v0, p2

    iget-object v0, p0, Lcom/cq/popo/ShopItemMatcher$Variant$1;->this$0:Lcom/cq/popo/ShopItemMatcher$Variant;

    iget-object v0, v0, Lcom/cq/popo/ShopItemMatcher$Variant;->values:[I

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget p1, v0, p1

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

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

    .line 286
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/ShopItemMatcher$Variant$1;->compare(Ljava/lang/Integer;Ljava/lang/Integer;)I

    move-result p1

    return p1
.end method
