.class public final Lcom/cq/duel/core/DuelEngine;
.super Ljava/lang/Object;
.source "DuelEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/DuelEngine$Action;,
        Lcom/cq/duel/core/DuelEngine$Screen;,
        Lcom/cq/duel/core/DuelEngine$Decision;
    }
.end annotation


# instance fields
.field private chargedAdmission:Z

.field private combatActive:Z

.field private lastMenu:Lcom/cq/duel/core/DuelEngine$Action;

.field private lastMenuAt:J

.field private pendingAdmission:Z

.field private ticketsBeforeAdmission:I

.field private volatile villageReturnPending:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    iput-object v0, p0, Lcom/cq/duel/core/DuelEngine;->lastMenu:Lcom/cq/duel/core/DuelEngine$Action;

    .line 13
    const-wide/32 v0, -0x186a0

    iput-wide v0, p0, Lcom/cq/duel/core/DuelEngine;->lastMenuAt:J

    .line 14
    const/4 v0, -0x1

    iput v0, p0, Lcom/cq/duel/core/DuelEngine;->ticketsBeforeAdmission:I

    return-void
.end method


# virtual methods
.method public endCombat()V
    .locals 1

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    return-void
.end method

.method public reset()V
    .locals 2

    .line 71
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    iput-object v0, p0, Lcom/cq/duel/core/DuelEngine;->lastMenu:Lcom/cq/duel/core/DuelEngine$Action;

    const-wide/32 v0, -0x186a0

    iput-wide v0, p0, Lcom/cq/duel/core/DuelEngine;->lastMenuAt:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/cq/duel/core/DuelEngine;->ticketsBeforeAdmission:I

    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->villageReturnPending:Z

    return-void
.end method

.method public returningToVillage()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->villageReturnPending:Z

    return v0
.end method

