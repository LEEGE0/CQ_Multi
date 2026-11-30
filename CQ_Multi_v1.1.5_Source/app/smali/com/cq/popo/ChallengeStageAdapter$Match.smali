.class final Lcom/cq/popo/ChallengeStageAdapter$Match;
.super Ljava/lang/Object;
.source "ChallengeStageAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ChallengeStageAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Match"
.end annotation


# instance fields
.field final h:I

.field final score:F

.field final w:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIF)V
    .locals 0

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    iput p2, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->y:I

    iput p3, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->w:I

    iput p4, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->h:I

    iput p5, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->score:F

    return-void
.end method


# virtual methods
.method cx()F
    .locals 3

    .line 176
    iget v0, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->x:I

    int-to-float v0, v0

    iget v1, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->w:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method cy()F
    .locals 3

    .line 176
    iget v0, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->y:I

    int-to-float v0, v0

    iget v1, p0, Lcom/cq/popo/ChallengeStageAdapter$Match;->h:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method
