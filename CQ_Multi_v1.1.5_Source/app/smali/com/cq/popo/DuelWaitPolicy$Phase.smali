.class public final enum Lcom/cq/popo/DuelWaitPolicy$Phase;
.super Ljava/lang/Enum;
.source "DuelWaitPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/DuelWaitPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Phase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/popo/DuelWaitPolicy$Phase;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/popo/DuelWaitPolicy$Phase;

.field public static final enum DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

.field public static final enum IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

.field public static final enum LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

.field public static final enum RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;


# direct methods
.method private static synthetic $values()[Lcom/cq/popo/DuelWaitPolicy$Phase;
    .locals 4

    .line 5
    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v1, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v2, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    sget-object v3, Lcom/cq/popo/DuelWaitPolicy$Phase;->RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;

    filled-new-array {v0, v1, v2, v3}, [Lcom/cq/popo/DuelWaitPolicy$Phase;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/cq/popo/DuelWaitPolicy$Phase;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/DuelWaitPolicy$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->IDLE:Lcom/cq/popo/DuelWaitPolicy$Phase;

    new-instance v0, Lcom/cq/popo/DuelWaitPolicy$Phase;

    const-string v1, "LEAVING_TOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/DuelWaitPolicy$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->LEAVING_TOWN:Lcom/cq/popo/DuelWaitPolicy$Phase;

    new-instance v0, Lcom/cq/popo/DuelWaitPolicy$Phase;

    const-string v1, "DUEL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/DuelWaitPolicy$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->DUEL:Lcom/cq/popo/DuelWaitPolicy$Phase;

    new-instance v0, Lcom/cq/popo/DuelWaitPolicy$Phase;

    const-string v1, "RETURNING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/DuelWaitPolicy$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->RETURNING:Lcom/cq/popo/DuelWaitPolicy$Phase;

    invoke-static {}, Lcom/cq/popo/DuelWaitPolicy$Phase;->$values()[Lcom/cq/popo/DuelWaitPolicy$Phase;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->$VALUES:[Lcom/cq/popo/DuelWaitPolicy$Phase;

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

.method public static valueOf(Ljava/lang/String;)Lcom/cq/popo/DuelWaitPolicy$Phase;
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
    const-class v0, Lcom/cq/popo/DuelWaitPolicy$Phase;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/popo/DuelWaitPolicy$Phase;

    return-object p0
.end method

.method public static values()[Lcom/cq/popo/DuelWaitPolicy$Phase;
    .locals 1

    .line 5
    sget-object v0, Lcom/cq/popo/DuelWaitPolicy$Phase;->$VALUES:[Lcom/cq/popo/DuelWaitPolicy$Phase;

    invoke-virtual {v0}, [Lcom/cq/popo/DuelWaitPolicy$Phase;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/popo/DuelWaitPolicy$Phase;

    return-object v0
.end method
