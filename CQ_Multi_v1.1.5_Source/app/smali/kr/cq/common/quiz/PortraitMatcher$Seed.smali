.class final Lkr/cq/common/quiz/PortraitMatcher$Seed;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/PortraitMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Seed"
.end annotation


# instance fields
.field angle:D

.field mirror:Z

.field scale:D

.field score:D

.field x:I

.field y:I


# direct methods
.method constructor <init>(DIIDDZ)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Seed;->score:D

    iput p3, p0, Lkr/cq/common/quiz/PortraitMatcher$Seed;->x:I

    iput p4, p0, Lkr/cq/common/quiz/PortraitMatcher$Seed;->y:I

    iput-wide p5, p0, Lkr/cq/common/quiz/PortraitMatcher$Seed;->angle:D

    iput-wide p7, p0, Lkr/cq/common/quiz/PortraitMatcher$Seed;->scale:D

    iput-boolean p9, p0, Lkr/cq/common/quiz/PortraitMatcher$Seed;->mirror:Z

    .line 21
    return-void
.end method
