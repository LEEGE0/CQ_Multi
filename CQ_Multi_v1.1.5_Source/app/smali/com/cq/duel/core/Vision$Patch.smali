.class final Lcom/cq/duel/core/Vision$Patch;
.super Ljava/lang/Object;
.source "Vision.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/Vision;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Patch"
.end annotation


# instance fields
.field final h:I

.field final ink:[Z

.field final inkCount:I

.field final limit:D

.field final mode:I

.field final rgb:[I

.field final selected:[Z

.field final selectedCount:I

.field final w:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Ljava/io/DataInputStream;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/cq/duel/core/Vision$Patch;->x:I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/cq/duel/core/Vision$Patch;->y:I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v0

    float-to-double v0, v0

    iput-wide v0, p0, Lcom/cq/duel/core/Vision$Patch;->limit:D

    .line 167
    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    if-lt v0, v1, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    const/16 v2, 0x258

    if-gt v0, v2, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    const/16 v2, 0x190

    if-gt v0, v2, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->x:I

    if-ltz v0, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->y:I

    if-ltz v0, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->x:I

    iget v2, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    add-int/2addr v0, v2

    const/16 v2, 0x492

    if-gt v0, v2, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->y:I

    iget v2, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    add-int/2addr v0, v2

    const/16 v2, 0x21c

    if-gt v0, v2, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    if-ltz v0, :cond_e

    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    const/4 v2, 0x3

    if-gt v0, v2, :cond_e

    iget-wide v3, p0, Lcom/cq/duel/core/Vision$Patch;->limit:D

    const-wide/16 v5, 0x0

    cmpg-double v0, v3, v5

    if-lez v0, :cond_e

    .line 169
    iget v0, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    iget v3, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    mul-int/2addr v0, v3

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    iget-object v0, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    array-length v0, v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    iget-object v0, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    array-length v0, v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    .line 170
    nop

    .line 171
    const/4 v0, 0x0

    move v3, v0

    move v4, v3

    :goto_0
    iget-object v5, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    array-length v5, v5

    if-ge v3, v5, :cond_0

    iget-object v5, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    aput v6, v5, v3

    iget-object v5, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    aget v5, v5, v3

    invoke-static {v5}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 172
    :cond_0
    nop

    .line 173
    move p1, v0

    move v3, p1

    :goto_1
    iget-object v5, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    array-length v5, v5

    if-ge p1, v5, :cond_5

    .line 174
    iget-object v5, p0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    iget v6, p0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_2

    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    aget v6, v6, p1

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v6

    int-to-double v6, v6

    int-to-double v8, v4

    const-wide v10, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v8, v10

    cmpl-double v6, v6, v8

    if-lez v6, :cond_1

    move v6, v1

    goto :goto_2

    :cond_1
    move v6, v0

    goto :goto_2

    :cond_2
    iget v6, p0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    if-ne v6, v2, :cond_3

    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    aget v6, v6, p1

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$100(I)Z

    move-result v6

    goto :goto_2

    :cond_3
    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    aget v6, v6, p1

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$200(I)Z

    move-result v6

    :goto_2
    aput-boolean v6, v5, p1

    .line 175
    iget-object v5, p0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    aget-boolean v5, v5, p1

    if-eqz v5, :cond_4

    add-int/lit8 v3, v3, 0x1

    .line 173
    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 177
    :cond_5
    iput v3, p0, Lcom/cq/duel/core/Vision$Patch;->inkCount:I

    .line 178
    nop

    .line 179
    move p1, v0

    move v3, p1

    :goto_3
    iget v4, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    if-ge p1, v4, :cond_d

    move v4, v0

    :goto_4
    iget v5, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    if-ge v4, v5, :cond_c

    .line 180
    iget v5, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    mul-int/2addr v5, p1

    add-int/2addr v5, v4

    .line 181
    iget v6, p0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    if-ne v6, v2, :cond_8

    .line 182
    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    iget-object v7, p0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    aget-boolean v7, v7, v5

    aput-boolean v7, v6, v5

    .line 183
    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    aget-boolean v6, v6, v5

    if-nez v6, :cond_a

    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    aget v6, v6, v5

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v6

    const/16 v7, 0x55

    if-ge v6, v7, :cond_a

    .line 184
    add-int/lit8 v6, p1, -0x2

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    :goto_5
    iget v7, p0, Lcom/cq/duel/core/Vision$Patch;->h:I

    sub-int/2addr v7, v1

    add-int/lit8 v8, p1, 0x2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-gt v6, v7, :cond_a

    iget-object v7, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    aget-boolean v7, v7, v5

    if-nez v7, :cond_a

    .line 185
    add-int/lit8 v7, v4, -0x2

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    :goto_6
    iget v8, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    sub-int/2addr v8, v1

    add-int/lit8 v9, v4, 0x2

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-gt v7, v8, :cond_7

    .line 186
    iget-object v8, p0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    iget v9, p0, Lcom/cq/duel/core/Vision$Patch;->w:I

    mul-int/2addr v9, v6

    add-int/2addr v9, v7

    aget-boolean v8, v8, v9

    if-eqz v8, :cond_6

    iget-object v7, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    aput-boolean v1, v7, v5

    goto :goto_7

    .line 185
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 184
    :cond_7
    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 188
    :cond_8
    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    rem-int/lit8 v7, p1, 0x2

    if-nez v7, :cond_9

    rem-int/lit8 v7, v4, 0x2

    if-nez v7, :cond_9

    move v7, v1

    goto :goto_8

    :cond_9
    move v7, v0

    :goto_8
    aput-boolean v7, v6, v5

    .line 189
    :cond_a
    iget-object v6, p0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    aget-boolean v5, v6, v5

    if-eqz v5, :cond_b

    add-int/lit8 v3, v3, 0x1

    .line 179
    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_c
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_3

    .line 191
    :cond_d
    iput v3, p0, Lcom/cq/duel/core/Vision$Patch;->selectedCount:I

    .line 192
    return-void

    .line 168
    :cond_e
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid screen patch"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method score(Lcom/cq/duel/core/Pixels;)D
    .locals 22

    .line 194
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 196
    const/4 v5, -0x2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    :goto_0
    const/4 v8, 0x2

    if-gt v5, v8, :cond_1c

    const/4 v9, -0x2

    :goto_1
    iget v10, v0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    if-ne v10, v8, :cond_0

    const/16 v10, 0x30

    goto :goto_2

    :cond_0
    move v10, v8

    :goto_2
    if-gt v9, v10, :cond_1b

    .line 197
    iget v10, v0, Lcom/cq/duel/core/Vision$Patch;->x:I

    add-int/2addr v10, v9

    iget v11, v0, Lcom/cq/duel/core/Vision$Patch;->y:I

    add-int/2addr v11, v5

    .line 198
    if-ltz v10, :cond_1a

    if-ltz v11, :cond_1a

    iget v12, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    add-int/2addr v12, v10

    iget v13, v1, Lcom/cq/duel/core/Pixels;->width:I

    if-gt v12, v13, :cond_1a

    iget v12, v0, Lcom/cq/duel/core/Vision$Patch;->h:I

    add-int/2addr v12, v11

    iget v13, v1, Lcom/cq/duel/core/Pixels;->height:I

    if-le v12, v13, :cond_1

    move/from16 v17, v5

    move/from16 v18, v9

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move v9, v8

    goto/16 :goto_13

    .line 200
    :cond_1
    iget v12, v0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    const/4 v14, 0x1

    if-eq v12, v14, :cond_f

    iget v12, v0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    if-ne v12, v8, :cond_2

    move/from16 v17, v5

    move-wide/from16 v19, v6

    move/from16 v18, v9

    move/from16 v21, v11

    move v11, v10

    goto/16 :goto_b

    .line 213
    :cond_2
    iget v12, v0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    const/4 v14, 0x3

    const-wide/16 v15, 0x0

    if-ne v12, v14, :cond_a

    .line 214
    nop

    .line 215
    nop

    .line 216
    move/from16 v17, v5

    move-wide v4, v15

    move-wide v14, v4

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_3
    iget v3, v0, Lcom/cq/duel/core/Vision$Patch;->h:I

    if-ge v12, v3, :cond_7

    const/4 v3, 0x0

    :goto_4
    move/from16 v18, v9

    iget v9, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    if-ge v3, v9, :cond_6

    .line 217
    iget v9, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    mul-int/2addr v9, v12

    add-int/2addr v9, v3

    .line 218
    move-wide/from16 v19, v6

    iget-object v6, v0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    aget-boolean v6, v6, v9

    if-nez v6, :cond_3

    move/from16 v21, v11

    move v11, v10

    goto :goto_5

    .line 219
    :cond_3
    iget-object v6, v1, Lcom/cq/duel/core/Pixels;->argb:[I

    add-int v7, v11, v12

    move/from16 v21, v11

    iget v11, v1, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v7, v11

    add-int/2addr v7, v10

    add-int/2addr v7, v3

    aget v6, v6, v7

    .line 220
    iget-object v7, v0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    aget-boolean v7, v7, v9

    if-eqz v7, :cond_4

    add-int/lit8 v13, v13, 0x1

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v7

    move v11, v10

    int-to-long v9, v7

    add-long/2addr v14, v9

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$100(I)Z

    move-result v6

    if-eqz v6, :cond_5

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 221
    :cond_4
    move v11, v10

    add-int/lit8 v8, v8, 0x1

    invoke-static {v6}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    .line 216
    :cond_5
    :goto_5
    add-int/lit8 v3, v3, 0x1

    move v10, v11

    move/from16 v9, v18

    move-wide/from16 v6, v19

    move/from16 v11, v21

    goto :goto_4

    :cond_6
    move-wide/from16 v19, v6

    move/from16 v21, v11

    move v11, v10

    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v18

    move/from16 v11, v21

    goto :goto_3

    .line 225
    :cond_7
    move-wide/from16 v19, v6

    move/from16 v18, v9

    if-eqz v13, :cond_9

    if-eqz v8, :cond_9

    long-to-double v6, v14

    int-to-double v9, v13

    div-double/2addr v6, v9

    long-to-double v3, v4

    int-to-double v11, v8

    div-double/2addr v3, v11

    sub-double/2addr v6, v3

    const-wide/high16 v3, 0x4039000000000000L    # 25.0

    cmpg-double v3, v6, v3

    if-gez v3, :cond_8

    goto :goto_6

    .line 226
    :cond_8
    int-to-double v2, v2

    div-double/2addr v2, v9

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double v2, v4, v2

    move-wide v4, v2

    goto :goto_7

    :cond_9
    :goto_6
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    .line 227
    :goto_7
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 228
    :cond_a
    move/from16 v17, v5

    move-wide/from16 v19, v6

    move/from16 v18, v9

    move/from16 v21, v11

    move v11, v10

    .line 229
    move-wide v2, v15

    const/4 v4, 0x0

    :goto_8
    iget v5, v0, Lcom/cq/duel/core/Vision$Patch;->h:I

    if-ge v4, v5, :cond_d

    const/4 v5, 0x0

    :goto_9
    iget v6, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    if-ge v5, v6, :cond_c

    .line 230
    iget v6, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    mul-int/2addr v6, v4

    add-int/2addr v6, v5

    .line 231
    iget-object v7, v0, Lcom/cq/duel/core/Vision$Patch;->selected:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_b

    iget-object v7, v0, Lcom/cq/duel/core/Vision$Patch;->rgb:[I

    aget v6, v7, v6

    iget-object v7, v1, Lcom/cq/duel/core/Pixels;->argb:[I

    add-int v8, v21, v4

    iget v9, v1, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v8, v9

    add-int/2addr v8, v11

    add-int/2addr v8, v5

    aget v7, v7, v8

    invoke-static {v6, v7}, Lcom/cq/duel/core/Vision;->access$300(II)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v2, v6

    .line 229
    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 233
    :cond_d
    iget v4, v0, Lcom/cq/duel/core/Vision$Patch;->selectedCount:I

    if-nez v4, :cond_e

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    goto :goto_a

    :cond_e
    long-to-double v2, v2

    iget v4, v0, Lcom/cq/duel/core/Vision$Patch;->selectedCount:I

    int-to-double v4, v4

    const-wide v6, 0x4087e80000000000L    # 765.0

    mul-double/2addr v4, v6

    div-double v4, v2, v4

    :goto_a
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 200
    :cond_f
    move/from16 v17, v5

    move-wide/from16 v19, v6

    move/from16 v18, v9

    move/from16 v21, v11

    move v11, v10

    .line 201
    :goto_b
    nop

    .line 202
    iget v2, v0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_12

    .line 203
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    iget v4, v0, Lcom/cq/duel/core/Vision$Patch;->h:I

    if-ge v2, v4, :cond_11

    const/4 v4, 0x0

    :goto_d
    iget v5, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    if-ge v4, v5, :cond_10

    iget-object v5, v1, Lcom/cq/duel/core/Pixels;->argb:[I

    add-int v6, v21, v2

    iget v7, v1, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v6, v11

    add-int/2addr v6, v4

    aget v5, v5, v6

    invoke-static {v5}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 204
    :cond_11
    const/16 v2, 0x19

    if-ge v3, v2, :cond_13

    move-wide/from16 v6, v19

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v9, 0x2

    goto/16 :goto_13

    .line 202
    :cond_12
    const/4 v3, 0x0

    .line 206
    :cond_13
    nop

    .line 207
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_e
    iget v6, v0, Lcom/cq/duel/core/Vision$Patch;->h:I

    if-ge v2, v6, :cond_18

    const/4 v6, 0x0

    :goto_f
    iget v7, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    if-ge v6, v7, :cond_17

    .line 208
    iget-object v7, v1, Lcom/cq/duel/core/Pixels;->argb:[I

    add-int v8, v21, v2

    iget v9, v1, Lcom/cq/duel/core/Pixels;->width:I

    mul-int/2addr v8, v9

    add-int/2addr v8, v11

    add-int/2addr v8, v6

    aget v7, v7, v8

    .line 209
    iget v8, v0, Lcom/cq/duel/core/Vision$Patch;->mode:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_15

    invoke-static {v7}, Lcom/cq/duel/core/Vision;->access$000(I)I

    move-result v7

    int-to-double v7, v7

    int-to-double v12, v3

    const-wide v15, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v12, v15

    cmpl-double v7, v7, v12

    if-lez v7, :cond_14

    move v7, v14

    goto :goto_10

    :cond_14
    const/4 v7, 0x0

    goto :goto_10

    :cond_15
    invoke-static {v7}, Lcom/cq/duel/core/Vision;->access$200(I)Z

    move-result v7

    .line 210
    :goto_10
    if-eqz v7, :cond_16

    add-int/lit8 v4, v4, 0x1

    iget-object v7, v0, Lcom/cq/duel/core/Vision$Patch;->ink:[Z

    iget v8, v0, Lcom/cq/duel/core/Vision$Patch;->w:I

    mul-int/2addr v8, v2

    add-int/2addr v8, v6

    aget-boolean v7, v7, v8

    if-eqz v7, :cond_16

    add-int/lit8 v5, v5, 0x1

    .line 207
    :cond_16
    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    :cond_17
    const/4 v9, 0x2

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 212
    :cond_18
    const/4 v9, 0x2

    iget v2, v0, Lcom/cq/duel/core/Vision$Patch;->inkCount:I

    add-int/2addr v2, v4

    if-nez v2, :cond_19

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    goto :goto_11

    :cond_19
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    int-to-double v5, v5

    mul-double/2addr v5, v2

    iget v2, v0, Lcom/cq/duel/core/Vision$Patch;->inkCount:I

    add-int/2addr v4, v2

    int-to-double v2, v4

    div-double/2addr v5, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double v4, v2, v5

    .line 213
    :goto_11
    nop

    .line 235
    :goto_12
    move-wide/from16 v6, v19

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    move-wide v6, v4

    goto :goto_13

    .line 198
    :cond_1a
    move/from16 v17, v5

    move/from16 v18, v9

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move v9, v8

    .line 196
    :goto_13
    add-int/lit8 v4, v18, 0x1

    move v8, v9

    move/from16 v5, v17

    move v9, v4

    goto/16 :goto_1

    :cond_1b
    move/from16 v17, v5

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-int/lit8 v5, v17, 0x1

    goto/16 :goto_0

    .line 237
    :cond_1c
    return-wide v6
.end method
