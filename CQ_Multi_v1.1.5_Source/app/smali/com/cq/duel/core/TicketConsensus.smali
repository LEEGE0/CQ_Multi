.class public final Lcom/cq/duel/core/TicketConsensus;
.super Ljava/lang/Object;
.source "TicketConsensus.java"


# instance fields
.field private last:Ljava/lang/Integer;

.field private lastState:Lcom/cq/duel/core/TicketState;

.field private stateStreak:I

.field private streak:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v0, p0, Lcom/cq/duel/core/TicketConsensus;->lastState:Lcom/cq/duel/core/TicketState;

    return-void
.end method


# virtual methods
.method public observe(Ljava/lang/Integer;)I
    .locals 3

    .line 14
    const/4 v0, -0x1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_1

    .line 15
    :cond_0
    iget-object v1, p0, Lcom/cq/duel/core/TicketConsensus;->last:Ljava/lang/Integer;

    invoke-virtual {p1, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/cq/duel/core/TicketConsensus;->streak:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/cq/duel/core/TicketConsensus;->streak:I

    goto :goto_0

    :cond_1
    iput-object p1, p0, Lcom/cq/duel/core/TicketConsensus;->last:Ljava/lang/Integer;

    iput v2, p0, Lcom/cq/duel/core/TicketConsensus;->streak:I

    .line 16
    :goto_0
    iget v1, p0, Lcom/cq/duel/core/TicketConsensus;->streak:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_2
    return v0

    .line 14
    :cond_3
    :goto_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/cq/duel/core/TicketConsensus;->last:Ljava/lang/Integer;

    const/4 p1, 0x0

    iput p1, p0, Lcom/cq/duel/core/TicketConsensus;->streak:I

    return v0
.end method

.method public observeState(Lcom/cq/duel/core/TicketState;)Lcom/cq/duel/core/TicketState;
    .locals 3

    .line 8
    if-eqz p1, :cond_3

    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 9
    :cond_0
    iget-object v0, p0, Lcom/cq/duel/core/TicketConsensus;->lastState:Lcom/cq/duel/core/TicketState;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/cq/duel/core/TicketConsensus;->stateStreak:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/cq/duel/core/TicketConsensus;->stateStreak:I

    goto :goto_0

    :cond_1
    iput-object p1, p0, Lcom/cq/duel/core/TicketConsensus;->lastState:Lcom/cq/duel/core/TicketState;

    iput v2, p0, Lcom/cq/duel/core/TicketConsensus;->stateStreak:I

    .line 10
    :goto_0
    iget v0, p0, Lcom/cq/duel/core/TicketConsensus;->stateStreak:I

    if-lt v0, v1, :cond_2

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    :goto_1
    return-object p1

    .line 8
    :cond_3
    :goto_2
    sget-object p1, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object p1, p0, Lcom/cq/duel/core/TicketConsensus;->lastState:Lcom/cq/duel/core/TicketState;

    const/4 p1, 0x0

    iput p1, p0, Lcom/cq/duel/core/TicketConsensus;->stateStreak:I

    sget-object p1, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    return-object p1
.end method

.method public reset()V
    .locals 2

    .line 18
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/duel/core/TicketConsensus;->last:Ljava/lang/Integer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/cq/duel/core/TicketConsensus;->streak:I

    sget-object v1, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    iput-object v1, p0, Lcom/cq/duel/core/TicketConsensus;->lastState:Lcom/cq/duel/core/TicketState;

    iput v0, p0, Lcom/cq/duel/core/TicketConsensus;->stateStreak:I

    return-void
.end method
