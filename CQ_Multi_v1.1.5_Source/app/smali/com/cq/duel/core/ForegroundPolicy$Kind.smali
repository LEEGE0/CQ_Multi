.class public final enum Lcom/cq/duel/core/ForegroundPolicy$Kind;
.super Ljava/lang/Enum;
.source "ForegroundPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/ForegroundPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/duel/core/ForegroundPolicy$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/duel/core/ForegroundPolicy$Kind;

.field public static final enum APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

.field public static final enum NON_APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

.field public static final enum UNKNOWN:Lcom/cq/duel/core/ForegroundPolicy$Kind;


# direct methods
.method private static synthetic $values()[Lcom/cq/duel/core/ForegroundPolicy$Kind;
    .locals 3

    .line 5
    sget-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    sget-object v1, Lcom/cq/duel/core/ForegroundPolicy$Kind;->NON_APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    sget-object v2, Lcom/cq/duel/core/ForegroundPolicy$Kind;->UNKNOWN:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    filled-new-array {v0, v1, v2}, [Lcom/cq/duel/core/ForegroundPolicy$Kind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;

    const-string v1, "APPLICATION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/ForegroundPolicy$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    new-instance v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;

    const-string v1, "NON_APPLICATION"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/ForegroundPolicy$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->NON_APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    new-instance v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/ForegroundPolicy$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->UNKNOWN:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    invoke-static {}, Lcom/cq/duel/core/ForegroundPolicy$Kind;->$values()[Lcom/cq/duel/core/ForegroundPolicy$Kind;

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->$VALUES:[Lcom/cq/duel/core/ForegroundPolicy$Kind;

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

    .line 5
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cq/duel/core/ForegroundPolicy$Kind;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 5
    const-class v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/duel/core/ForegroundPolicy$Kind;

    return-object p0
.end method

.method public static values()[Lcom/cq/duel/core/ForegroundPolicy$Kind;
    .locals 1

    .line 5
    sget-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->$VALUES:[Lcom/cq/duel/core/ForegroundPolicy$Kind;

    invoke-virtual {v0}, [Lcom/cq/duel/core/ForegroundPolicy$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/duel/core/ForegroundPolicy$Kind;

    return-object v0
.end method
