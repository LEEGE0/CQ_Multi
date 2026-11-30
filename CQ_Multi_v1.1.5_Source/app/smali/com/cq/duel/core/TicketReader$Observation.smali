.class public final Lcom/cq/duel/core/TicketReader$Observation;
.super Ljava/lang/Object;
.source "TicketReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/TicketReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Observation"
.end annotation


# instance fields
.field public final count:Ljava/lang/Integer;

.field public final state:Lcom/cq/duel/core/TicketState;


# direct methods
.method private constructor <init>(Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/core/TicketReader$Observation;->state:Lcom/cq/duel/core/TicketState;

    iput-object p2, p0, Lcom/cq/duel/core/TicketReader$Observation;->count:Ljava/lang/Integer;

    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;Lcom/cq/duel/core/TicketReader$1;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/cq/duel/core/TicketReader$Observation;-><init>(Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;)V

    return-void
.end method