.method public update(Lcom/cq/duel/core/DuelEngine$Screen;Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;ZJ)Lcom/cq/duel/core/DuelEngine$Decision;
    .locals 7

    .line 22
    if-nez p2, :cond_0

    sget-object p2, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    .line 23
    :cond_0
    invoke-static {p3}, Lcom/cq/duel/core/TicketState;->fromCount(Ljava/lang/Integer;)Lcom/cq/duel/core/TicketState;

    move-result-object v0

    if-eq v0, p2, :cond_1

    const/4 p3, 0x0

    .line 24
    :cond_1
    if-nez p4, :cond_2

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\uc120\ud0dd\ud55c \uac8c\uc784\uc758 \uac00\ub85c \ud654\uba74\uc744 \uae30\ub2e4\ub9ac\ub294 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 27
    :cond_2
    iget-boolean p4, p0, Lcom/cq/duel/core/DuelEngine;->villageReturnPending:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p4, :cond_3

    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    goto :goto_1

    .line 28
    :cond_3
    sget-object p4, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p4, :cond_5

    sget-object p4, Lcom/cq/duel/core/DuelEngine$Screen;->BATTLE:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, p4, :cond_4

    goto :goto_0

    .line 29
    :cond_4
    sget-object p4, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p4, :cond_6

    sget-object p4, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p4, :cond_6

    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    goto :goto_1

    .line 28
    :cond_5
    :goto_0
    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    .line 30
    :cond_6
    :goto_1
    iget-boolean p4, p0, Lcom/cq/duel/core/DuelEngine;->villageReturnPending:Z

    const-string v2, "\ud034\uc988 \uc18c\uc2a4 \uc5f0\uacb0 \ub300\uae30"

    if-eqz p4, :cond_9

    sget-object p4, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p1, p4, :cond_9

    .line 31
    sget-object p2, Lcom/cq/duel/core/DuelEngine$Screen;->QUIZ:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, p2, :cond_7

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->QUIZ:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-direct {p1, p2, v2}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 32
    :cond_7
    sget-object p2, Lcom/cq/duel/core/DuelEngine$Screen;->MAIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p1, p2, :cond_8

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NO_TICKETS:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ub9c8\uc744 \uadc0\ud658 \ud655\uc778 \u00b7 \ud2f0\ucf13 0\uac1c \ubd84\uae30 \uc18c\uc2a4 \uc5f0\uacb0 \ub300\uae30"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 33
    :cond_8
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ud2f0\ucf13 0\uac1c \u00b7 \ub9c8\uc744 \uadc0\ud658 \ud655\uc778 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 37
    :cond_9
    sget-object p4, Lcom/cq/duel/core/DuelEngine$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Screen:[I

    invoke-virtual {p1}, Lcom/cq/duel/core/DuelEngine$Screen;->ordinal()I

    move-result p1

    aget p1, p4, p1

    const-wide/16 v3, 0x898

    const/4 p4, -0x1

    packed-switch p1, :pswitch_data_0

    .line 58
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    iget-boolean p2, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    if-eqz p2, :cond_19

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

    goto/16 :goto_6

    .line 57
    :pswitch_0
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\uacb0\uacfc \ubc84\ud2bc \uc0c1\ud0dc \uc7ac\ud655\uc778 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 55
    :pswitch_1
    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    iput p4, p0, Lcom/cq/duel/core/DuelEngine;->ticketsBeforeAdmission:I

    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->villageReturnPending:Z

    .line 56
    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->RETURN_VILLAGE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\ud2f0\ucf13 0\uac1c \u00b7 \ub9c8\uc744 \uadc0\ud658"

    goto/16 :goto_4

    .line 53
    :pswitch_2
    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->NEXT:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\ub2e4\uc74c \uacbd\uae30 \uc900\ube44"

    goto/16 :goto_4

    .line 52
    :pswitch_3
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    iget-boolean p2, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    if-eqz p2, :cond_a

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

    goto :goto_2

    :cond_a
    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    :goto_2
    iget-boolean p3, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    if-eqz p3, :cond_b

    const-string p3, "\uc2b9\ub9ac \uc5f0\ucd9c \u00b7 \uacb0\uacfc\ucc3d\uae4c\uc9c0 \ud130\uce58 \uc720\uc9c0"

    goto :goto_3

    :cond_b
    const-string p3, "\uc2b9\ub9ac \uc5f0\ucd9c \u00b7 \uacb0\uacfc\ucc3d \ub300\uae30"

    :goto_3
    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 51
    :pswitch_4
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->QUIZ:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-direct {p1, p2, v2}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 50
    :pswitch_5
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\uc804\ud22c \u00b7 \ub450 \uc9c0\uc810 \ud130\uce58 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 49
    :pswitch_6
    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->COMBAT:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ub85c\ub529 \u00b7 \ub450 \uc9c0\uc810 \ud130\uce58 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 48
    :pswitch_7
    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->START:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\ubbf8\ub9ac \uc124\uc815\ub41c \ud3b8\uc131\uc73c\ub85c \uc2dc\uc791"

    goto/16 :goto_4

    .line 47
    :pswitch_8
    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->READY:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\uc120\ud0dd\ub41c \uc0c1\ub300\uc640 \uacb0\ud22c \uc900\ube44"

    goto :goto_4

    .line 41
    :pswitch_9
    sget-object p1, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    if-ne p2, p1, :cond_c

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ud2f0\ucf13 \uc720\ubb34 \uc7ac\ud655\uc778 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 42
    :cond_c
    iget-boolean p1, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    if-eqz p1, :cond_e

    sget-object p1, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    if-eq p2, p1, :cond_d

    if-eqz p3, :cond_e

    iget p1, p0, Lcom/cq/duel/core/DuelEngine;->ticketsBeforeAdmission:I

    if-ltz p1, :cond_e

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget v2, p0, Lcom/cq/duel/core/DuelEngine;->ticketsBeforeAdmission:I

    if-ge p1, v2, :cond_e

    :cond_d
    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    .line 43
    :cond_e
    iget-boolean p1, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    if-eqz p1, :cond_f

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ud2f0\ucf13 \uc0ac\uc6a9 \ud655\uc778 \u00b7 \uc0c1\ub300 \ud45c\uc2dc \ub300\uae30"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 44
    :cond_f
    iget-object p1, p0, Lcom/cq/duel/core/DuelEngine;->lastMenu:Lcom/cq/duel/core/DuelEngine$Action;

    sget-object v2, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne p1, v2, :cond_10

    iget-wide v5, p0, Lcom/cq/duel/core/DuelEngine;->lastMenuAt:J

    sub-long v5, p5, v5

    cmp-long p1, v5, v3

    if-gez p1, :cond_10

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\uc785\uc7a5 \ucc98\ub9ac \ud655\uc778 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 45
    :cond_10
    sget-object p1, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    if-ne p2, p1, :cond_11

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NO_TICKETS:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ud2f0\ucf13 0\uac1c \u00b7 \ub2e4\ub978 \ubd84\uae30 \uc18c\uc2a4 \uc5f0\uacb0 \ub300\uae30"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 46
    :cond_11
    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\ud2f0\ucf13 \uc788\uc74c \u00b7 \uacb0\ud22c \uc785\uc7a5"

    goto :goto_4

    .line 39
    :pswitch_a
    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\uc67c\ucabd \uacb0\ud22c\uc7a5 \uc120\ud0dd"

    goto :goto_4

    .line 38
    :pswitch_b
    sget-object p1, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p2, "\uacb0\ud22c \uba54\ub274 \uc5f4\uae30"

    .line 60
    :goto_4
    iget-object v2, p0, Lcom/cq/duel/core/DuelEngine;->lastMenu:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne p1, v2, :cond_12

    iget-wide v5, p0, Lcom/cq/duel/core/DuelEngine;->lastMenuAt:J

    sub-long v5, p5, v5

    cmp-long v2, v5, v3

    if-gez v2, :cond_12

    new-instance p1, Lcom/cq/duel/core/DuelEngine$Decision;

    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    const-string p3, "\ud654\uba74 \uc804\ud658 \ud655\uc778 \uc911"

    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    .line 61
    :cond_12
    sget-object v2, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne p1, v2, :cond_16

    .line 62
    iget-boolean v2, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    if-eqz v2, :cond_13

    if-eqz p3, :cond_15

    :cond_13
    if-nez p3, :cond_14

    goto :goto_5

    :cond_14
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p4

    :goto_5
    iput p4, p0, Lcom/cq/duel/core/DuelEngine;->ticketsBeforeAdmission:I

    .line 63
    :cond_15
    iput-boolean v0, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    .line 65
    :cond_16
    sget-object p3, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

    if-eq p1, p3, :cond_17

    sget-object p3, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

    if-ne p1, p3, :cond_18

    :cond_17
    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->pendingAdmission:Z

    iput-boolean v1, p0, Lcom/cq/duel/core/DuelEngine;->chargedAdmission:Z

    .line 66
    :cond_18
    iput-object p1, p0, Lcom/cq/duel/core/DuelEngine;->lastMenu:Lcom/cq/duel/core/DuelEngine$Action;

    iput-wide p5, p0, Lcom/cq/duel/core/DuelEngine;->lastMenuAt:J

    .line 67
    new-instance p3, Lcom/cq/duel/core/DuelEngine$Decision;

    invoke-direct {p3, p1, p2}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p3

    .line 58
    :cond_19
    sget-object p2, Lcom/cq/duel/core/DuelEngine$Action;->NONE:Lcom/cq/duel/core/DuelEngine$Action;

    :goto_6
    iget-boolean p3, p0, Lcom/cq/duel/core/DuelEngine;->combatActive:Z

    if-eqz p3, :cond_1a

    const-string p3, "\uc804\ud22c \ud654\uba74 \ubcc0\ud654 \u00b7 \ub450 \uc9c0\uc810 \ud130\uce58 \uc720\uc9c0"

    goto :goto_7

    :cond_1a
    const-string p3, "\ud654\uba74 \uc7ac\ud655\uc778 \uc911"

    :goto_7
    invoke-direct {p1, p2, p3}, Lcom/cq/duel/core/DuelEngine$Decision;-><init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public update(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;ZJ)Lcom/cq/duel/core/DuelEngine$Decision;
    .locals 7

    .line 19
    invoke-static {p2}, Lcom/cq/duel/core/TicketState;->fromCount(Ljava/lang/Integer;)Lcom/cq/duel/core/TicketState;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/cq/duel/core/DuelEngine;->update(Lcom/cq/duel/core/DuelEngine$Screen;Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;ZJ)Lcom/cq/duel/core/DuelEngine$Decision;

    move-result-object p1

    return-object p1
.end method
