.class public final enum Lcom/cq/duel/core/ResultButtons$State;
.super Ljava/lang/Enum;
.source "ResultButtons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/ResultButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/duel/core/ResultButtons$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/duel/core/ResultButtons$State;

.field public static final enum EMPTY:Lcom/cq/duel/core/ResultButtons$State;

.field public static final enum READY:Lcom/cq/duel/core/ResultButtons$State;

.field public static final enum WAIT:Lcom/cq/duel/core/ResultButtons$State;


# direct methods
.method private static synthetic $values()[Lcom/cq/duel/core/ResultButtons$State;
    .locals 3

    .line 5
    sget-object v0, Lcom/cq/duel/core/ResultButtons$State;->READY:Lcom/cq/duel/core/ResultButtons$State;

    sget-object v1, Lcom/cq/duel/core/ResultButtons$State;->EMPTY:Lcom/cq/duel/core/ResultButtons$State;

    sget-object v2, Lcom/cq/duel/core/ResultButtons$State;->WAIT:Lcom/cq/duel/core/ResultButtons$State;

    filled-new-array {v0, v1, v2}, [Lcom/cq/duel/core/ResultButtons$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/cq/duel/core/ResultButtons$State;

    const-string v1, "READY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/ResultButtons$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/ResultButtons$State;->READY:Lcom/cq/duel/core/ResultButtons$State;

    new-instance v0, Lcom/cq/duel/core/ResultButtons$State;

    const-string v1, "EMPTY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/ResultButtons$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/ResultButtons$State;->EMPTY:Lcom/cq/duel/core/ResultButtons$State;

    new-instance v0, Lcom/cq/duel/core/ResultButtons$State;

    const-string v1, "WAIT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/ResultButtons$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/ResultButtons$State;->WAIT:Lcom/cq/duel/core/ResultButtons$State;

    invoke-static {}, Lcom/cq/duel/core/ResultButtons$State;->$values()[Lcom/cq/duel/core/ResultButtons$State;

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/ResultButtons$State;->$VALUES:[Lcom/cq/duel/core/ResultButtons$State;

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

.method public static valueOf(Ljava/lang/String;)Lcom/cq/duel/core/ResultButtons$State;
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
    const-class v0, Lcom/cq/duel/core/ResultButtons$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/duel/core/ResultButtons$State;

    return-object p0
.end method

.method public static values()[Lcom/cq/duel/core/ResultButtons$State;
    .locals 1

    .line 5
    sget-object v0, Lcom/cq/duel/core/ResultButtons$State;->$VALUES:[Lcom/cq/duel/core/ResultButtons$State;

    invoke-virtual {v0}, [Lcom/cq/duel/core/ResultButtons$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/duel/core/ResultButtons$State;

    return-object v0
.end method
