.class public final enum Lcom/cq/duel/core/TicketState;
.super Ljava/lang/Enum;
.source "TicketState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/duel/core/TicketState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/duel/core/TicketState;

.field public static final enum AVAILABLE:Lcom/cq/duel/core/TicketState;

.field public static final enum UNKNOWN:Lcom/cq/duel/core/TicketState;

.field public static final enum ZERO:Lcom/cq/duel/core/TicketState;


# instance fields
.field public final label:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/cq/duel/core/TicketState;
    .locals 3

    .line 4
    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    sget-object v1, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    sget-object v2, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    filled-new-array {v0, v1, v2}, [Lcom/cq/duel/core/TicketState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 5
    new-instance v0, Lcom/cq/duel/core/TicketState;

    const/4 v1, 0x0

    const-string v2, "\ud2f0\ucf13 \ud655\uc778 \uc804"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/cq/duel/core/TicketState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    new-instance v0, Lcom/cq/duel/core/TicketState;

    const/4 v1, 0x1

    const-string v2, "\ud2f0\ucf13 0\uac1c"

    const-string v3, "ZERO"

    invoke-direct {v0, v3, v1, v2}, Lcom/cq/duel/core/TicketState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    new-instance v0, Lcom/cq/duel/core/TicketState;

    const/4 v1, 0x2

    const-string v2, "\ud2f0\ucf13 \uc788\uc74c"

    const-string v3, "AVAILABLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/cq/duel/core/TicketState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    .line 4
    invoke-static {}, Lcom/cq/duel/core/TicketState;->$values()[Lcom/cq/duel/core/TicketState;

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/TicketState;->$VALUES:[Lcom/cq/duel/core/TicketState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/cq/duel/core/TicketState;->label:Ljava/lang/String;

    return-void
.end method

.method public static fromCount(Ljava/lang/Integer;)Lcom/cq/duel/core/TicketState;
    .locals 1

    .line 9
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    goto :goto_1

    :cond_1
    sget-object p0, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    goto :goto_1

    :cond_2
    :goto_0
    sget-object p0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    :goto_1
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cq/duel/core/TicketState;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 4
    const-class v0, Lcom/cq/duel/core/TicketState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/duel/core/TicketState;

    return-object p0
.end method

.method public static values()[Lcom/cq/duel/core/TicketState;
    .locals 1

    .line 4
    sget-object v0, Lcom/cq/duel/core/TicketState;->$VALUES:[Lcom/cq/duel/core/TicketState;

    invoke-virtual {v0}, [Lcom/cq/duel/core/TicketState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/duel/core/TicketState;

    return-object v0
.end method
