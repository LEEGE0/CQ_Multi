.class final Lkr/cq/common/quiz/PortraitMatcher$Result;
.super Ljava/lang/Object;
.source "PortraitMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/cq/common/quiz/PortraitMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final colorConsistent:Z

.field final scores:[D


# direct methods
.method constructor <init>([DZ)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkr/cq/common/quiz/PortraitMatcher$Result;->scores:[D

    iput-boolean p2, p0, Lkr/cq/common/quiz/PortraitMatcher$Result;->colorConsistent:Z

    return-void
.end method
