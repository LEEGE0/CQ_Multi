.class public final Lcom/cq/popo/GameWindowPolicy$Candidate;
.super Ljava/lang/Object;
.source "GameWindowPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/GameWindowPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Candidate"
.end annotation


# instance fields
.field public final bottom:I

.field public final id:I

.field public final layer:I

.field public final left:I

.field public final packageName:Ljava/lang/String;

.field public final right:I

.field public final top:I

.field public final userApproved:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIIII)V
    .locals 9

    .line 23
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/GameWindowPolicy$Candidate;-><init>(Ljava/lang/String;IIIIIIZ)V

    .line 24
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIIIZ)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    iput p2, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    iput p3, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iput p4, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iput p5, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    iput p6, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    iput p7, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->layer:I

    iput-boolean p8, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->userApproved:Z

    .line 27
    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;I)Z
    .locals 1

    .line 29
    iget v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-ne v0, p2, :cond_0

    iget-object p2, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public valid()Z
    .locals 4

    .line 28
    iget-object v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/cq/popo/GameWindowPolicy;->gamePackage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->userApproved:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/cq/popo/GameWindowPolicy;->manualPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    int-to-long v0, v0

    iget v2, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    iget v1, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    if-le v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
