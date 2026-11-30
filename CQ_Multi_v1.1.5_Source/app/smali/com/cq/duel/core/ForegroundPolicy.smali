.class public final Lcom/cq/duel/core/ForegroundPolicy;
.super Ljava/lang/Object;
.source "ForegroundPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/ForegroundPolicy$Kind;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static classify(Ljava/lang/String;Ljava/lang/String;Lcom/cq/duel/core/ForegroundPolicy$Kind;Z)Lcom/cq/duel/core/CombatInputGate$Foreground;
    .locals 1

    .line 8
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->NON_APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    if-ne p2, v0, :cond_0

    goto :goto_2

    .line 10
    :cond_0
    sget-object v0, Lcom/cq/duel/core/ForegroundPolicy$Kind;->APPLICATION:Lcom/cq/duel/core/ForegroundPolicy$Kind;

    if-ne p2, v0, :cond_3

    .line 11
    if-nez p3, :cond_1

    sget-object p0, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/cq/duel/core/CombatInputGate$Foreground;->OTHER:Lcom/cq/duel/core/CombatInputGate$Foreground;

    :goto_0
    return-object p0

    .line 12
    :cond_3
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/cq/duel/core/CombatInputGate$Foreground;->GAME:Lcom/cq/duel/core/CombatInputGate$Foreground;

    goto :goto_1

    :cond_4
    sget-object p0, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    :goto_1
    return-object p0

    .line 9
    :cond_5
    :goto_2
    sget-object p0, Lcom/cq/duel/core/CombatInputGate$Foreground;->UNKNOWN:Lcom/cq/duel/core/CombatInputGate$Foreground;

    return-object p0
.end method
