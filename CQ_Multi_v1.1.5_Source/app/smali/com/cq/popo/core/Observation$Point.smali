.class public final Lcom/cq/popo/core/Observation$Point;
.super Ljava/lang/Object;
.source "Observation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/core/Observation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Point"
.end annotation


# instance fields
.field public final x:F

.field public final y:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/popo/core/Observation$Point;->x:F

    iput p2, p0, Lcom/cq/popo/core/Observation$Point;->y:F

    return-void
.end method
