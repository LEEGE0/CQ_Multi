.class public final Lcom/cq/popo/MultiDiagnostics;
.super Ljava/lang/Object;
.source "MultiDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/MultiDiagnostics$Frame;,
        Lcom/cq/popo/MultiDiagnostics$Snapshot;,
        Lcom/cq/popo/MultiDiagnostics$FrameEncoder;
    }
.end annotation


# static fields
.field public static final BUILD_ID:Ljava/lang/String; = "20261201-R1"

.field private static final FRAME_INTERVAL_MS:J = 0x7d0L

.field public static final INSTANCE:Lcom/cq/popo/MultiDiagnostics;

.field private static final MAX_DESCRIPTION_CHARS:I = 0x7d0

.field private static final MAX_HEADER_CHARS:I = 0xfa0

.field private static final MAX_OPERATIONS:I = 0x258

.field private static final MAX_SHOP_OPERATIONS:I = 0xc8

.field private static final OPERATION_KINDS:[Ljava/lang/String;


# instance fields
.field private final events:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

.field private final lastSample:[J

.field private final maxEventChars:I

.field private final maxEvents:I

.field private final operations:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sampled:[Z

.field private final shopContext:[Z

.field private final shopOperations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final states:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 16
    new-instance v0, Lcom/cq/popo/MultiDiagnostics;

    invoke-direct {v0}, Lcom/cq/popo/MultiDiagnostics;-><init>()V

    sput-object v0, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    .line 22
    const-string v8, "duel"

    const-string v9, "quiz"

    const-string v1, "run"

    const-string v2, "action"

    const-string v3, "farm-result"

    const-string v4, "gesture"

    const-string v5, "broker"

    const-string v6, "input"

    const-string v7, "unavailable"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cq/popo/MultiDiagnostics;->OPERATION_KINDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 36
    const/16 v0, 0x190

    const/16 v1, 0x7d0

    invoke-direct {p0, v0, v1}, Lcom/cq/popo/MultiDiagnostics;-><init>(II)V

    .line 37
    return-void
.end method

.method public constructor <init>(II)V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->events:Ljava/util/ArrayDeque;

    .line 27
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->operations:Ljava/util/ArrayDeque;

    .line 28
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    filled-new-array {v0, v1}, [Ljava/util/ArrayDeque;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->shopOperations:Ljava/util/List;

    .line 29
    const/4 v0, 0x2

    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    .line 30
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    .line 31
    new-array v1, v0, [Lcom/cq/popo/MultiDiagnostics$Frame;

    iput-object v1, p0, Lcom/cq/popo/MultiDiagnostics;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    .line 32
    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/cq/popo/MultiDiagnostics;->sampled:[Z

    .line 33
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->lastSample:[J

    .line 41
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    if-lt p2, v0, :cond_0

    .line 44
    iput p1, p0, Lcom/cq/popo/MultiDiagnostics;->maxEvents:I

    .line 45
    iput p2, p0, Lcom/cq/popo/MultiDiagnostics;->maxEventChars:I

    .line 46
    return-void

    .line 42
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Diagnostic bounds must be positive"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static appendClean(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .locals 3

    .line 246
    if-nez p1, :cond_0

    return-void

    .line 247
    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-ge v1, p2, :cond_3

    .line 248
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 249
    invoke-static {v1}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v2

    if-nez v2, :cond_1

    const/16 v2, 0x2028

    if-eq v1, v2, :cond_1

    const/16 v2, 0x2029

    if-ne v1, v2, :cond_2

    :cond_1
    const/16 v1, 0x20

    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 247
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 251
    :cond_3
    return-void
.end method

.method private static clean(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 241
    invoke-static {v0, p0, p1}, Lcom/cq/popo/MultiDiagnostics;->appendClean(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 242
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private format(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/cq/popo/MultiDiagnostics;->maxEventChars:I

    const/16 v2, 0x80

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "] "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lcom/cq/popo/MultiDiagnostics;->maxEventChars:I

    invoke-static {v0, p1, p2}, Lcom/cq/popo/MultiDiagnostics;->appendClean(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 112
    iget p1, p0, Lcom/cq/popo/MultiDiagnostics;->maxEventChars:I

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    add-int/lit8 p2, p2, 0x40

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p3, p1}, Lcom/cq/popo/MultiDiagnostics;->appendClean(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 113
    const-string p1, ": "

    iget p2, p0, Lcom/cq/popo/MultiDiagnostics;->maxEventChars:I

    invoke-static {v0, p1, p2}, Lcom/cq/popo/MultiDiagnostics;->appendClean(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 114
    iget p1, p0, Lcom/cq/popo/MultiDiagnostics;->maxEventChars:I

    invoke-static {v0, p4, p1}, Lcom/cq/popo/MultiDiagnostics;->appendClean(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 115
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static operationCategory(Ljava/lang/String;)Z
    .locals 6

    .line 89
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 90
    :cond_0
    sget-object v1, Lcom/cq/popo/MultiDiagnostics;->OPERATION_KINDS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    .line 91
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_2

    .line 92
    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    .line 93
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 94
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v4, v5, :cond_3

    const/4 p0, 0x1

    return p0

    .line 90
    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 96
    :cond_4
    return v0
.end method

.method private shopSlot(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 66
    const/4 v0, -0x1

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto/16 :goto_5

    .line 67
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x31

    .line 68
    if-ltz v1, :cond_11

    if-le v1, v2, :cond_1

    goto/16 :goto_4

    .line 69
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_2

    const-string p2, ""

    .line 70
    :cond_2
    const-string v3, "shop-scroll"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v1

    .line 71
    :cond_3
    const-string v3, "run"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 72
    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aget-boolean p1, p1, v1

    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aput-boolean v4, p2, v1

    .line 73
    if-eqz p1, :cond_4

    move v0, v1

    :cond_4
    return v0

    .line 75
    :cond_5
    const-string v3, "frame"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "action"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "duel"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_0

    .line 84
    :cond_6
    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aget-boolean p2, p2, v1

    if-eqz p2, :cond_8

    const-string p2, "farm-result"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "unavailable"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "quiz"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_7
    move v0, v1

    :cond_8
    return v0

    .line 76
    :cond_9
    :goto_0
    const-string p1, "screen=SHOP"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "screen=BUY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "rawFarm=SHOP"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "rawFarm=BUY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "farm=SHOP"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "farm=BUY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_1

    :cond_a
    move p1, v4

    goto :goto_2

    :cond_b
    :goto_1
    move p1, v2

    .line 77
    :goto_2
    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aput-boolean v2, p1, v1

    return v1

    .line 78
    :cond_c
    const-string p1, "screen="

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f

    const-string p1, "rawFarm="

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f

    const-string p1, "farm="

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_3

    .line 82
    :cond_d
    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aget-boolean p1, p1, v1

    if-eqz p1, :cond_e

    move v0, v1

    :cond_e
    return v0

    .line 79
    :cond_f
    :goto_3
    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aget-boolean p1, p1, v1

    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->shopContext:[Z

    aput-boolean v4, p2, v1

    .line 80
    if-eqz p1, :cond_10

    move v0, v1

    :cond_10
    return v0

    .line 68
    :cond_11
    :goto_4
    return v0

    .line 66
    :cond_12
    :goto_5
    return v0
.end method


# virtual methods
.method public declared-synchronized frame(III[ILjava/lang/String;)V
    .locals 10

    monitor-enter p0

    .line 133
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/4 v1, 0x2

    if-gt p1, v1, :cond_1

    if-lt p2, v0, :cond_1

    const/16 v1, 0x492

    if-gt p2, v1, :cond_1

    if-lt p3, v0, :cond_1

    const/16 v0, 0x21c

    if-gt p3, v0, :cond_1

    if-eqz p4, :cond_1

    :try_start_0
    array-length v0, p4

    mul-int v1, p2, p3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    add-int/lit8 v1, p1, -0x1

    new-instance v9, Lcom/cq/popo/MultiDiagnostics$Frame;

    const/16 v2, 0x7d0

    invoke-static {p5, v2}, Lcom/cq/popo/MultiDiagnostics;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    move-object v2, v9

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/cq/popo/MultiDiagnostics$Frame;-><init>(III[ILjava/lang/String;Lcom/cq/popo/MultiDiagnostics$1;)V

    aput-object v9, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    monitor-exit p0

    return-void

    .line 132
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 134
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized frameDue(IJ)Z
    .locals 6

    monitor-enter p0

    .line 120
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p1, v1, :cond_2

    const/4 v2, 0x2

    if-le p1, v2, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    sub-int/2addr p1, v1

    .line 122
    :try_start_0
    iget-object v2, p0, Lcom/cq/popo/MultiDiagnostics;->lastSample:[J

    aget-wide v2, v2, p1

    sub-long v2, p2, v2

    .line 123
    iget-object v4, p0, Lcom/cq/popo/MultiDiagnostics;->sampled:[Z

    aget-boolean v4, v4, p1

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/cq/popo/MultiDiagnostics;->lastSample:[J

    aget-wide v4, v4, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v4, p2, v4

    if-ltz v4, :cond_1

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_1

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    .line 124
    monitor-exit p0

    return v0

    .line 126
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->sampled:[Z

    aput-boolean v1, v0, p1

    .line 127
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->lastSample:[J

    aput-wide p2, v0, p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    monitor-exit p0

    return v1

    .line 119
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 120
    :cond_2
    :goto_0
    monitor-exit p0

    return v0
.end method

.method public declared-synchronized record(JLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    .line 49
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cq/popo/MultiDiagnostics;->format(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 50
    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->events:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p2

    iget v0, p0, Lcom/cq/popo/MultiDiagnostics;->maxEvents:I

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->events:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 51
    :cond_0
    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->events:Ljava/util/ArrayDeque;

    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 52
    invoke-direct {p0, p3, p4}, Lcom/cq/popo/MultiDiagnostics;->shopSlot(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 53
    if-ltz p2, :cond_2

    .line 54
    iget-object p4, p0, Lcom/cq/popo/MultiDiagnostics;->shopOperations:Ljava/util/List;

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayDeque;

    .line 55
    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p4

    const/16 v0, 0xc8

    if-ne p4, v0, :cond_1

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 56
    :cond_1
    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 58
    :cond_2
    invoke-static {p3}, Lcom/cq/popo/MultiDiagnostics;->operationCategory(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 59
    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->operations:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p2

    const/16 p3, 0x258

    if-ne p2, p3, :cond_3

    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->operations:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 60
    :cond_3
    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics;->operations:Ljava/util/ArrayDeque;

    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    :cond_4
    monitor-exit p0

    return-void

    .line 48
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized snapshot(Ljava/lang/String;)Lcom/cq/popo/MultiDiagnostics$Snapshot;
    .locals 9

    monitor-enter p0

    .line 140
    :try_start_0
    new-instance v8, Lcom/cq/popo/MultiDiagnostics$Snapshot;

    const/16 v0, 0xfa0

    invoke-static {p1, v0}, Lcom/cq/popo/MultiDiagnostics;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->events:Ljava/util/ArrayDeque;

    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->events:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, [Ljava/lang/String;

    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->operations:Ljava/util/ArrayDeque;

    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->operations:Ljava/util/ArrayDeque;

    .line 141
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, [Ljava/lang/String;

    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, [Ljava/lang/String;

    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    invoke-virtual {p1}, [Lcom/cq/popo/MultiDiagnostics$Frame;->clone()Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, [Lcom/cq/popo/MultiDiagnostics$Frame;

    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics;->shopOperations:Ljava/util/List;

    .line 142
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayDeque;

    iget-object v6, p0, Lcom/cq/popo/MultiDiagnostics;->shopOperations:Ljava/util/List;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->shopOperations:Ljava/util/List;

    const/4 v6, 0x1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayDeque;

    iget-object v7, p0, Lcom/cq/popo/MultiDiagnostics;->shopOperations:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/ArrayDeque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    filled-new-array {p1, v0}, [[Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/MultiDiagnostics$Snapshot;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/cq/popo/MultiDiagnostics$Frame;[[Ljava/lang/String;Lcom/cq/popo/MultiDiagnostics$1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    monitor-exit p0

    return-object v8

    .line 139
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized state(JLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 101
    const/16 v0, 0x40

    :try_start_0
    invoke-static {p3, v0}, Lcom/cq/popo/MultiDiagnostics;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    .line 102
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 103
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1

    .line 104
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    iget-object v1, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics;->states:Ljava/util/LinkedHashMap;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cq/popo/MultiDiagnostics;->format(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    monitor-exit p0

    return-void

    .line 100
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
