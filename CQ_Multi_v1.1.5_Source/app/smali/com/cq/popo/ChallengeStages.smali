.class public final Lcom/cq/popo/ChallengeStages;
.super Ljava/lang/Object;
.source "ChallengeStages.java"


# static fields
.field public static final COUNT:I = 0x6


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static coreStage(I)I
    .locals 1

    .line 10
    invoke-static {p0}, Lcom/cq/popo/ChallengeStages;->east(I)Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 p0, p0, -0x3

    :cond_0
    return p0
.end method

.method public static east(I)Z
    .locals 1

    .line 9
    const/4 v0, 0x4

    if-lt p0, v0, :cond_0

    const/4 v0, 0x6

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static name(I)Ljava/lang/String;
    .locals 1

    .line 12
    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    const-string p0, "\ud63c\ub780\ud55c \ub3d9\ubd80 \uc0bc\uad6d \u00b7 \ucca9\ucca9\uc0b0\uc911"

    return-object p0

    .line 13
    :cond_0
    const/4 v0, 0x5

    if-ne p0, v0, :cond_1

    const-string p0, "\ud63c\ub780\ud55c \ub3d9\ubd80 \uc0bc\uad6d \u00b7 \uc544\uc218\ub77c\uc7a5"

    return-object p0

    .line 14
    :cond_1
    const/4 v0, 0x6

    if-ne p0, v0, :cond_2

    const-string p0, "\ud63c\ub780\ud55c \ub3d9\ubd80 \uc0bc\uad6d \u00b7 \ub2a5\uace1\uc9c0\ubcc0"

    return-object p0

    .line 15
    :cond_2
    invoke-static {p0}, Lcom/cq/popo/core/Controller;->stageName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
