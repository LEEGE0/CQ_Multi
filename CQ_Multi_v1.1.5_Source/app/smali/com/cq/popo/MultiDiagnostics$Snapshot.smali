.class public final Lcom/cq/popo/MultiDiagnostics$Snapshot;
.super Ljava/lang/Object;
.source "MultiDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field private final events:[Ljava/lang/String;

.field private final frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

.field private final header:Ljava/lang/String;

.field private final operations:[Ljava/lang/String;

.field private final shopOperations:[[Ljava/lang/String;

.field private final states:[Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/cq/popo/MultiDiagnostics$Frame;[[Ljava/lang/String;)V
    .locals 0

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p1, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->header:Ljava/lang/String;

    .line 179
    iput-object p2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->events:[Ljava/lang/String;

    .line 180
    iput-object p3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->operations:[Ljava/lang/String;

    .line 181
    iput-object p4, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->states:[Ljava/lang/String;

    .line 182
    iput-object p5, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    .line 183
    iput-object p6, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->shopOperations:[[Ljava/lang/String;

    .line 184
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/cq/popo/MultiDiagnostics$Frame;[[Ljava/lang/String;Lcom/cq/popo/MultiDiagnostics$1;)V
    .locals 0

    .line 169
    invoke-direct/range {p0 .. p6}, Lcom/cq/popo/MultiDiagnostics$Snapshot;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/cq/popo/MultiDiagnostics$Frame;[[Ljava/lang/String;)V

    return-void
.end method

.method private report()Ljava/lang/String;
    .locals 8

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CQ Multi diagnostic report\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 218
    iget-object v1, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->header:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->shopOperations:[[Ljava/lang/String;

    array-length v3, v3

    const-string v4, ")\n"

    const/16 v5, 0xa

    if-ge v2, v3, :cond_1

    .line 220
    const-string v3, "\n\nShop history slot-"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " ("

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v7, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->shopOperations:[[Ljava/lang/String;

    aget-object v7, v7, v2

    array-length v7, v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    iget-object v3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->shopOperations:[[Ljava/lang/String;

    aget-object v2, v3, v2

    array-length v3, v2

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_0

    aget-object v7, v2, v4

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 219
    :cond_0
    move v2, v6

    goto :goto_0

    .line 223
    :cond_1
    const-string v2, "\n\nLatest states ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->states:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    iget-object v2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->states:[Ljava/lang/String;

    array-length v3, v2

    move v6, v1

    :goto_2
    if-ge v6, v3, :cond_2

    aget-object v7, v2, v6

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 225
    :cond_2
    const-string v2, "\nOperations ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->operations:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    iget-object v2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->operations:[Ljava/lang/String;

    array-length v3, v2

    move v6, v1

    :goto_3
    if-ge v6, v3, :cond_3

    aget-object v7, v2, v6

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 227
    :cond_3
    const-string v2, "\nEvents ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->events:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    iget-object v2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->events:[Ljava/lang/String;

    array-length v3, v2

    move v4, v1

    :goto_4
    if-ge v4, v3, :cond_4

    aget-object v6, v2, v4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 229
    :cond_4
    const-string v2, "\nFrames\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    iget-object v2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    array-length v3, v2

    :goto_5
    if-ge v1, v3, :cond_6

    aget-object v4, v2, v1

    .line 231
    if-eqz v4, :cond_5

    const-string v6, "slot-"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v4, Lcom/cq/popo/MultiDiagnostics$Frame;->slot:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v4, Lcom/cq/popo/MultiDiagnostics$Frame;->width:I

    .line 232
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x78

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v4, Lcom/cq/popo/MultiDiagnostics$Frame;->height:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v4, v4, Lcom/cq/popo/MultiDiagnostics$Frame;->description:Ljava/lang/String;

    .line 233
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 230
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 235
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method withFreshFrame(ILcom/cq/popo/MultiDiagnostics$Snapshot;)Lcom/cq/popo/MultiDiagnostics$Snapshot;
    .locals 8

    .line 188
    const/4 v0, 0x1

    if-lt p1, v0, :cond_2

    iget-object v1, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    array-length v1, v1

    if-gt p1, v1, :cond_2

    .line 189
    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    array-length p2, p2

    new-array p2, p2, [Lcom/cq/popo/MultiDiagnostics$Frame;

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    invoke-virtual {p2}, [Lcom/cq/popo/MultiDiagnostics$Frame;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/cq/popo/MultiDiagnostics$Frame;

    :goto_0
    move-object v6, p2

    .line 190
    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    sub-int/2addr p1, v0

    aget-object p2, p2, p1

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    aget-object p2, p2, p1

    aput-object p2, v6, p1

    .line 191
    :cond_1
    new-instance p1, Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iget-object v2, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->header:Ljava/lang/String;

    iget-object v3, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->events:[Ljava/lang/String;

    iget-object v4, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->operations:[Ljava/lang/String;

    iget-object v5, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->states:[Ljava/lang/String;

    iget-object v7, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->shopOperations:[[Ljava/lang/String;

    move-object v1, p1

    invoke-direct/range {v1 .. v7}, Lcom/cq/popo/MultiDiagnostics$Snapshot;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/cq/popo/MultiDiagnostics$Frame;[[Ljava/lang/String;)V

    return-object p1

    .line 188
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid diagnostic slot"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeZip(Ljava/io/OutputStream;Lcom/cq/popo/MultiDiagnostics$FrameEncoder;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 198
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Lcom/cq/popo/MultiDiagnostics$Snapshot$1;

    invoke-direct {v1, p0, p1}, Lcom/cq/popo/MultiDiagnostics$Snapshot$1;-><init>(Lcom/cq/popo/MultiDiagnostics$Snapshot;Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 204
    :try_start_0
    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string v1, "report.txt"

    invoke-direct {p1, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 205
    invoke-direct {p0}, Lcom/cq/popo/MultiDiagnostics$Snapshot;->report()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 206
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 207
    iget-object p1, p0, Lcom/cq/popo/MultiDiagnostics$Snapshot;->frames:[Lcom/cq/popo/MultiDiagnostics$Frame;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 208
    if-nez v3, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    new-instance v4, Ljava/util/zip/ZipEntry;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "slot-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v3, Lcom/cq/popo/MultiDiagnostics$Frame;->slot:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 210
    invoke-interface {p2, v3, v0}, Lcom/cq/popo/MultiDiagnostics$FrameEncoder;->encode(Lcom/cq/popo/MultiDiagnostics$Frame;Ljava/io/OutputStream;)V

    .line 211
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 213
    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 214
    return-void

    .line 198
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    .line 196
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Output and encoder required"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
