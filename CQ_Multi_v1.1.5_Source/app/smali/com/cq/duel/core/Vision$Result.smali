.class public final Lcom/cq/duel/core/Vision$Result;
.super Ljava/lang/Object;
.source "Vision.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/Vision;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final confidence:D

.field public final screen:Lcom/cq/duel/core/DuelEngine$Screen;

.field public final startButtonVisible:Z

.field public final ticketState:Lcom/cq/duel/core/TicketState;

.field public final tickets:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V
    .locals 6

    .line 19
    sget-object v3, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;D)V

    .line 20
    return-void
.end method

.method constructor <init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;D)V
    .locals 7

    .line 22
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;DZ)V

    .line 23
    return-void
.end method

.method constructor <init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;DZ)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    iput-object p2, p0, Lcom/cq/duel/core/Vision$Result;->tickets:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/cq/duel/core/Vision$Result;->ticketState:Lcom/cq/duel/core/TicketState;

    iput-wide p4, p0, Lcom/cq/duel/core/Vision$Result;->confidence:D

    .line 26
    iput-boolean p6, p0, Lcom/cq/duel/core/Vision$Result;->startButtonVisible:Z

    .line 27
    return-void
.end method
