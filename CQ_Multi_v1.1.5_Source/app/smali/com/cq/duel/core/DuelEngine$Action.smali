.class public final enum Lcom/cq/duel/core/DuelEngine$Action;
.super Ljava/lang/Enum;
.source "DuelEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/DuelEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Action"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/duel/core/DuelEngine$Action;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum ENTER:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum NEXT:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum NONE:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum NO_TICKETS:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum QUIZ:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum READY:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum RETURN_VILLAGE:Lcom/cq/duel/core/DuelEngine$Action;

.field public static final enum START:Lcom/cq/duel/core/DuelEngine$Action;


# direct methods
.method private static synthetic $values()[Lcom/cq/duel/core/DuelEngine$Action;
    .locals 11

    .line 6
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v3, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Action;->READY:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Action;->START:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v6, Lcom/cq/duel/core/DuelEngine$Action;->NEXT:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Action;->RETURN_VILLAGE:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Action;->COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Action;->QUIZ:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v10, Lcom/cq/duel/core/DuelEngine$Action;->NO_TICKETS:Lcom/cq/duel/core/DuelEngine$Action;

    filled-new-array/range {v0 .. v10}, [Lcom/cq/duel/core/DuelEngine$Action;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 6
    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "OPEN_MODE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "OPEN_DUEL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "ENTER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "READY"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->READY:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "START"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->START:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "NEXT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->NEXT:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "RETURN_VILLAGE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->RETURN_VILLAGE:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "COMBAT"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "QUIZ"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->QUIZ:Lcom/cq/duel/core/DuelEngine$Action;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Action;

    const-string v1, "NO_TICKETS"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->NO_TICKETS:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-static {}, Lcom/cq/duel/core/DuelEngine$Action;->$values()[Lcom/cq/duel/core/DuelEngine$Action;

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Action;->$VALUES:[Lcom/cq/duel/core/DuelEngine$Action;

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

    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cq/duel/core/DuelEngine$Action;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 6
    const-class v0, Lcom/cq/duel/core/DuelEngine$Action;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/duel/core/DuelEngine$Action;

    return-object p0
.end method

.method public static values()[Lcom/cq/duel/core/DuelEngine$Action;
    .locals 1

    .line 6
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Action;->$VALUES:[Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v0}, [Lcom/cq/duel/core/DuelEngine$Action;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/duel/core/DuelEngine$Action;

    return-object v0
.end method
