.class public final Lcom/cq/duel/core/TicketReader;
.super Ljava/lang/Object;
.source "TicketReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/TicketReader$Glyph;,
        Lcom/cq/duel/core/TicketReader$Observation;,
        Lcom/cq/duel/core/TicketReader$Box;
    }
.end annotation


# static fields
.field private static final CUTOFFS:[I

.field private static final UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;


# instance fields
.field private final digitGlyphs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/duel/core/TicketReader$Glyph;",
            ">;"
        }
    .end annotation
.end field

.field private final labels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final suffix:Lcom/cq/duel/core/TicketReader$Glyph;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    const/16 v0, 0x7d

    const/16 v1, 0x96

    const/16 v2, 0x64

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/cq/duel/core/TicketReader;->CUTOFFS:[I

    .line 41
    new-instance v0, Lcom/cq/duel/core/TicketReader$Observation;

    sget-object v1, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/cq/duel/core/TicketReader$Observation;-><init>(Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;Lcom/cq/duel/core/TicketReader$1;)V

    sput-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-void
.end method

.method public constructor <init>(Lcom/cq/duel/core/Vision$AssetSource;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/duel/core/TicketReader;->digitGlyphs:Ljava/util/List;

    .line 11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/duel/core/TicketReader;->labels:Ljava/util/List;

    .line 15
    nop

    .line 16
    new-instance v0, Ljava/io/DataInputStream;

    const-string v1, "vision/tickets.bin"

    invoke-interface {p1, v1}, Lcom/cq/duel/core/Vision$AssetSource;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 17
    :try_start_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    const v1, 0x43515431

    if-ne p1, v1, :cond_a

    .line 18
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    .line 19
    const/16 v1, 0xb

    if-lt p1, v1, :cond_9

    const/16 v1, 0x40

    if-gt p1, v1, :cond_9

    .line 20
    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :goto_0
    if-ge v4, p1, :cond_5

    .line 21
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    .line 22
    const/4 v8, 0x1

    if-lt v6, v8, :cond_4

    if-lt v7, v8, :cond_4

    if-gt v6, v1, :cond_4

    if-gt v7, v1, :cond_4

    .line 23
    mul-int v9, v6, v7

    new-array v10, v9, [Z

    .line 24
    move v11, v2

    :goto_1
    if-ge v11, v9, :cond_1

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v12

    if-eqz v12, :cond_0

    move v12, v8

    goto :goto_2

    :cond_0
    move v12, v2

    :goto_2
    aput-boolean v12, v10, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 25
    :cond_1
    new-instance v9, Lcom/cq/duel/core/TicketReader$Glyph;

    invoke-direct {v9, v6, v7, v10}, Lcom/cq/duel/core/TicketReader$Glyph;-><init>(II[Z)V

    .line 26
    const-string v6, "/6"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v3, v9

    goto :goto_3

    .line 27
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v8, :cond_3

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x30

    if-lt v6, v7, :cond_3

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v8, 0x39

    if-gt v6, v8, :cond_3

    iget-object v6, p0, Lcom/cq/duel/core/TicketReader;->digitGlyphs:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, p0, Lcom/cq/duel/core/TicketReader;->labels:Ljava/util/List;

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    sub-int/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 28
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Unknown ticket glyph"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 22
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid ticket glyph"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    :cond_5
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 31
    nop

    :goto_4
    const/16 p1, 0xa

    if-ge v2, p1, :cond_7

    iget-object p1, p0, Lcom/cq/duel/core/TicketReader;->labels:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Missing ticket digit"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 32
    :cond_7
    if-eqz v3, :cond_8

    .line 33
    iput-object v3, p0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    .line 34
    return-void

    .line 32
    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Missing ticket context"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 19
    :cond_9
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid ticket glyph count"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 17
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Unsupported ticket asset"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 16
    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
.end method

.method static synthetic access$100(I)Z
    .locals 0

    .line 9
    invoke-static {p0}, Lcom/cq/duel/core/TicketReader;->pale(I)Z

    move-result p0

    return p0
.end method

.method private static bounds(Lcom/cq/duel/core/Pixels;IIIII)Lcom/cq/duel/core/TicketReader$Box;
    .locals 5

    .line 190
    nop

    .line 191
    move v0, p2

    move v1, p4

    :goto_0
    if-ge p2, p4, :cond_2

    move v2, p1

    :goto_1
    if-ge v2, p3, :cond_1

    iget-object v3, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v4, p0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v4, p2

    add-int/2addr v4, v2

    aget v3, v3, v4

    invoke-static {v3, p5}, Lcom/cq/duel/core/TicketReader;->pale(II)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v3, p2, 0x1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 192
    :cond_2
    new-instance p0, Lcom/cq/duel/core/TicketReader$Box;

    invoke-direct {p0, p1, v1, p3, v0}, Lcom/cq/duel/core/TicketReader$Box;-><init>(IIII)V

    return-object p0
.end method

.method private static boxes(Lcom/cq/duel/core/Pixels;IIIIII)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/duel/core/Pixels;",
            "IIIIII)",
            "Ljava/util/List<",
            "Lcom/cq/duel/core/TicketReader$Box;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 181
    const/4 v1, -0x1

    move v3, v1

    move v8, v3

    :goto_0
    const/4 v2, 0x1

    if-ge p1, p3, :cond_5

    .line 182
    move v4, p2

    :goto_1
    if-ge v4, p4, :cond_1

    iget-object v5, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v6, p0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v6, v4

    add-int/2addr v6, p1

    aget v5, v5, v6

    invoke-static {v5, p5}, Lcom/cq/duel/core/TicketReader;->pale(II)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 183
    :goto_2
    if-eqz v2, :cond_3

    if-gez v3, :cond_2

    move v3, p1

    :cond_2
    move v8, p1

    goto :goto_3

    .line 184
    :cond_3
    if-ltz v3, :cond_4

    sub-int v2, p1, v8

    if-le v2, p6, :cond_4

    add-int/lit8 v5, v8, 0x1

    move-object v2, p0

    move v4, p2

    move v6, p4

    move v7, p5

    invoke-static/range {v2 .. v7}, Lcom/cq/duel/core/TicketReader;->bounds(Lcom/cq/duel/core/Pixels;IIIII)Lcom/cq/duel/core/TicketReader$Box;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v1

    .line 181
    :cond_4
    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 186
    :cond_5
    if-ltz v3, :cond_6

    add-int/lit8 v5, v8, 0x1

    move-object v2, p0

    move v4, p2

    move v6, p4

    move v7, p5

    invoke-static/range {v2 .. v7}, Lcom/cq/duel/core/TicketReader;->bounds(Lcom/cq/duel/core/Pixels;IIIII)Lcom/cq/duel/core/TicketReader$Box;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    :cond_6
    return-object v0
.end method

.method private static crop(Lcom/cq/duel/core/Pixels;Lcom/cq/duel/core/TicketReader$Box;I)Lcom/cq/duel/core/TicketReader$Glyph;
    .locals 8

    .line 195
    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v0

    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [Z

    .line 196
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v3

    if-ge v2, v3, :cond_1

    move v3, v1

    :goto_1
    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v4

    if-ge v3, v4, :cond_0

    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v4

    mul-int/2addr v4, v2

    add-int/2addr v4, v3

    iget-object v5, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v6, p1, Lcom/cq/duel/core/TicketReader$Box;->y:I

    add-int/2addr v6, v2

    iget v7, p0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v6, v7

    iget v7, p1, Lcom/cq/duel/core/TicketReader$Box;->x:I

    add-int/2addr v6, v7

    add-int/2addr v6, v3

    aget v5, v5, v6

    invoke-static {v5, p2}, Lcom/cq/duel/core/TicketReader;->pale(II)Z

    move-result v5

    aput-boolean v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 197
    :cond_1
    new-instance p0, Lcom/cq/duel/core/TicketReader$Glyph;

    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result p2

    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result p1

    invoke-direct {p0, p2, p1, v0}, Lcom/cq/duel/core/TicketReader$Glyph;-><init>(II[Z)V

    return-object p0
.end method

.method private static iconRight(Lcom/cq/duel/core/Pixels;IIID)I
    .locals 21

    .line 161
    move-object/from16 v0, p0

    const-wide v1, 0x4062c00000000000L    # 150.0

    mul-double v1, v1, p4

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    sub-int v1, p1, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 162
    const-wide/high16 v3, 0x4028000000000000L    # 12.0

    mul-double v3, v3, p4

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    sub-int v5, p1, v5

    .line 163
    const-wide/high16 v6, 0x4020000000000000L    # 8.0

    mul-double v6, v6, p4

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    sub-int v6, p2, v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v7, v0, Lcom/cq/duel/core/Pixels;->height:I

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    mul-double v8, v8, p4

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    add-int v8, p3, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 164
    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    :goto_0
    if-ge v1, v5, :cond_8

    .line 165
    nop

    .line 166
    move v15, v2

    move v14, v6

    :goto_1
    if-ge v14, v7, :cond_3

    .line 167
    iget-object v2, v0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v8, v0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v8, v14

    add-int/2addr v8, v1

    aget v2, v2, v8

    shr-int/lit8 v8, v2, 0x10

    and-int/lit16 v8, v8, 0xff

    shr-int/lit8 v12, v2, 0x8

    and-int/lit16 v12, v12, 0xff

    and-int/lit16 v2, v2, 0xff

    .line 168
    const/16 v13, 0x73

    if-le v12, v13, :cond_0

    const/16 v13, 0x4b

    if-le v8, v13, :cond_0

    int-to-double v12, v12

    move/from16 v16, v5

    move/from16 v17, v6

    int-to-double v5, v8

    const-wide v18, 0x3fee147ae147ae14L    # 0.94

    mul-double v18, v18, v5

    cmpl-double v8, v12, v18

    if-lez v8, :cond_1

    move/from16 v18, v7

    int-to-double v7, v2

    const-wide v19, 0x3ff6666666666666L    # 1.4

    mul-double v19, v19, v7

    cmpl-double v2, v12, v19

    if-lez v2, :cond_2

    const-wide v12, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v7, v12

    cmpl-double v2, v5, v7

    if-lez v2, :cond_2

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_0
    move/from16 v16, v5

    move/from16 v17, v6

    :cond_1
    move/from16 v18, v7

    .line 166
    :cond_2
    :goto_2
    add-int/lit8 v14, v14, 0x1

    move/from16 v5, v16

    move/from16 v6, v17

    move/from16 v7, v18

    const/4 v2, 0x0

    goto :goto_1

    .line 170
    :cond_3
    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double v5, v5, p4

    double-to-int v2, v5

    const/4 v7, 0x2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-lt v15, v2, :cond_5

    if-gez v9, :cond_4

    move v9, v1

    :cond_4
    move v10, v1

    goto :goto_3

    .line 171
    :cond_5
    if-ltz v9, :cond_7

    sub-int v2, v1, v10

    int-to-double v7, v2

    cmpl-double v2, v7, v5

    if-lez v2, :cond_7

    .line 172
    sub-int v2, v10, v9

    int-to-double v5, v2

    cmpl-double v2, v5, v3

    if-ltz v2, :cond_6

    const-wide/high16 v7, 0x4043000000000000L    # 38.0

    mul-double v7, v7, p4

    cmpg-double v2, v5, v7

    if-gtz v2, :cond_6

    add-int/lit8 v2, v10, 0x1

    move v11, v2

    .line 173
    :cond_6
    const/4 v9, -0x1

    .line 164
    :cond_7
    :goto_3
    add-int/lit8 v1, v1, 0x1

    move/from16 v5, v16

    move/from16 v6, v17

    move/from16 v7, v18

    const/4 v2, 0x0

    goto/16 :goto_0

    .line 176
    :cond_8
    if-ltz v9, :cond_9

    sub-int v0, v10, v9

    int-to-double v0, v0

    cmpl-double v2, v0, v3

    if-ltz v2, :cond_9

    const-wide/high16 v2, 0x4043000000000000L    # 38.0

    mul-double v2, v2, p4

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_9

    add-int/lit8 v11, v10, 0x1

    .line 177
    :cond_9
    return v11
.end method

.method private static locatingBand(Lcom/cq/duel/core/Pixels;D)Lcom/cq/duel/core/Pixels;
    .locals 24

    .line 143
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cq/duel/core/Pixels;->width:I

    int-to-double v1, v1

    div-double v1, v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    .line 144
    mul-int/lit8 v2, v1, 0x2a

    new-array v2, v2, [I

    .line 145
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x2a

    if-ge v4, v5, :cond_2

    move v5, v3

    :goto_1
    if-ge v5, v1, :cond_1

    .line 146
    int-to-double v6, v5

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    mul-double v6, v6, p1

    sub-double/2addr v6, v8

    int-to-double v10, v4

    add-double/2addr v10, v8

    mul-double v10, v10, p1

    sub-double/2addr v10, v8

    .line 147
    iget v8, v0, Lcom/cq/duel/core/Pixels;->width:I

    add-int/lit8 v8, v8, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v9, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 148
    iget v9, v0, Lcom/cq/duel/core/Pixels;->height:I

    add-int/lit8 v9, v9, -0x1

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v12, v12

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 149
    iget v12, v0, Lcom/cq/duel/core/Pixels;->width:I

    add-int/lit8 v12, v12, -0x1

    add-int/lit8 v13, v8, 0x1

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v13, v0, Lcom/cq/duel/core/Pixels;->height:I

    add-int/lit8 v13, v13, -0x1

    add-int/lit8 v14, v9, 0x1

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 150
    int-to-double v14, v8

    sub-double/2addr v6, v14

    const-wide/16 v14, 0x0

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    move/from16 v16, v4

    int-to-double v3, v9

    sub-double/2addr v10, v3

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .line 151
    const/high16 v10, -0x1000000

    const/4 v11, 0x0

    :goto_2
    const/16 v14, 0x10

    if-gt v11, v14, :cond_0

    .line 152
    iget-object v14, v0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v15, v0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v15, v9

    add-int/2addr v15, v8

    aget v14, v14, v15

    shr-int/2addr v14, v11

    and-int/lit16 v14, v14, 0xff

    int-to-double v14, v14

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    sub-double v19, v17, v6

    mul-double v14, v14, v19

    move-object/from16 v21, v2

    iget-object v2, v0, Lcom/cq/duel/core/Pixels;->argb:[I

    move/from16 v22, v5

    iget v5, v0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v5, v9

    add-int/2addr v5, v12

    aget v2, v2, v5

    shr-int/2addr v2, v11

    and-int/lit16 v2, v2, 0xff

    move/from16 v23, v1

    int-to-double v1, v2

    mul-double/2addr v1, v6

    add-double/2addr v14, v1

    .line 153
    iget-object v1, v0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v2, v0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v2, v13

    add-int/2addr v2, v8

    aget v1, v1, v2

    shr-int/2addr v1, v11

    and-int/lit16 v1, v1, 0xff

    int-to-double v1, v1

    mul-double v1, v1, v19

    iget-object v5, v0, Lcom/cq/duel/core/Pixels;->argb:[I

    move/from16 v19, v8

    iget v8, v0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v8, v13

    add-int/2addr v8, v12

    aget v5, v5, v8

    shr-int/2addr v5, v11

    and-int/lit16 v5, v5, 0xff

    move/from16 v20, v9

    int-to-double v8, v5

    mul-double/2addr v8, v6

    add-double/2addr v1, v8

    .line 154
    sub-double v17, v17, v3

    mul-double v14, v14, v17

    mul-double/2addr v1, v3

    add-double/2addr v14, v1

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    shl-int/2addr v1, v11

    or-int/2addr v10, v1

    .line 151
    add-int/lit8 v11, v11, 0x8

    move/from16 v8, v19

    move/from16 v9, v20

    move-object/from16 v2, v21

    move/from16 v5, v22

    move/from16 v1, v23

    goto :goto_2

    .line 156
    :cond_0
    move/from16 v23, v1

    move-object/from16 v21, v2

    move/from16 v22, v5

    mul-int v4, v16, v23

    add-int v4, v4, v22

    aput v10, v21, v4

    .line 145
    add-int/lit8 v5, v22, 0x1

    move/from16 v4, v16

    const/4 v3, 0x0

    goto/16 :goto_1

    :cond_1
    move/from16 v23, v1

    move-object/from16 v21, v2

    move/from16 v16, v4

    add-int/lit8 v4, v16, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 158
    :cond_2
    move/from16 v23, v1

    move-object/from16 v21, v2

    new-instance v0, Lcom/cq/duel/core/Pixels;

    invoke-direct {v0, v1, v5, v2}, Lcom/cq/duel/core/Pixels;-><init>(II[I)V

    return-object v0
.end method

.method private locatingContext(Lcom/cq/duel/core/Pixels;II)Z
    .locals 8

    .line 137
    add-int/lit8 v1, p2, -0x1

    add-int/lit8 v2, p3, -0x2

    iget-object v0, p0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget v0, v0, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    add-int/2addr p2, v0

    const/4 v7, 0x1

    add-int/lit8 v3, p2, 0x1

    iget-object p2, p0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget p2, p2, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    add-int/2addr p3, p2

    const/4 p2, 0x2

    add-int/lit8 v4, p3, 0x2

    const/16 v5, 0x96

    const/4 v6, 0x1

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Lcom/cq/duel/core/TicketReader;->boxes(Lcom/cq/duel/core/Pixels;IIIIII)Ljava/util/List;

    move-result-object p1

    .line 138
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/4 v0, 0x0

    if-ne p3, p2, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {p3}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result p3

    const/4 v1, 0x7

    if-lt p3, v1, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {p3}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result p3

    const/16 v2, 0xe

    if-gt p3, v2, :cond_0

    .line 139
    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {p3}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result p3

    if-lt p3, v1, :cond_0

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {p3}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result p3

    if-gt p3, v2, :cond_0

    .line 140
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {p3}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result p3

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {p1}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result p1

    sub-int/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, p2, :cond_0

    goto :goto_0

    :cond_0
    move v7, v0

    .line 138
    :goto_0
    return v7
.end method

.method private static pale(I)Z
    .locals 1

    .line 199
    const/16 v0, 0x96

    invoke-static {p0, v0}, Lcom/cq/duel/core/TicketReader;->pale(II)Z

    move-result p0

    return p0
.end method

.method private static pale(II)Z
    .locals 3

    .line 201
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 202
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-le v2, p1, :cond_0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int/2addr p1, p0

    const/16 p0, 0x5a

    if-ge p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public observe(Lcom/cq/duel/core/Pixels;)Lcom/cq/duel/core/TicketReader$Observation;
    .locals 1

    .line 44
    if-nez p1, :cond_0

    sget-object p1, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/cq/duel/core/Pixels;->height:I

    invoke-virtual {p0, p1, v0}, Lcom/cq/duel/core/TicketReader;->observeBand(Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/TicketReader$Observation;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public observeBand(Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/TicketReader$Observation;
    .locals 33

    .line 47
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v1, p2

    if-eqz v8, :cond_33

    iget v2, v8, Lcom/cq/duel/core/Pixels;->width:I

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_33

    const/16 v2, 0x64

    if-lt v1, v2, :cond_33

    iget v2, v8, Lcom/cq/duel/core/Pixels;->height:I

    const/4 v9, 0x1

    if-lt v2, v9, :cond_33

    iget-object v2, v8, Lcom/cq/duel/core/Pixels;->argb:[I

    if-eqz v2, :cond_33

    iget v2, v8, Lcom/cq/duel/core/Pixels;->width:I

    int-to-long v2, v2

    iget v4, v8, Lcom/cq/duel/core/Pixels;->height:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    iget-object v4, v8, Lcom/cq/duel/core/Pixels;->argb:[I

    array-length v4, v4

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    goto/16 :goto_19

    .line 49
    :cond_0
    int-to-double v1, v1

    const-wide v3, 0x4080e00000000000L    # 540.0

    div-double v10, v1, v3

    .line 50
    iget v1, v8, Lcom/cq/duel/core/Pixels;->height:I

    int-to-double v1, v1

    const-wide/high16 v3, 0x4044000000000000L    # 40.0

    mul-double/2addr v3, v10

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 51
    :cond_1
    invoke-static {v8, v10, v11}, Lcom/cq/duel/core/TicketReader;->locatingBand(Lcom/cq/duel/core/Pixels;D)Lcom/cq/duel/core/Pixels;

    move-result-object v7

    .line 52
    nop

    .line 53
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 55
    const-wide v13, 0x3fd0a3d70a3d70a4L    # 0.26

    const/16 v1, 0xc

    move v5, v1

    move-wide v3, v13

    const/4 v1, -0x1

    const/4 v2, -0x1

    :goto_0
    const/16 v6, 0x1b

    const/4 v15, 0x2

    if-gt v5, v6, :cond_5

    iget v6, v7, Lcom/cq/duel/core/Pixels;->width:I

    move-wide/from16 v16, v10

    int-to-double v9, v6

    const-wide v18, 0x3fe3333333333333L    # 0.6

    mul-double v9, v9, v18

    double-to-int v6, v9

    move v9, v1

    move v10, v2

    move-wide/from16 v18, v3

    move v11, v6

    :goto_1
    iget v1, v7, Lcom/cq/duel/core/Pixels;->width:I

    iget-object v2, v0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget v2, v2, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0xf

    if-gt v11, v1, :cond_4

    .line 56
    iget-object v1, v0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    invoke-virtual {v1, v7, v11, v5}, Lcom/cq/duel/core/TicketReader$Glyph;->error(Lcom/cq/duel/core/Pixels;II)D

    move-result-wide v20

    .line 57
    cmpg-double v1, v20, v13

    if-gez v1, :cond_2

    invoke-direct {v0, v7, v11, v5}, Lcom/cq/duel/core/TicketReader;->locatingContext(Lcom/cq/duel/core/Pixels;II)Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v3, v5, -0x2

    iget-object v1, v0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget v1, v1, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    add-int/2addr v1, v5

    add-int/lit8 v4, v1, 0x2

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    move-object v1, v7

    move v2, v11

    move v13, v5

    move-wide/from16 v5, v22

    invoke-static/range {v1 .. v6}, Lcom/cq/duel/core/TicketReader;->iconRight(Lcom/cq/duel/core/Pixels;IIID)I

    move-result v1

    if-lez v1, :cond_3

    .line 58
    filled-new-array {v11, v13}, [I

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    cmpg-double v1, v20, v18

    if-gez v1, :cond_3

    move v9, v11

    move v10, v13

    move-wide/from16 v18, v20

    goto :goto_2

    .line 57
    :cond_2
    move v13, v5

    .line 55
    :cond_3
    :goto_2
    add-int/lit8 v11, v11, 0x1

    move v5, v13

    const-wide v13, 0x3fd0a3d70a3d70a4L    # 0.26

    goto :goto_1

    :cond_4
    move v13, v5

    add-int/lit8 v5, v13, 0x1

    move v1, v9

    move v2, v10

    move-wide/from16 v10, v16

    move-wide/from16 v3, v18

    const/4 v9, 0x1

    const-wide v13, 0x3fd0a3d70a3d70a4L    # 0.26

    goto :goto_0

    .line 62
    :cond_5
    move-wide/from16 v16, v10

    if-gez v1, :cond_6

    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 63
    :cond_6
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v9, 0x0

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v9

    sub-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget-object v5, v0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget v5, v5, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    if-le v4, v5, :cond_7

    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 64
    :cond_8
    add-int/lit8 v3, v1, -0x1

    int-to-double v3, v3

    mul-double v3, v3, v16

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget-object v4, v0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget v4, v4, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    add-int/2addr v1, v4

    const/4 v4, 0x1

    add-int/2addr v1, v4

    int-to-double v4, v1

    mul-double v4, v4, v16

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 65
    add-int/lit8 v1, v2, -0x2

    int-to-double v5, v1

    mul-double v5, v5, v16

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v10, v5

    iget-object v1, v0, Lcom/cq/duel/core/TicketReader;->suffix:Lcom/cq/duel/core/TicketReader$Glyph;

    iget v1, v1, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    add-int/2addr v2, v1

    add-int/2addr v2, v15

    int-to-double v1, v2

    mul-double v1, v1, v16

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v11, v1

    .line 66
    if-ltz v3, :cond_32

    iget v1, v8, Lcom/cq/duel/core/Pixels;->width:I

    if-gt v4, v1, :cond_32

    if-ltz v10, :cond_32

    iget v1, v8, Lcom/cq/duel/core/Pixels;->height:I

    if-le v11, v1, :cond_9

    goto/16 :goto_18

    .line 67
    :cond_9
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v6, 0x96

    move-object/from16 v1, p1

    move v2, v3

    move v3, v10

    move v5, v11

    invoke-static/range {v1 .. v7}, Lcom/cq/duel/core/TicketReader;->boxes(Lcom/cq/duel/core/Pixels;IIIIII)Ljava/util/List;

    move-result-object v1

    .line 68
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v2, v15, :cond_a

    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 69
    :cond_a
    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/cq/duel/core/TicketReader$Box;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/cq/duel/core/TicketReader$Box;

    .line 70
    invoke-virtual {v12}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v1

    int-to-double v1, v1

    const-wide/high16 v3, 0x401c000000000000L    # 7.0

    mul-double v18, v16, v3

    cmpg-double v1, v1, v18

    if-ltz v1, :cond_31

    invoke-virtual {v12}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v1

    int-to-double v1, v1

    const-wide/high16 v3, 0x402c000000000000L    # 14.0

    mul-double v20, v16, v3

    cmpl-double v1, v1, v20

    if-gtz v1, :cond_31

    invoke-virtual {v13}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v1

    int-to-double v1, v1

    cmpg-double v1, v1, v18

    if-ltz v1, :cond_31

    invoke-virtual {v13}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v1

    int-to-double v1, v1

    cmpl-double v1, v1, v20

    if-gtz v1, :cond_31

    .line 71
    invoke-virtual {v12}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v1

    invoke-virtual {v13}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double v22, v16, v3

    cmpl-double v1, v1, v22

    if-gtz v1, :cond_31

    iget v1, v13, Lcom/cq/duel/core/TicketReader$Box;->x:I

    invoke-virtual {v12}, Lcom/cq/duel/core/TicketReader$Box;->end()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-double v1, v1

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    mul-double v24, v16, v3

    cmpl-double v1, v1, v24

    if-lez v1, :cond_b

    goto/16 :goto_17

    .line 73
    :cond_b
    iget v2, v12, Lcom/cq/duel/core/TicketReader$Box;->x:I

    move-object/from16 v1, p1

    move v3, v10

    move v4, v11

    move-wide/from16 v5, v16

    invoke-static/range {v1 .. v6}, Lcom/cq/duel/core/TicketReader;->iconRight(Lcom/cq/duel/core/Pixels;IIID)I

    move-result v1

    .line 74
    if-ltz v1, :cond_30

    iget v2, v12, Lcom/cq/duel/core/TicketReader$Box;->x:I

    sub-int/2addr v2, v1

    int-to-double v2, v2

    const-wide/high16 v4, 0x4028000000000000L    # 12.0

    mul-double v4, v4, v16

    cmpg-double v2, v2, v4

    if-gez v2, :cond_c

    goto/16 :goto_16

    .line 75
    :cond_c
    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    mul-double v2, v2, v16

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v3, 0x3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int v14, v1, v2

    .line 76
    iget v1, v12, Lcom/cq/duel/core/TicketReader$Box;->x:I

    const/4 v2, 0x1

    add-int/lit8 v4, v1, -0x1

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v1, v5

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v6, 0x96

    move-object/from16 v1, p1

    move v2, v14

    move v3, v10

    move v5, v11

    invoke-static/range {v1 .. v7}, Lcom/cq/duel/core/TicketReader;->boxes(Lcom/cq/duel/core/Pixels;IIIIII)Ljava/util/List;

    move-result-object v1

    .line 77
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x9

    if-le v2, v3, :cond_d

    goto/16 :goto_15

    .line 78
    :cond_d
    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cq/duel/core/TicketReader$Box;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/duel/core/TicketReader$Box;

    .line 79
    iget v2, v2, Lcom/cq/duel/core/TicketReader$Box;->x:I

    sub-int/2addr v2, v14

    int-to-double v4, v2

    cmpg-double v2, v4, v22

    if-ltz v2, :cond_2e

    iget v2, v12, Lcom/cq/duel/core/TicketReader$Box;->x:I

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketReader$Box;->end()I

    move-result v4

    sub-int/2addr v2, v4

    int-to-double v4, v2

    cmpg-double v2, v4, v16

    if-ltz v2, :cond_2e

    iget v2, v12, Lcom/cq/duel/core/TicketReader$Box;->x:I

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketReader$Box;->end()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-double v2, v2

    cmpl-double v2, v2, v24

    if-lez v2, :cond_e

    goto/16 :goto_14

    .line 80
    :cond_e
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/duel/core/TicketReader$Box;

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v4

    int-to-double v4, v4

    cmpg-double v4, v4, v22

    if-ltz v4, :cond_10

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketReader$Box;->w()I

    move-result v4

    int-to-double v4, v4

    cmpl-double v4, v4, v20

    if-gtz v4, :cond_10

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v4

    int-to-double v4, v4

    cmpg-double v4, v4, v18

    if-ltz v4, :cond_10

    iget v4, v3, Lcom/cq/duel/core/TicketReader$Box;->y:I

    iget v5, v13, Lcom/cq/duel/core/TicketReader$Box;->y:I

    sub-int/2addr v4, v5

    .line 81
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-double v4, v4

    cmpl-double v4, v4, v22

    if-gtz v4, :cond_10

    invoke-virtual {v3}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v3

    invoke-virtual {v13}, Lcom/cq/duel/core/TicketReader$Box;->h()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-double v3, v3

    cmpl-double v3, v3, v22

    if-lez v3, :cond_f

    goto :goto_4

    .line 80
    :cond_f
    goto :goto_3

    .line 81
    :cond_10
    :goto_4
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 82
    :cond_11
    sget-object v2, Lcom/cq/duel/core/TicketReader;->CUTOFFS:[I

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/Integer;

    .line 83
    sget-object v3, Lcom/cq/duel/core/TicketReader;->CUTOFFS:[I

    array-length v3, v3

    new-array v3, v3, [Lcom/cq/duel/core/TicketState;

    .line 84
    move v4, v9

    :goto_5
    sget-object v5, Lcom/cq/duel/core/TicketReader;->CUTOFFS:[I

    array-length v5, v5

    if-ge v4, v5, :cond_26

    .line 85
    sget-object v5, Lcom/cq/duel/core/TicketReader;->CUTOFFS:[I

    aget v5, v5, v4

    .line 86
    invoke-static {v8, v13, v5}, Lcom/cq/duel/core/TicketReader;->crop(Lcom/cq/duel/core/Pixels;Lcom/cq/duel/core/TicketReader$Box;I)Lcom/cq/duel/core/TicketReader$Glyph;

    move-result-object v6

    .line 87
    sget-object v7, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    .line 88
    move v12, v9

    move v14, v12

    const/4 v10, 0x1

    const/4 v11, 0x1

    :goto_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v15

    if-ge v12, v15, :cond_23

    .line 89
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cq/duel/core/TicketReader$Box;

    invoke-static {v8, v15, v5}, Lcom/cq/duel/core/TicketReader;->crop(Lcom/cq/duel/core/Pixels;Lcom/cq/duel/core/TicketReader$Box;I)Lcom/cq/duel/core/TicketReader$Glyph;

    move-result-object v15

    .line 90
    iget v9, v15, Lcom/cq/duel/core/TicketReader$Glyph;->w:I

    move-object/from16 v18, v7

    int-to-double v7, v9

    iget v9, v15, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    move/from16 v19, v10

    int-to-double v9, v9

    div-double/2addr v7, v9

    const-wide v9, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double v7, v7, v9

    if-lez v7, :cond_12

    iget v7, v15, Lcom/cq/duel/core/TicketReader$Glyph;->count:I

    int-to-double v7, v7

    iget-object v9, v15, Lcom/cq/duel/core/TicketReader$Glyph;->ink:[Z

    array-length v9, v9

    int-to-double v9, v9

    const-wide v20, 0x3feccccccccccccdL    # 0.9

    mul-double v9, v9, v20

    cmpl-double v7, v7, v9

    if-lez v7, :cond_12

    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move/from16 v25, v4

    move-object v0, v13

    move v9, v14

    const/4 v10, 0x0

    const/4 v11, 0x0

    goto/16 :goto_10

    .line 91
    :cond_12
    nop

    .line 92
    const/16 v7, 0xa

    new-array v8, v7, [D

    .line 93
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v8, v9, v10}, Ljava/util/Arrays;->fill([DD)V

    .line 94
    const/4 v9, 0x0

    :goto_7
    iget-object v10, v0, Lcom/cq/duel/core/TicketReader;->digitGlyphs:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_13

    .line 95
    iget-object v10, v0, Lcom/cq/duel/core/TicketReader;->labels:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 96
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    aget-wide v2, v8, v10

    iget-object v7, v0, Lcom/cq/duel/core/TicketReader;->digitGlyphs:Ljava/util/List;

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/duel/core/TicketReader$Glyph;

    move/from16 v25, v4

    move/from16 v26, v5

    invoke-virtual {v7, v15}, Lcom/cq/duel/core/TicketReader$Glyph;->error(Lcom/cq/duel/core/TicketReader$Glyph;)D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    aput-wide v2, v8, v10

    .line 94
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    move/from16 v4, v25

    move/from16 v5, v26

    const/16 v7, 0xa

    goto :goto_7

    .line 100
    :cond_13
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move/from16 v25, v4

    move/from16 v26, v5

    invoke-virtual {v6, v15}, Lcom/cq/duel/core/TicketReader$Glyph;->error(Lcom/cq/duel/core/TicketReader$Glyph;)D

    move-result-wide v2

    .line 104
    iget v4, v15, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    const/16 v5, 0xb

    if-lt v4, v5, :cond_14

    iget v4, v6, Lcom/cq/duel/core/TicketReader$Glyph;->h:I

    if-lt v4, v5, :cond_14

    const-wide v4, 0x3fb47ae147ae147bL    # 0.08

    cmpg-double v4, v2, v4

    if-gez v4, :cond_14

    const/4 v4, 0x6

    aget-wide v9, v8, v4

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    aput-wide v2, v8, v4

    .line 105
    :cond_14
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const-wide v9, 0x3fd3333333333333L    # 0.3

    :goto_8
    const/16 v7, 0xa

    if-ge v4, v7, :cond_16

    .line 106
    move-object v15, v6

    aget-wide v6, v8, v4

    .line 107
    cmpg-double v29, v6, v9

    if-gez v29, :cond_15

    move v5, v4

    move-wide v2, v9

    move-wide v9, v6

    goto :goto_9

    .line 108
    :cond_15
    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    .line 105
    :goto_9
    add-int/lit8 v4, v4, 0x1

    move-object v6, v15

    goto :goto_8

    .line 110
    :cond_16
    move-object v15, v6

    .line 111
    const/4 v4, 0x1

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    :goto_a
    const/16 v0, 0xa

    if-ge v4, v0, :cond_17

    move-object v0, v13

    move/from16 v20, v14

    aget-wide v13, v8, v4

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    add-int/lit8 v4, v4, 0x1

    move-object v13, v0

    move/from16 v14, v20

    move-object/from16 v0, p0

    goto :goto_a

    .line 112
    :cond_17
    move-object v0, v13

    move/from16 v20, v14

    sget-object v4, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    .line 113
    const/4 v13, 0x0

    aget-wide v29, v8, v13

    const-wide v27, 0x3fd3333333333333L    # 0.3

    cmpg-double v14, v29, v27

    const-wide v29, 0x3fa70a3d70a3d70aL    # 0.045

    if-gez v14, :cond_18

    aget-wide v31, v8, v13

    sub-double v13, v6, v31

    cmpl-double v13, v13, v29

    if-ltz v13, :cond_18

    sget-object v4, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    goto :goto_b

    .line 114
    :cond_18
    const-wide v13, 0x3fd3333333333333L    # 0.3

    cmpg-double v21, v6, v13

    if-gez v21, :cond_19

    const/4 v13, 0x0

    aget-wide v31, v8, v13

    sub-double v31, v31, v6

    cmpl-double v13, v31, v29

    if-ltz v13, :cond_19

    sget-object v4, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    .line 115
    :cond_19
    :goto_b
    if-nez v12, :cond_1a

    move-object/from16 v18, v4

    .line 118
    :cond_1a
    move-object/from16 v21, v15

    const/4 v13, 0x0

    aget-wide v14, v8, v13

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    const-wide v13, 0x3fd3333333333333L    # 0.3

    cmpl-double v6, v6, v13

    if-gez v6, :cond_1b

    if-nez v12, :cond_1c

    sget-object v6, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    if-eq v4, v6, :cond_1b

    .line 119
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_1c

    sget-object v6, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    if-ne v4, v6, :cond_1c

    :cond_1b
    const/4 v11, 0x0

    .line 120
    :cond_1c
    if-ltz v5, :cond_21

    sub-double/2addr v2, v9

    cmpg-double v2, v2, v29

    if-ltz v2, :cond_21

    if-nez v12, :cond_1e

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1e

    if-eqz v5, :cond_1d

    goto :goto_c

    :cond_1d
    move/from16 v9, v20

    goto :goto_d

    :cond_1e
    :goto_c
    if-ltz v5, :cond_1f

    const v2, 0x7fffffff

    sub-int/2addr v2, v5

    const/16 v3, 0xa

    div-int/2addr v2, v3

    move/from16 v9, v20

    if-le v9, v2, :cond_20

    goto :goto_d

    :cond_1f
    move/from16 v9, v20

    .line 122
    :cond_20
    move/from16 v10, v19

    goto :goto_e

    .line 120
    :cond_21
    move/from16 v9, v20

    .line 121
    :goto_d
    const/4 v10, 0x0

    .line 122
    :goto_e
    if-eqz v10, :cond_22

    mul-int/lit8 v14, v9, 0xa

    add-int/2addr v14, v5

    goto :goto_f

    :cond_22
    move v14, v9

    .line 88
    :goto_f
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v8, p1

    move-object v13, v0

    move-object/from16 v7, v18

    move-object/from16 v6, v21

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    move/from16 v4, v25

    move/from16 v5, v26

    const/4 v9, 0x0

    const/4 v15, 0x2

    move-object/from16 v0, p0

    goto/16 :goto_6

    :cond_23
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move/from16 v25, v4

    move-object/from16 v18, v7

    move/from16 v19, v10

    move-object v0, v13

    move v9, v14

    .line 124
    :goto_10
    if-eqz v10, :cond_24

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v22, v25

    .line 125
    :cond_24
    if-eqz v11, :cond_25

    move-object/from16 v7, v18

    goto :goto_11

    :cond_25
    sget-object v7, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    :goto_11
    aput-object v7, v23, v25

    .line 84
    add-int/lit8 v4, v25, 0x1

    move-object/from16 v8, p1

    move-object v13, v0

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    const/4 v9, 0x0

    const/4 v15, 0x2

    move-object/from16 v0, p0

    goto/16 :goto_5

    .line 127
    :cond_26
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    sget-object v0, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    .line 128
    const/4 v1, 0x0

    aget-object v2, v23, v1

    sget-object v3, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    if-eq v2, v3, :cond_28

    aget-object v2, v23, v1

    const/4 v3, 0x1

    aget-object v4, v23, v3

    if-eq v2, v4, :cond_27

    aget-object v2, v23, v1

    const/4 v3, 0x2

    aget-object v4, v23, v3

    if-ne v2, v4, :cond_28

    :cond_27
    aget-object v0, v23, v1

    goto :goto_12

    .line 129
    :cond_28
    const/4 v1, 0x1

    aget-object v2, v23, v1

    sget-object v3, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    if-eq v2, v3, :cond_29

    aget-object v2, v23, v1

    const/4 v3, 0x2

    aget-object v4, v23, v3

    if-ne v2, v4, :cond_29

    aget-object v0, v23, v1

    .line 130
    :cond_29
    :goto_12
    nop

    .line 131
    const/4 v1, 0x0

    aget-object v2, v22, v1

    const/4 v3, 0x0

    if-eqz v2, :cond_2b

    aget-object v2, v22, v1

    const/4 v4, 0x1

    aget-object v5, v22, v4

    invoke-virtual {v2, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    aget-object v2, v22, v1

    const/4 v4, 0x2

    aget-object v5, v22, v4

    invoke-virtual {v2, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    :cond_2a
    aget-object v1, v22, v1

    goto :goto_13

    .line 132
    :cond_2b
    const/4 v1, 0x1

    aget-object v2, v22, v1

    if-eqz v2, :cond_2c

    aget-object v2, v22, v1

    const/4 v4, 0x2

    aget-object v4, v22, v4

    invoke-virtual {v2, v4}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    aget-object v1, v22, v1

    goto :goto_13

    .line 133
    :cond_2c
    move-object v1, v3

    :goto_13
    invoke-static {v1}, Lcom/cq/duel/core/TicketState;->fromCount(Ljava/lang/Integer;)Lcom/cq/duel/core/TicketState;

    move-result-object v2

    if-eq v2, v0, :cond_2d

    move-object v1, v3

    .line 134
    :cond_2d
    new-instance v2, Lcom/cq/duel/core/TicketReader$Observation;

    invoke-direct {v2, v0, v1, v3}, Lcom/cq/duel/core/TicketReader$Observation;-><init>(Lcom/cq/duel/core/TicketState;Ljava/lang/Integer;Lcom/cq/duel/core/TicketReader$1;)V

    return-object v2

    .line 79
    :cond_2e
    :goto_14
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 77
    :cond_2f
    :goto_15
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 74
    :cond_30
    :goto_16
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 71
    :cond_31
    :goto_17
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 66
    :cond_32
    :goto_18
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0

    .line 48
    :cond_33
    :goto_19
    sget-object v0, Lcom/cq/duel/core/TicketReader;->UNKNOWN:Lcom/cq/duel/core/TicketReader$Observation;

    return-object v0
.end method

.method public read(Lcom/cq/duel/core/Pixels;)Ljava/lang/Integer;
    .locals 0

    .line 42
    invoke-virtual {p0, p1}, Lcom/cq/duel/core/TicketReader;->observe(Lcom/cq/duel/core/Pixels;)Lcom/cq/duel/core/TicketReader$Observation;

    move-result-object p1

    iget-object p1, p1, Lcom/cq/duel/core/TicketReader$Observation;->count:Ljava/lang/Integer;

    return-object p1
.end method

.method public readBand(Lcom/cq/duel/core/Pixels;I)Ljava/lang/Integer;
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lcom/cq/duel/core/TicketReader;->observeBand(Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/TicketReader$Observation;

    move-result-object p1

    iget-object p1, p1, Lcom/cq/duel/core/TicketReader$Observation;->count:Ljava/lang/Integer;

    return-object p1
.end method
