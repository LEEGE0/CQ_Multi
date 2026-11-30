.class public final Lcom/cq/popo/core/Matcher$Match;
.super Ljava/lang/Object;
.source "Matcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/core/Matcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Match"
.end annotation


# instance fields
.field public final height:I

.field public final score:F

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method public constructor <init>(IIIIF)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/popo/core/Matcher$Match;->x:I

    iput p2, p0, Lcom/cq/popo/core/Matcher$Match;->y:I

    iput p3, p0, Lcom/cq/popo/core/Matcher$Match;->width:I

    iput p4, p0, Lcom/cq/popo/core/Matcher$Match;->height:I

    iput p5, p0, Lcom/cq/popo/core/Matcher$Match;->score:F

    return-void
.end method


# virtual methods
.method public center()Lcom/cq/popo/core/Observation$Point;
    .locals 5

    .line 7
    new-instance v0, Lcom/cq/popo/core/Observation$Point;

    iget v1, p0, Lcom/cq/popo/core/Matcher$Match;->x:I

    int-to-float v1, v1

    iget v2, p0, Lcom/cq/popo/core/Matcher$Match;->width:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/cq/popo/core/Matcher$Match;->y:I

    int-to-float v2, v2

    iget v4, p0, Lcom/cq/popo/core/Matcher$Match;->height:I

    int-to-float v4, v4

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    return-object v0
.end method
