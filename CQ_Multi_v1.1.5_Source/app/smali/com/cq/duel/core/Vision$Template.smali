.class final Lcom/cq/duel/core/Vision$Template;
.super Ljava/lang/Object;
.source "Vision.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/Vision;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Template"
.end annotation


# instance fields
.field final patches:[Lcom/cq/duel/core/Vision$Patch;

.field final screen:Lcom/cq/duel/core/DuelEngine$Screen;

.field final zeroOnly:Z


# direct methods
.method constructor <init>(Lcom/cq/duel/core/DuelEngine$Screen;[Lcom/cq/duel/core/Vision$Patch;Z)V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/core/Vision$Template;->screen:Lcom/cq/duel/core/DuelEngine$Screen;

    iput-object p2, p0, Lcom/cq/duel/core/Vision$Template;->patches:[Lcom/cq/duel/core/Vision$Patch;

    iput-boolean p3, p0, Lcom/cq/duel/core/Vision$Template;->zeroOnly:Z

    return-void
.end method


# virtual methods
.method score(Lcom/cq/duel/core/Pixels;)D
    .locals 10

    .line 136
    nop

    .line 137
    iget-object v0, p0, Lcom/cq/duel/core/Vision$Template;->patches:[Lcom/cq/duel/core/Vision$Patch;

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    aget-object v5, v0, v4

    .line 138
    invoke-virtual {v5, p1}, Lcom/cq/duel/core/Vision$Patch;->score(Lcom/cq/duel/core/Pixels;)D

    move-result-wide v6

    iget-wide v8, v5, Lcom/cq/duel/core/Vision$Patch;->limit:D

    div-double/2addr v6, v8

    .line 139
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    cmpl-double v5, v6, v8

    if-lez v5, :cond_0

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    return-wide v0

    .line 140
    :cond_0
    add-double/2addr v2, v6

    .line 137
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 142
    :cond_1
    iget-object p1, p0, Lcom/cq/duel/core/Vision$Template;->patches:[Lcom/cq/duel/core/Vision$Patch;

    array-length p1, p1

    int-to-double v0, p1

    div-double/2addr v2, v0

    return-wide v2
.end method
