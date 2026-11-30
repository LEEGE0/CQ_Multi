.class final Lcom/cq/popo/PaneActionFence;
.super Ljava/lang/Object;
.source "PaneActionFence.java"


# instance fields
.field private final capturedAt:J

.field private final generation:J

.field private final ownership:J

.field private volatile sceneCurrent:Z

.field private final session:I

.field private final sourceScreen:Ljava/lang/String;


# direct methods
.method constructor <init>(IJJJ)V
    .locals 9

    .line 8
    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/PaneActionFence;-><init>(IJJJLjava/lang/String;)V

    return-void
.end method

.method constructor <init>(IJJJLjava/lang/String;)V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/PaneActionFence;->sceneCurrent:Z

    .line 9
    iput p1, p0, Lcom/cq/popo/PaneActionFence;->session:I

    iput-wide p2, p0, Lcom/cq/popo/PaneActionFence;->generation:J

    iput-wide p4, p0, Lcom/cq/popo/PaneActionFence;->ownership:J

    iput-wide p6, p0, Lcom/cq/popo/PaneActionFence;->capturedAt:J

    iput-object p8, p0, Lcom/cq/popo/PaneActionFence;->sourceScreen:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method fresh(J)Z
    .locals 4

    .line 15
    iget-wide v0, p0, Lcom/cq/popo/PaneActionFence;->capturedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PaneActionFence;->capturedAt:J

    cmp-long v0, v0, p1

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/cq/popo/PaneActionFence;->capturedAt:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x708

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method observe(Ljava/lang/String;)Z
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/cq/popo/PaneActionFence;->sourceScreen:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PaneActionFence;->sourceScreen:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/PaneActionFence;->sceneCurrent:Z

    :cond_0
    iget-boolean p1, p0, Lcom/cq/popo/PaneActionFence;->sceneCurrent:Z

    return p1
.end method

.method owns(IJJZZ)Z
    .locals 0

    .line 13
    if-eqz p6, :cond_0

    if-nez p7, :cond_0

    iget p6, p0, Lcom/cq/popo/PaneActionFence;->session:I

    if-ne p6, p1, :cond_0

    iget-wide p6, p0, Lcom/cq/popo/PaneActionFence;->generation:J

    cmp-long p1, p6, p2

    if-nez p1, :cond_0

    iget-wide p1, p0, Lcom/cq/popo/PaneActionFence;->ownership:J

    cmp-long p1, p1, p4

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method sceneCurrent()Z
    .locals 1

    .line 11
    iget-boolean v0, p0, Lcom/cq/popo/PaneActionFence;->sceneCurrent:Z

    return v0
.end method
