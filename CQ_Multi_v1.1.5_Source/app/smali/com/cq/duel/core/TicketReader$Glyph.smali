.class final Lcom/cq/duel/core/TicketReader$Glyph;
.super Ljava/lang/Object;
.source "TicketReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/TicketReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Glyph"
.end annotation


# instance fields
.field final count:I

.field final h:I

.field final ink:[Z

.field final w:I


# direct methods
.method constructor <init>(II[Z)V
    .locals 2

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    iput p2, p0, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    iput-object p3, p0, Lcom/cq/duel/core/TicketReader$Glyph;->ink:[Z

    array-length p1, p3

    const/4 p2, 0x0

    move v0, p2

    :goto_0
    if-ge p2, p1, :cond_1

    aget-boolean v1, p3, p2

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    iput v0, p0, Lcom/cq/duel/core/TicketReader$Glyph;->count:I

    return-void
.end method


# virtual methods
.method error(Lcom/cq/duel/core/Pixels;II)D
    .locals 8

    .line 213
    nop

    .line 214
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_0
    iget v4, p0, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    if-ge v1, v4, :cond_2

    move v4, v0

    :goto_1
    iget v5, p0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    if-ge v4, v5, :cond_1

    iget-object v5, p1, Lcom/cq/duel/core/Pixels;->argb:[I

    add-int v6, p3, v1

    iget v7, p1, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v6, p2

    add-int/2addr v6, v4

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/duel/core/TicketReader;->access$100(I)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    iget-object v5, p0, Lcom/cq/duel/core/TicketReader$Glyph;->ink:[Z

    iget v6, p0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    mul-int/2addr v6, v1

    add-int/2addr v6, v4

    aget-boolean v5, v5, v6

    if-eqz v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 215
    :cond_2
    iget p1, p0, Lcom/cq/duel/core/TicketReader$Glyph;->count:I

    add-int/2addr p1, v2

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    int-to-double v3, v3

    mul-double/2addr v3, v0

    iget p1, p0, Lcom/cq/duel/core/TicketReader$Glyph;->count:I

    add-int/2addr v2, p1

    int-to-double v0, v2

    div-double/2addr v3, v0

    sub-double/2addr p2, v3

    :goto_2
    return-wide p2
.end method

.method error(Lcom/cq/duel/core/TicketReader$Glyph;)D
    .locals 12

    .line 218
    iget v0, p0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    int-to-double v0, v0

    iget v2, p0, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    iget v2, p1, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    int-to-double v2, v2

    iget v4, p1, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fcc28f5c28f5c29L    # 0.22

    cmpl-double v0, v0, v2

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    if-lez v0, :cond_0

    return-wide v1

    .line 219
    :cond_0
    nop

    .line 220
    const/4 v0, 0x0

    move v3, v0

    move v4, v3

    move v5, v4

    :goto_0
    const/16 v6, 0x18

    if-ge v3, v6, :cond_5

    move v7, v0

    :goto_1
    if-ge v7, v6, :cond_4

    .line 221
    iget-object v8, p0, Lcom/cq/duel/core/TicketReader$Glyph;->ink:[Z

    iget v9, p0, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    mul-int/2addr v9, v3

    div-int/2addr v9, v6

    iget v10, p0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    mul-int/2addr v9, v10

    iget v10, p0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    mul-int/2addr v10, v7

    div-int/2addr v10, v6

    add-int/2addr v9, v10

    aget-boolean v8, v8, v9

    iget-object v9, p1, Lcom/cq/duel/core/TicketReader$Glyph;->ink:[Z

    iget v10, p1, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    mul-int/2addr v10, v3

    div-int/2addr v10, v6

    iget v11, p1, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    mul-int/2addr v10, v11

    iget v11, p1, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    mul-int/2addr v11, v7

    div-int/2addr v11, v6

    add-int/2addr v10, v11

    aget-boolean v9, v9, v10

    .line 222
    if-eqz v8, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    if-eqz v9, :cond_2

    add-int/lit8 v4, v4, 0x1

    :cond_2
    if-eqz v8, :cond_3

    if-eqz v9, :cond_3

    add-int/lit8 v5, v5, 0x1

    .line 220
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 224
    :cond_5
    if-nez v4, :cond_6

    goto :goto_2

    :cond_6
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    int-to-double v8, v5

    mul-double/2addr v8, v6

    int-to-double v3, v4

    div-double/2addr v8, v3

    sub-double/2addr v1, v8

    :goto_2
    return-wide v1
.end method
