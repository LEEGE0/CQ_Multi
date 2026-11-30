.class public final enum Lcom/cq/popo/core/Observation$Screen;
.super Ljava/lang/Enum;
.source "Observation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/core/Observation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Screen"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/popo/core/Observation$Screen;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BUY:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum CLEAR:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum COMBAT:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum DELEGATE:Lcom/cq/popo/core/Observation$Screen;

.field private static final synthetic ENUM$VALUES:[Lcom/cq/popo/core/Observation$Screen;

.field public static final enum PORTALS:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum RECOVERY:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum RESULT:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum SHOP:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum STAGE:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum TEAM:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum TOWN:Lcom/cq/popo/core/Observation$Screen;

.field public static final enum UNKNOWN:Lcom/cq/popo/core/Observation$Screen;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 5
    new-instance v0, Lcom/cq/popo/core/Observation$Screen;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;

    new-instance v1, Lcom/cq/popo/core/Observation$Screen;

    const-string v2, "RECOVERY"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/cq/popo/core/Observation$Screen;->RECOVERY:Lcom/cq/popo/core/Observation$Screen;

    new-instance v2, Lcom/cq/popo/core/Observation$Screen;

    const-string v3, "TOWN"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/cq/popo/core/Observation$Screen;->TOWN:Lcom/cq/popo/core/Observation$Screen;

    new-instance v3, Lcom/cq/popo/core/Observation$Screen;

    const-string v4, "PORTALS"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/cq/popo/core/Observation$Screen;->PORTALS:Lcom/cq/popo/core/Observation$Screen;

    new-instance v4, Lcom/cq/popo/core/Observation$Screen;

    const-string v5, "CHALLENGE"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/cq/popo/core/Observation$Screen;->CHALLENGE:Lcom/cq/popo/core/Observation$Screen;

    new-instance v5, Lcom/cq/popo/core/Observation$Screen;

    const-string v6, "STAGE"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/cq/popo/core/Observation$Screen;->STAGE:Lcom/cq/popo/core/Observation$Screen;

    new-instance v6, Lcom/cq/popo/core/Observation$Screen;

    const-string v7, "TEAM"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/cq/popo/core/Observation$Screen;->TEAM:Lcom/cq/popo/core/Observation$Screen;

    new-instance v7, Lcom/cq/popo/core/Observation$Screen;

    const-string v8, "DELEGATE"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/cq/popo/core/Observation$Screen;->DELEGATE:Lcom/cq/popo/core/Observation$Screen;

    new-instance v8, Lcom/cq/popo/core/Observation$Screen;

    const-string v9, "COMBAT"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/cq/popo/core/Observation$Screen;->COMBAT:Lcom/cq/popo/core/Observation$Screen;

    new-instance v9, Lcom/cq/popo/core/Observation$Screen;

    const-string v10, "RESULT"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/cq/popo/core/Observation$Screen;->RESULT:Lcom/cq/popo/core/Observation$Screen;

    new-instance v10, Lcom/cq/popo/core/Observation$Screen;

    const-string v11, "CLEAR"

    const/16 v12, 0xa

    invoke-direct {v10, v11, v12}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/cq/popo/core/Observation$Screen;->CLEAR:Lcom/cq/popo/core/Observation$Screen;

    new-instance v11, Lcom/cq/popo/core/Observation$Screen;

    const-string v12, "SHOP"

    const/16 v13, 0xb

    invoke-direct {v11, v12, v13}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/cq/popo/core/Observation$Screen;->SHOP:Lcom/cq/popo/core/Observation$Screen;

    new-instance v12, Lcom/cq/popo/core/Observation$Screen;

    const-string v13, "BUY"

    const/16 v14, 0xc

    invoke-direct {v12, v13, v14}, Lcom/cq/popo/core/Observation$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/cq/popo/core/Observation$Screen;->BUY:Lcom/cq/popo/core/Observation$Screen;

    filled-new-array/range {v0 .. v12}, [Lcom/cq/popo/core/Observation$Screen;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/core/Observation$Screen;->ENUM$VALUES:[Lcom/cq/popo/core/Observation$Screen;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 5
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Screen;
    .locals 1

    .line 1
    const-class v0, Lcom/cq/popo/core/Observation$Screen;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/popo/core/Observation$Screen;

    return-object p0
.end method

.method public static values()[Lcom/cq/popo/core/Observation$Screen;
    .locals 4

    .line 1
    sget-object v0, Lcom/cq/popo/core/Observation$Screen;->ENUM$VALUES:[Lcom/cq/popo/core/Observation$Screen;

    array-length v1, v0

    new-array v2, v1, [Lcom/cq/popo/core/Observation$Screen;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
