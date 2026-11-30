.class final enum Lcom/cq/popo/ShopScrollGuard$Probe;
.super Ljava/lang/Enum;
.source "ShopScrollGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopScrollGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Probe"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/popo/ShopScrollGuard$Probe;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/popo/ShopScrollGuard$Probe;

.field public static final enum CONFIRM:Lcom/cq/popo/ShopScrollGuard$Probe;

.field public static final enum RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

.field public static final enum REVERSE:Lcom/cq/popo/ShopScrollGuard$Probe;

.field public static final enum SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;


# direct methods
.method private static synthetic $values()[Lcom/cq/popo/ShopScrollGuard$Probe;
    .locals 4

    .line 16
    sget-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    sget-object v1, Lcom/cq/popo/ShopScrollGuard$Probe;->REVERSE:Lcom/cq/popo/ShopScrollGuard$Probe;

    sget-object v2, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    sget-object v3, Lcom/cq/popo/ShopScrollGuard$Probe;->CONFIRM:Lcom/cq/popo/ShopScrollGuard$Probe;

    filled-new-array {v0, v1, v2, v3}, [Lcom/cq/popo/ShopScrollGuard$Probe;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 16
    new-instance v0, Lcom/cq/popo/ShopScrollGuard$Probe;

    const-string v1, "SCAN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/ShopScrollGuard$Probe;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->SCAN:Lcom/cq/popo/ShopScrollGuard$Probe;

    new-instance v0, Lcom/cq/popo/ShopScrollGuard$Probe;

    const-string v1, "REVERSE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/ShopScrollGuard$Probe;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->REVERSE:Lcom/cq/popo/ShopScrollGuard$Probe;

    new-instance v0, Lcom/cq/popo/ShopScrollGuard$Probe;

    const-string v1, "RETURN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/ShopScrollGuard$Probe;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->RETURN:Lcom/cq/popo/ShopScrollGuard$Probe;

    new-instance v0, Lcom/cq/popo/ShopScrollGuard$Probe;

    const-string v1, "CONFIRM"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/ShopScrollGuard$Probe;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->CONFIRM:Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-static {}, Lcom/cq/popo/ShopScrollGuard$Probe;->$values()[Lcom/cq/popo/ShopScrollGuard$Probe;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->$VALUES:[Lcom/cq/popo/ShopScrollGuard$Probe;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cq/popo/ShopScrollGuard$Probe;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 16
    const-class v0, Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/popo/ShopScrollGuard$Probe;

    return-object p0
.end method

.method public static values()[Lcom/cq/popo/ShopScrollGuard$Probe;
    .locals 1

    .line 16
    sget-object v0, Lcom/cq/popo/ShopScrollGuard$Probe;->$VALUES:[Lcom/cq/popo/ShopScrollGuard$Probe;

    invoke-virtual {v0}, [Lcom/cq/popo/ShopScrollGuard$Probe;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/popo/ShopScrollGuard$Probe;

    return-object v0
.end method
