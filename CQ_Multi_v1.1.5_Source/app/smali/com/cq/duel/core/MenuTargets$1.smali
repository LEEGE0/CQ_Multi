.class synthetic Lcom/cq/duel/core/MenuTargets$1;
.super Ljava/lang/Object;
.source "MenuTargets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/MenuTargets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$cq$duel$core$DuelEngine$Action:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 7
    invoke-static {}, Lcom/cq/duel/core/DuelEngine$Action;->values()[Lcom/cq/duel/core/DuelEngine$Action;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    :try_start_0
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_MODE:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    :try_start_1
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->OPEN_DUEL:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    :try_start_2
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->ENTER:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    :goto_2
    :try_start_3
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->READY:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    :goto_3
    :try_start_4
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->START:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v0

    :goto_4
    :try_start_5
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->NEXT:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v0

    :goto_5
    :try_start_6
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Action;->RETURN_VILLAGE:Lcom/cq/duel/core/DuelEngine$Action;

    invoke-virtual {v1}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v0

    :goto_6
    return-void
.end method
