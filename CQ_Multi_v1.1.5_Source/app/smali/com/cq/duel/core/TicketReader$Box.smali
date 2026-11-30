.class final Lcom/cq/duel/core/TicketReader$Box;
.super Ljava/lang/Object;
.source "TicketReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/TicketReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Box"
.end annotation


# instance fields
.field final bottom:I

.field final right:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/duel/core/TicketReader$Box;->x:I

    iput p2, p0, Lcom/cq/duel/core/TicketReader$Box;->y:I

    iput p3, p0, Lcom/cq/duel/core/TicketReader$Box;->right:I

    iput p4, p0, Lcom/cq/duel/core/TicketReader$Box;->bottom:I

    return-void
.end method


# virtual methods
.method end()I
    .locals 1

    .line 207
    iget v0, p0, Lcom/cq/duel/core/TicketReader$Box;->right:I

    return v0
.end method

.method h()I
    .locals 2

    .line 207
    iget v0, p0, Lcom/cq/duel/core/TicketReader$Box;->bottom:I

    iget v1, p0, Lcom/cq/duel/core/TicketReader$Box;->y:I

    sub-int/2addr v0, v1

    return v0
.end method

.method w()I
    .locals 2

    .line 207
    iget v0, p0, Lcom/cq/duel/core/TicketReader$Box;->right:I

    iget v1, p0, Lcom/cq/duel/core/TicketReader$Box;->x:I

    sub-int/2addr v0, v1

    return v0
.end method
