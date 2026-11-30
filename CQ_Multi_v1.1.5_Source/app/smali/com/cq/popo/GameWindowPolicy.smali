.class public final Lcom/cq/popo/GameWindowPolicy;
.super Ljava/lang/Object;
.source "GameWindowPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/GameWindowPolicy$Cover;,
        Lcom/cq/popo/GameWindowPolicy$Candidate;
    }
.end annotation


# static fields
.field public static final CQ_PACKAGE:Ljava/lang/String; = "com.nhnent.SKQUEST"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static automaticCandidates(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;"
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget-object v2, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-static {v2}, Lcom/cq/popo/GameWindowPolicy;->gamePackage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lcom/cq/popo/GameWindowPolicy;->candidates(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static candidates(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 49
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cq/popo/GameWindowPolicy$Candidate;

    .line 50
    invoke-virtual {v1}, Lcom/cq/popo/GameWindowPolicy$Candidate;->valid()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    nop

    .line 52
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v3, v3, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    iget v4, v1, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-ne v3, v4, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 53
    :goto_1
    if-nez v2, :cond_3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_3
    goto :goto_0

    .line 55
    :cond_4
    new-instance p0, Lcom/cq/popo/GameWindowPolicy$1;

    invoke-direct {p0}, Lcom/cq/popo/GameWindowPolicy$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 58
    return-object v0
.end method

.method public static clampPanelAxis(III)I
    .locals 0

    .line 12
    sub-int/2addr p1, p2

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static gamePackage(Ljava/lang/String;)Z
    .locals 1

    .line 13
    const-string v0, "com.nhnent.SKQUEST"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static manualPackage(Ljava/lang/String;)Z
    .locals 1

    .line 15
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "com.android."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 16
    const-string v0, "com.cq.popo.multi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "launcher"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 15
    :goto_0
    return p0
.end method

.method public static position(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 69
    if-nez p0, :cond_0

    const-string p0, "\ucc3d \ubbf8\uc5f0\uacb0"

    return-object p0

    .line 70
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    iget v2, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-eq v1, v2, :cond_1

    .line 71
    iget p1, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v1, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    add-int/2addr p1, v1

    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget v2, v0, Lcom/cq/popo/GameWindowPolicy$Candidate;->right:I

    add-int/2addr v1, v2

    sub-int/2addr p1, v1

    .line 72
    iget v1, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget p0, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    add-int/2addr v1, p0

    iget p0, v0, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v0, v0, Lcom/cq/popo/GameWindowPolicy$Candidate;->bottom:I

    add-int/2addr p0, v0

    sub-int/2addr v1, p0

    .line 73
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le p0, v0, :cond_3

    if-gez p1, :cond_2

    const-string p0, "\uc67c\ucabd"

    goto :goto_0

    :cond_2
    const-string p0, "\uc624\ub978\ucabd"

    goto :goto_0

    :cond_3
    if-gez v1, :cond_4

    const-string p0, "\uc704\ucabd"

    goto :goto_0

    :cond_4
    const-string p0, "\uc544\ub798\ucabd"

    :goto_0
    return-object p0

    .line 75
    :cond_5
    const-string p0, "\uac8c\uc784 \ucc3d"

    return-object p0
.end method

.method public static selected(Ljava/util/List;Ljava/lang/String;I)Lcom/cq/popo/GameWindowPolicy$Candidate;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            ">;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;"
        }
    .end annotation

    .line 65
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-virtual {v0}, Lcom/cq/popo/GameWindowPolicy$Candidate;->valid()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/GameWindowPolicy$Candidate;->matches(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 66
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static unobscured(Lcom/cq/popo/GameWindowPolicy$Candidate;IIIILjava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cq/popo/GameWindowPolicy$Candidate;",
            "IIII",
            "Ljava/util/List<",
            "Lcom/cq/popo/GameWindowPolicy$Cover;",
            ">;)Z"
        }
    .end annotation

    .line 40
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_0
    :goto_0
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/GameWindowPolicy$Cover;

    .line 41
    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->id:I

    iget v2, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    if-eq v1, v2, :cond_0

    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->layer:I

    iget v2, p0, Lcom/cq/popo/GameWindowPolicy$Candidate;->layer:I

    if-le v1, v2, :cond_0

    iget-boolean v1, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->ownOverlay:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 42
    :cond_1
    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->right:I

    if-ge p1, v1, :cond_2

    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->left:I

    if-ge v1, p3, :cond_2

    iget v1, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->bottom:I

    if-ge p2, v1, :cond_2

    iget v0, v0, Lcom/cq/popo/GameWindowPolicy$Cover;->top:I

    if-ge v0, p4, :cond_2

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_2
    goto :goto_0

    .line 44
    :cond_3
    const/4 p0, 0x1

    return p0
.end method
