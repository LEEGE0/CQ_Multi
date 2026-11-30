.class final Lkr/cq/common/quiz/QuizVision$Match;
.super Ljava/lang/Object;
.source "QuizVision.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/QuizVision;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Match"
.end annotation


# instance fields
.field final colorConsistent:Z

.field final scores:[D


# direct methods
.method constructor <init>([DZ)V
    .locals 0

    .line 661
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 662
    iput-object p1, p0, Lkr/cq/common/quiz/QuizVision$Match;->scores:[D

    .line 663
    iput-boolean p2, p0, Lkr/cq/common/quiz/QuizVision$Match;->colorConsistent:Z

    .line 664
    return-void
.end method
