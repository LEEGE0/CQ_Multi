.class public final Lcom/cq/duel/core/MenuTargets;
.super Ljava/lang/Object;
.source "MenuTargets.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static forAction(Lcom/cq/duel/core/DuelEngine$Action;)Lcom/cq/duel/core/TapTarget;
    .locals 4

    .line 7
    sget-object v0, Lcom/cq/duel/core/MenuTargets$1;->$SwitchMap$com$cq$duel$core$DuelEngine$Action:[I

    invoke-virtual {p0}, Lcom/cq/duel/core/DuelEngine$Action;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/high16 v0, 0x43ef0000    # 478.0f

    packed-switch p0, :pswitch_data_0

    .line 14
    const/4 p0, 0x0

    return-object p0

    .line 13
    :pswitch_0
    new-instance p0, Lcom/cq/duel/core/TapTarget;

    const/high16 v0, 0x43f60000    # 492.0f

    const/high16 v1, 0x43e70000    # 462.0f

    const/high16 v2, 0x43ea0000    # 468.0f

    const/high16 v3, 0x43dd0000    # 442.0f

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    return-object p0

    .line 12
    :pswitch_1
    new-instance p0, Lcom/cq/duel/core/TapTarget;

    const/high16 v0, 0x44300000    # 704.0f

    const/high16 v1, 0x43e90000    # 466.0f

    const v2, 0x4429c000    # 679.0f

    const/high16 v3, 0x43e00000    # 448.0f

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    return-object p0

    .line 11
    :pswitch_2
    new-instance p0, Lcom/cq/duel/core/TapTarget;

    const v1, 0x44614000    # 901.0f

    const/high16 v2, 0x43f80000    # 496.0f

    const v3, 0x445bc000    # 879.0f

    invoke-direct {p0, v3, v0, v1, v2}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    return-object p0

    .line 10
    :pswitch_3
    new-instance p0, Lcom/cq/duel/core/TapTarget;

    const/high16 v1, 0x43e50000    # 458.0f

    const/high16 v2, 0x44500000    # 832.0f

    const/high16 v3, 0x444a0000    # 808.0f

    invoke-direct {p0, v3, v1, v2, v0}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    return-object p0

    .line 9
    :pswitch_4
    new-instance p0, Lcom/cq/duel/core/TapTarget;

    const v0, 0x43a38000    # 327.0f

    const/high16 v1, 0x43930000    # 294.0f

    const v2, 0x43978000    # 303.0f

    const/high16 v3, 0x43870000    # 270.0f

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    return-object p0

    .line 8
    :pswitch_5
    new-instance p0, Lcom/cq/duel/core/TapTarget;

    const v0, 0x43d18000    # 419.0f

    const v1, 0x43a58000    # 331.0f

    const v2, 0x43c78000    # 399.0f

    const v3, 0x43998000    # 307.0f

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/cq/duel/core/TapTarget;-><init>(FFFF)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
