.class public final Lcom/cq/popo/DuelMenuProtection;
.super Ljava/lang/Object;
.source "DuelMenuProtection.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isProtectedScreen(Lcom/cq/duel/core/DuelEngine$Screen;)Z
    .locals 1

    .line 10
    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->OPPONENT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/cq/duel/core/DuelEngine$Screen;->MODE_SELECT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static protects(Lcom/cq/popo/DuelSnapshot;IJ)Z
    .locals 4

    .line 16
    if-eqz p0, :cond_0

    iget v0, p0, Lcom/cq/popo/DuelSnapshot;->session:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lcom/cq/popo/DuelSnapshot;->width:I

    iget v0, p0, Lcom/cq/popo/DuelSnapshot;->height:I

    if-le p1, v0, :cond_0

    iget p1, p0, Lcom/cq/popo/DuelSnapshot;->height:I

    if-lez p1, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    cmp-long p1, v0, p2

    if-gtz p1, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x708

    cmp-long p1, p2, v0

    if-gez p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    iget-object p0, p0, Lcom/cq/duel/core/Vision$Result;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    .line 18
    invoke-static {p0}, Lcom/cq/popo/DuelMenuProtection;->isProtectedScreen(Lcom/cq/duel/core/DuelEngine$Screen;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 16
    :goto_0
    return p0
.end method
