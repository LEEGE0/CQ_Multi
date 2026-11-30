.class public final enum Lcom/cq/duel/core/DuelEngine$Screen;
.super Ljava/lang/Enum;
.source "DuelEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/DuelEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Screen"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/cq/duel/core/DuelEngine$Screen;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum RESULT_WAIT:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

.field public static final enum WIN:Lcom/cq/duel/core/DuelEngine$Screen;


# direct methods
.method private static synthetic $values()[Lcom/cq/duel/core/DuelEngine$Screen;
    .locals 13

    .line 5
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Screen;->MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v3, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v6, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v8, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v10, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v11, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_WAIT:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v12, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    filled-new-array/range {v0 .. v12}, [Lcom/cq/duel/core/DuelEngine$Screen;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "MAIN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "MODE_SELECT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "ENTRY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "OPPONENT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "TEAM"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "LOADING"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "BATTLE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "WIN"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "RESULT"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "RESULT_EMPTY"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "RESULT_WAIT"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_WAIT:Lcom/cq/duel/core/DuelEngine$Screen;

    new-instance v0, Lcom/cq/duel/core/DuelEngine$Screen;

    const-string v1, "QUIZ"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/cq/duel/core/DuelEngine$Screen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-static {}, Lcom/cq/duel/core/DuelEngine$Screen;->$values()[Lcom/cq/duel/core/DuelEngine$Screen;

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->$VALUES:[Lcom/cq/duel/core/DuelEngine$Screen;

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

.method public static valueOf(Ljava/lang/String;)Lcom/cq/duel/core/DuelEngine$Screen;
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
    const-class v0, Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/cq/duel/core/DuelEngine$Screen;

    return-object p0
.end method

.method public static values()[Lcom/cq/duel/core/DuelEngine$Screen;
    .locals 1

    .line 5
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->$VALUES:[Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-virtual {v0}, [Lcom/cq/duel/core/DuelEngine$Screen;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/cq/duel/core/DuelEngine$Screen;

    return-object v0
.end method
