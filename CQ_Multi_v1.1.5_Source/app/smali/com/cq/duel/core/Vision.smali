.class public final Lcom/cq/duel/core/Vision;
.super Ljava/lang/Object;
.source "Vision.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/duel/core/Vision$AssetSource;,
        Lcom/cq/duel/core/Vision$Template;,
        Lcom/cq/duel/core/Vision$Patch;,
        Lcom/cq/duel/core/Vision$Result;
    }
.end annotation


# instance fields
.field private final templates:[Lcom/cq/duel/core/Vision$Template;

.field private final ticketReader:Lcom/cq/duel/core/TicketReader;


# direct methods
.method public constructor <init>(Lcom/cq/duel/core/Vision$AssetSource;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/io/DataInputStream;

    const-string v1, "vision/screens.bin"

    invoke-interface {p1, v1}, Lcom/cq/duel/core/Vision$AssetSource;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 34
    :try_start_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    const v2, 0x43515631

    if-ne v1, v2, :cond_5

    .line 35
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 36
    const/4 v2, 0x1

    if-lt v1, v2, :cond_4

    const/16 v3, 0x40

    if-gt v1, v3, :cond_4

    .line 37
    new-array v3, v1, [Lcom/cq/duel/core/Vision$Template;

    iput-object v3, p0, Lcom/cq/duel/core/Vision;->templates:[Lcom/cq/duel/core/Vision$Template;

    .line 38
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_3

    .line 40
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    .line 41
    const-string v6, "ENTRY_DISABLED"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    if-eqz v6, :cond_0

    :try_start_1
    sget-object v5, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    goto :goto_1

    :cond_0
    invoke-static {v5}, Lcom/cq/duel/core/DuelEngine$Screen;->valueOf(Ljava/lang/String;)Lcom/cq/duel/core/DuelEngine$Screen;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    :goto_1
    nop

    .line 44
    :try_start_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    .line 45
    if-lt v7, v2, :cond_2

    const/16 v8, 0x8

    if-gt v7, v8, :cond_2

    .line 46
    new-array v8, v7, [Lcom/cq/duel/core/Vision$Patch;

    .line 47
    move v9, v3

    :goto_2
    if-ge v9, v7, :cond_1

    new-instance v10, Lcom/cq/duel/core/Vision$Patch;

    invoke-direct {v10, v0}, Lcom/cq/duel/core/Vision$Patch;-><init>(Ljava/io/DataInputStream;)V

    aput-object v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 48
    :cond_1
    iget-object v7, p0, Lcom/cq/duel/core/Vision;->templates:[Lcom/cq/duel/core/Vision$Template;

    new-instance v9, Lcom/cq/duel/core/Vision$Template;

    invoke-direct {v9, v5, v8, v6}, Lcom/cq/duel/core/Vision$Template;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;[Lcom/cq/duel/core/Vision$Patch;Z)V

    aput-object v9, v7, v4

    .line 38
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 45
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid patch count"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 43
    :catch_0
    move-exception p1

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid screen"

    invoke-direct {v1, v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 50
    :cond_3
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 51
    new-instance v0, Lcom/cq/duel/core/TicketReader;

    invoke-direct {v0, p1}, Lcom/cq/duel/core/TicketReader;-><init>(Lcom/cq/duel/core/Vision$AssetSource;)V

    iput-object v0, p0, Lcom/cq/duel/core/Vision;->ticketReader:Lcom/cq/duel/core/TicketReader;

    .line 52
    return-void

    .line 36
    :cond_4
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid template count"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 34
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Unsupported vision asset"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 33
    :catchall_0
    move-exception p1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
.end method

.method static synthetic access$000(I)I
    .locals 0

    .line 8
    invoke-static {p0}, Lcom/cq/duel/core/Vision;->brightness(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(I)Z
    .locals 0

    .line 8
    invoke-static {p0}, Lcom/cq/duel/core/Vision;->yellow(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(I)Z
    .locals 0

    .line 8
    invoke-static {p0}, Lcom/cq/duel/core/Vision;->white(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(II)I
    .locals 0

    .line 8
    invoke-static {p0, p1}, Lcom/cq/duel/core/Vision;->difference(II)I

    move-result p0

    return p0
.end method

.method private blackLoadingError(Lcom/cq/duel/core/Pixels;)D
    .locals 10

    .line 100
    nop

    .line 103
    const/4 v0, 0x0

    const/16 v1, 0x2d

    move v2, v0

    move v3, v2

    :goto_0
    const/16 v4, 0x5f

    if-ge v1, v4, :cond_2

    const/16 v4, 0x1c2

    :goto_1
    const/16 v5, 0x226

    if-ge v4, v5, :cond_1

    .line 104
    iget-object v5, p1, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v6, p1, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v6, v1

    add-int/2addr v6, v4

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/duel/core/Vision;->brightness(I)I

    move-result v5

    const/16 v6, 0x23

    if-ge v5, v6, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 105
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 103
    add-int/lit8 v4, v4, 0x4

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    .line 107
    :cond_2
    int-to-double v1, v2

    int-to-double v3, v3

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v3, v5

    cmpg-double v1, v1, v3

    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    if-gez v1, :cond_3

    return-wide v2

    .line 108
    :cond_3
    iget-object v1, p0, Lcom/cq/duel/core/Vision;->templates:[Lcom/cq/duel/core/Vision$Template;

    array-length v4, v1

    :goto_2
    if-ge v0, v4, :cond_5

    aget-object v5, v1, v0

    iget-object v6, v5, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v7, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v7, :cond_4

    iget-object v6, v5, Lcom/cq/duel/core/Vision$Template;->patches:[Lcom/cq/duel/core/Vision$Patch;

    array-length v6, v6

    const/4 v7, 0x2

    if-lt v6, v7, :cond_4

    .line 111
    iget-object v6, v5, Lcom/cq/duel/core/Vision$Template;->patches:[Lcom/cq/duel/core/Vision$Patch;

    iget-object v5, v5, Lcom/cq/duel/core/Vision$Template;->patches:[Lcom/cq/duel/core/Vision$Patch;

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    aget-object v5, v6, v5

    .line 112
    invoke-virtual {v5, p1}, Lcom/cq/duel/core/Vision$Patch;->score(Lcom/cq/duel/core/Pixels;)D

    move-result-wide v6

    iget-wide v8, v5, Lcom/cq/duel/core/Vision$Patch;->limit:D

    div-double/2addr v6, v8

    .line 113
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    cmpg-double v5, v6, v8

    if-gtz v5, :cond_4

    return-wide v6

    .line 108
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 115
    :cond_5
    return-wide v2
.end method

.method private static brightness(I)I
    .locals 2

    .line 154
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x3

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    mul-int/lit8 v1, v1, 0x6

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    add-int/2addr v0, p0

    div-int/lit8 v0, v0, 0xa

    return v0
.end method

.method private static confidence(D)D
    .locals 2

    .line 128
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    mul-double/2addr p0, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double p0, v0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method private static difference(II)I
    .locals 3

    .line 157
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private static enabledStart(Lcom/cq/duel/core/Pixels;)Z
    .locals 13

    .line 118
    nop

    .line 121
    const/4 v0, 0x0

    const/16 v1, 0x1d2

    move v2, v0

    move v3, v2

    :goto_0
    const/16 v4, 0x1f8

    if-ge v1, v4, :cond_2

    const/16 v4, 0x342

    :goto_1
    const/16 v5, 0x3b6

    if-ge v4, v5, :cond_1

    .line 122
    iget-object v5, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    iget v6, p0, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v6, v1

    add-int/2addr v6, v4

    aget v5, v5, v6

    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v5, v5, 0xff

    .line 123
    const/16 v8, 0x78

    if-le v7, v8, :cond_0

    if-le v5, v8, :cond_0

    int-to-double v7, v7

    int-to-double v9, v6

    const-wide/high16 v11, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v9, v11

    cmpl-double v6, v7, v9

    if-lez v6, :cond_0

    int-to-double v5, v5

    cmpl-double v5, v5, v9

    if-lez v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 124
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 121
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 126
    :cond_2
    int-to-double v1, v2

    int-to-double v3, v3

    const-wide v5, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v3, v5

    cmpl-double p0, v1, v3

    if-ltz p0, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static white(I)Z
    .locals 4

    .line 146
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 147
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, 0xaa

    if-le v2, v3, :cond_0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int/2addr v2, p0

    const/16 p0, 0x5a

    if-ge v2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static yellow(I)Z
    .locals 6

    .line 150
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 151
    const/16 v2, 0x9b

    if-le v0, v2, :cond_0

    const/16 v2, 0x6e

    if-le v1, v2, :cond_0

    const/16 v1, 0xa5

    if-ge p0, v1, :cond_0

    int-to-double v0, v0

    int-to-double v2, p0

    const-wide v4, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v2, v4

    cmpl-double p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public analyze(Lcom/cq/duel/core/Pixels;)Lcom/cq/duel/core/Vision$Result;
    .locals 1

    .line 55
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/cq/duel/core/Pixels;->height:I

    :goto_0
    invoke-virtual {p0, p1, p1, v0}, Lcom/cq/duel/core/Vision;->analyze(Lcom/cq/duel/core/Pixels;Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/Vision$Result;

    move-result-object p1

    return-object p1
.end method

.method public analyze(Lcom/cq/duel/core/Pixels;Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/Vision$Result;
    .locals 20

    .line 59
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/4 v6, 0x0

    if-eqz v1, :cond_e

    iget v7, v1, Lcom/cq/duel/core/Pixels;->width:I

    const/16 v8, 0x492

    if-ne v7, v8, :cond_e

    iget v7, v1, Lcom/cq/duel/core/Pixels;->height:I

    const/16 v8, 0x21c

    if-ne v7, v8, :cond_e

    iget-object v7, v1, Lcom/cq/duel/core/Pixels;->argb:[I

    if-eqz v7, :cond_e

    iget-object v7, v1, Lcom/cq/duel/core/Pixels;->argb:[I

    array-length v7, v7

    const v8, 0x9a3f8

    if-eq v7, v8, :cond_0

    goto/16 :goto_4

    .line 61
    :cond_0
    invoke-direct/range {p0 .. p1}, Lcom/cq/duel/core/Vision;->blackLoadingError(Lcom/cq/duel/core/Pixels;)D

    move-result-wide v7

    .line 62
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v11, v7, v9

    if-gtz v11, :cond_1

    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->LOADING:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-static {v7, v8}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v2

    invoke-direct {v0, v1, v6, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0

    .line 63
    :cond_1
    nop

    .line 64
    nop

    .line 65
    iget-object v7, v0, Lcom/cq/duel/core/Vision;->templates:[Lcom/cq/duel/core/Vision$Template;

    array-length v8, v7

    const-wide/high16 v12, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    move-object v4, v6

    move-wide v14, v12

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v8, :cond_5

    aget-object v5, v7, v11

    .line 66
    invoke-virtual {v5, v1}, Lcom/cq/duel/core/Vision$Template;->score(Lcom/cq/duel/core/Pixels;)D

    move-result-wide v18

    .line 68
    iget-object v6, v5, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v9, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v6, v9, :cond_2

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v6, v18, v9

    if-gtz v6, :cond_2

    .line 69
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->WIN:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-static/range {v18 .. v19}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0

    .line 70
    :cond_2
    cmpg-double v6, v18, v12

    if-gez v6, :cond_3

    move-object v4, v5

    move-wide v14, v12

    move-wide/from16 v12, v18

    goto :goto_1

    .line 71
    :cond_3
    cmpg-double v5, v18, v14

    if-gez v5, :cond_4

    move-wide/from16 v14, v18

    .line 65
    :cond_4
    :goto_1
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    .line 73
    :cond_5
    if-eqz v4, :cond_d

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v5, v12, v5

    if-gtz v5, :cond_d

    sub-double/2addr v14, v12

    const-wide v5, 0x3fb47ae147ae147bL    # 0.08

    cmpg-double v5, v14, v5

    if-gez v5, :cond_6

    goto/16 :goto_3

    .line 75
    :cond_6
    iget-object v5, v4, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v6, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v5, v6, :cond_9

    .line 76
    invoke-static/range {p1 .. p1}, Lcom/cq/duel/core/ResultButtons;->classify(Lcom/cq/duel/core/Pixels;)Lcom/cq/duel/core/ResultButtons$State;

    move-result-object v5

    .line 77
    sget-object v6, Lcom/cq/duel/core/ResultButtons$State;->EMPTY:Lcom/cq/duel/core/ResultButtons$State;

    if-ne v5, v6, :cond_8

    .line 81
    iget-object v0, v0, Lcom/cq/duel/core/Vision;->ticketReader:Lcom/cq/duel/core/TicketReader;

    invoke-virtual {v0, v2, v3}, Lcom/cq/duel/core/TicketReader;->observeBand(Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/TicketReader$Observation;

    move-result-object v0

    iget-object v0, v0, Lcom/cq/duel/core/TicketReader$Observation;->state:Lcom/cq/duel/core/TicketState;

    sget-object v1, Lcom/cq/duel/core/TicketState;->AVAILABLE:Lcom/cq/duel/core/TicketState;

    if-ne v0, v1, :cond_7

    .line 82
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_WAIT:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-static {v12, v13}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0

    .line 83
    :cond_7
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v6, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_EMPTY:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v8, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    invoke-static {v12, v13}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v9

    const/4 v7, 0x0

    move-object v5, v0

    invoke-direct/range {v5 .. v10}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;D)V

    return-object v0

    .line 85
    :cond_8
    sget-object v6, Lcom/cq/duel/core/ResultButtons$State;->WAIT:Lcom/cq/duel/core/ResultButtons$State;

    if-ne v5, v6, :cond_9

    .line 86
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->RESULT_WAIT:Lcom/cq/duel/core/DuelEngine$Screen;

    invoke-static {v12, v13}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0

    .line 88
    :cond_9
    iget-object v5, v4, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v6, Lcom/cq/duel/core/DuelEngine$Screen;->ENTRY:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v5, v6, :cond_b

    .line 89
    iget-object v0, v0, Lcom/cq/duel/core/Vision;->ticketReader:Lcom/cq/duel/core/TicketReader;

    invoke-virtual {v0, v2, v3}, Lcom/cq/duel/core/TicketReader;->observeBand(Lcom/cq/duel/core/Pixels;I)Lcom/cq/duel/core/TicketReader$Observation;

    move-result-object v0

    .line 92
    iget-boolean v1, v4, Lcom/cq/duel/core/Vision$Template;->zeroOnly:Z

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/cq/duel/core/TicketReader$Observation;->state:Lcom/cq/duel/core/TicketState;

    sget-object v2, Lcom/cq/duel/core/TicketState;->ZERO:Lcom/cq/duel/core/TicketState;

    if-eq v1, v2, :cond_a

    .line 93
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0

    .line 94
    :cond_a
    new-instance v1, Lcom/cq/duel/core/Vision$Result;

    iget-object v6, v4, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    iget-object v7, v0, Lcom/cq/duel/core/TicketReader$Observation;->count:Ljava/lang/Integer;

    iget-object v8, v0, Lcom/cq/duel/core/TicketReader$Observation;->state:Lcom/cq/duel/core/TicketState;

    invoke-static {v12, v13}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v9

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;D)V

    return-object v1

    .line 96
    :cond_b
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    iget-object v2, v4, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v14, Lcom/cq/duel/core/TicketState;->UNKNOWN:Lcom/cq/duel/core/TicketState;

    invoke-static {v12, v13}, Lcom/cq/duel/core/Vision;->confidence(D)D

    move-result-wide v5

    iget-object v3, v4, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    sget-object v4, Lcom/cq/duel/core/DuelEngine$Screen;->TEAM:Lcom/cq/duel/core/DuelEngine$Screen;

    if-ne v3, v4, :cond_c

    .line 97
    invoke-static/range {p1 .. p1}, Lcom/cq/duel/core/Vision;->enabledStart(Lcom/cq/duel/core/Pixels;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v11, 0x1

    move/from16 v17, v11

    goto :goto_2

    :cond_c
    const/16 v17, 0x0

    :goto_2
    const/4 v13, 0x0

    move-object v11, v0

    move-object v12, v2

    move-wide v15, v5

    invoke-direct/range {v11 .. v17}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;Lcom/cq/duel/core/TicketState;DZ)V

    .line 96
    return-object v0

    .line 74
    :cond_d
    :goto_3
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0

    .line 60
    :cond_e
    :goto_4
    new-instance v0, Lcom/cq/duel/core/Vision$Result;

    sget-object v1, Lcom/cq/duel/core/DuelEngine$Screen;->UNKNOWN:Lcom/cq/duel/core/DuelEngine$Screen;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cq/duel/core/Vision$Result;-><init>(Lcom/cq/duel/core/DuelEngine$Screen;Ljava/lang/Integer;D)V

    return-object v0
.end method
