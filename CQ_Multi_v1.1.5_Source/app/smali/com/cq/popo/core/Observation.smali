.class public final Lcom/cq/popo/core/Observation;
.super Ljava/lang/Object;
.source "Observation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/core/Observation$Point;,
        Lcom/cq/popo/core/Observation$Product;,
        Lcom/cq/popo/core/Observation$Screen;
    }
.end annotation


# instance fields
.field public quiz:Lcom/cq/popo/QuizSnapshot;

.field public duel:Lcom/cq/popo/DuelSnapshot;

.field public final flags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public height:F

.field public itemType:Ljava/lang/String;

.field public final points:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/cq/popo/core/Observation$Point;",
            ">;"
        }
    .end annotation
.end field

.field public final products:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/core/Observation$Product;",
            ">;"
        }
    .end annotation
.end field

.field public railPixels:[I

.field public railSignature:J

.field public final screen:Lcom/cq/popo/core/Observation$Screen;

.field public width:F


# direct methods
.method public constructor <init>(Lcom/cq/popo/core/Observation$Screen;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/core/Observation;->points:Ljava/util/Map;

    .line 14
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/core/Observation;->flags:Ljava/util/Set;

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/core/Observation;->products:Ljava/util/List;

    .line 18
    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    .line 19
    const/high16 v0, 0x44400000    # 768.0f

    iput v0, p0, Lcom/cq/popo/core/Observation;->width:F

    const v0, 0x43b18000    # 355.0f

    iput v0, p0, Lcom/cq/popo/core/Observation;->height:F

    .line 20
    iput-object p1, p0, Lcom/cq/popo/core/Observation;->screen:Lcom/cq/popo/core/Observation$Screen;

    return-void
.end method


# virtual methods
.method public at(Ljava/lang/String;FF)Lcom/cq/popo/core/Observation;
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/cq/popo/core/Observation;->points:Ljava/util/Map;

    new-instance v1, Lcom/cq/popo/core/Observation$Point;

    invoke-direct {v1, p2, p3}, Lcom/cq/popo/core/Observation$Point;-><init>(FF)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public flag(Ljava/lang/String;)Lcom/cq/popo/core/Observation;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/cq/popo/core/Observation;->flags:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public has(Ljava/lang/String;)Z
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/cq/popo/core/Observation;->flags:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public item(Ljava/lang/String;)Lcom/cq/popo/core/Observation;
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/cq/popo/core/Observation;->itemType:Ljava/lang/String;

    return-object p0
.end method

.method public p(Ljava/lang/String;)Lcom/cq/popo/core/Observation$Point;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/cq/popo/core/Observation;->points:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cq/popo/core/Observation$Point;

    return-object p1
.end method

.method public signature(J)Lcom/cq/popo/core/Observation;
    .locals 0

    .line 24
    iput-wide p1, p0, Lcom/cq/popo/core/Observation;->railSignature:J

    return-object p0
.end method
