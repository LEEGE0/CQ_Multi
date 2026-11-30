.class Lcom/cq/popo/GameWindowPolicy$1;
.super Ljava/lang/Object;
.source "GameWindowPolicy.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/GameWindowPolicy;->candidates(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/cq/popo/GameWindowPolicy$Candidate;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/cq/popo/GameWindowPolicy$Candidate;Lcom/cq/popo/GameWindowPolicy$Candidate;)I
    .locals 2

    .line 56
    iget v0, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    iget v1, p2, Lcom/cq/popo/GameWindowPolicy$Candidate;->top:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    iget p2, p2, Lcom/cq/popo/GameWindowPolicy$Candidate;->left:I

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 55
    check-cast p1, Lcom/cq/popo/GameWindowPolicy$Candidate;

    check-cast p2, Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/GameWindowPolicy$1;->compare(Lcom/cq/popo/GameWindowPolicy$Candidate;Lcom/cq/popo/GameWindowPolicy$Candidate;)I

    move-result p1

    return p1
.end method
