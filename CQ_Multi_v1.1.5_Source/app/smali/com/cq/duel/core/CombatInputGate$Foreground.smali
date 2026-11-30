.class public final enum Lcom/cq/duel/core/CombatInputGate$Foreground;
.super Ljava/lang/Enum;
.source "CombatInputGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/CombatInputGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Foreground"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/duel/core/CombatInputGate$Foreground;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/duel/core/CombatInputGate$Foreground;

.field public static final enum GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

.field public static final enum OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

.field public static final enum UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;


# direct methods
.method private static synthetic $values()[Lcom/cq/duel/core/CombatInputGate$Foreground;
    .locals 3

    .line 5
    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    sget-object v1, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    sget-object v2, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    filled-new-array {v0, v1, v2}, [Lcom/cq/duel/core/CombatInputGate$Foreground;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/cq/duel/core/CombatInputGate$Foreground;

    const-string v1, "GAME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/CombatInputGate$Foreground;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    new-instance v0, Lcom/cq/duel/core/CombatInputGate$Foreground;

    const-string v1, "OTHER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/CombatInputGate$Foreground;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    new-instance v0, Lcom/cq/duel/core/CombatInputGate$Foreground;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/CombatInputGate$Foreground;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-static {}, Lcom/cq/duel/core/CombatInputGate$Foreground;->$values()[Lcom/cq/duel/core/CombatInputGate$Foreground;

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->$VALUES:[Lcom/cq/duel/core/CombatInputGate$Foreground;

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

.method public static valueOf(Ljava/lang/String;)Lcom/cq/duel/core/CombatInputGate$Foreground;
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
    const-class v0, Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/duel/core/CombatInputGate$Foreground;

    return-object p0
.end method

.method public static values()[Lcom/cq/duel/core/CombatInputGate$Foreground;
    .locals 1

    .line 5
    sget-object v0, Lcom/cq/duel/core/CombatInputGate$Foreground;->$VALUES:[Lcom/cq/duel/core/CombatInputGate$Foreground;

    invoke-virtual {v0}, [Lcom/cq/duel/core/CombatInputGate$Foreground;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/duel/core/CombatInputGate$Foreground;

    return-object v0
.end method
