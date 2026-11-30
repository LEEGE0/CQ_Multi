.class public final enum Lcom/cq/popo/core/Action$Kind;
.super Ljava/lang/Enum;
.source "Action.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/core/Action;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/popo/core/Action$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/cq/popo/core/Action$Kind;

.field public static final enum NONE:Lcom/cq/popo/core/Action$Kind;

.field public static final enum SWIPE:Lcom/cq/popo/core/Action$Kind;

.field public static final enum TAP:Lcom/cq/popo/core/Action$Kind;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 4
    new-instance v0, Lcom/cq/popo/core/Action$Kind;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/core/Action$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/core/Action$Kind;->NONE:Lcom/cq/popo/core/Action$Kind;

    new-instance v1, Lcom/cq/popo/core/Action$Kind;

    const-string v2, "TAP"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/cq/popo/core/Action$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    new-instance v2, Lcom/cq/popo/core/Action$Kind;

    const-string v3, "SWIPE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/cq/popo/core/Action$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    filled-new-array {v0, v1, v2}, [Lcom/cq/popo/core/Action$Kind;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/core/Action$Kind;->ENUM$VALUES:[Lcom/cq/popo/core/Action$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cq/popo/core/Action$Kind;
    .locals 1

    .line 1
    const-class v0, Lcom/cq/popo/core/Action$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/popo/core/Action$Kind;

    return-object p0
.end method

.method public static values()[Lcom/cq/popo/core/Action$Kind;
    .locals 4

    .line 1
    sget-object v0, Lcom/cq/popo/core/Action$Kind;->ENUM$VALUES:[Lcom/cq/popo/core/Action$Kind;

    array-length v1, v0

    new-array v2, v1, [Lcom/cq/popo/core/Action$Kind;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
