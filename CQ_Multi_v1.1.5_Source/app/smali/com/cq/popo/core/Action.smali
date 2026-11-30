.class public final Lcom/cq/popo/core/Action;
.super Ljava/lang/Object;
.source "Action.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/core/Action$Kind;
    }
.end annotation


# instance fields
.field public final delay:I

.field public final duration:I

.field public final kind:Lcom/cq/popo/core/Action$Kind;

.field public final message:Ljava/lang/String;

.field public final target:Ljava/lang/String;

.field public final x:F

.field public final x2:F

.field public final y:F

.field public final y2:F


# direct methods
.method private constructor <init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;I)V
    .locals 11

    .line 10
    sget-object v0, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    move-object v2, p1

    if-ne v2, v0, :cond_0

    const/16 v0, 0x5a

    goto :goto_0

    :cond_0
    const/16 v0, 0x208

    :goto_0
    move v10, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v10}, Lcom/cq/popo/core/Action;-><init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;II)V

    .line 11
    return-void
.end method

.method private constructor <init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;II)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    iput-object p2, p0, Lcom/cq/popo/core/Action;->target:Ljava/lang/String;

    iput p3, p0, Lcom/cq/popo/core/Action;->x:F

    iput p4, p0, Lcom/cq/popo/core/Action;->y:F

    iput p5, p0, Lcom/cq/popo/core/Action;->x2:F

    iput p6, p0, Lcom/cq/popo/core/Action;->y2:F

    iput-object p7, p0, Lcom/cq/popo/core/Action;->message:Ljava/lang/String;

    iput p8, p0, Lcom/cq/popo/core/Action;->delay:I

    iput p9, p0, Lcom/cq/popo/core/Action;->duration:I

    .line 14
    return-void
.end method

.method public static swipe(FFFFLjava/lang/String;)Lcom/cq/popo/core/Action;
    .locals 10

    .line 20
    new-instance v9, Lcom/cq/popo/core/Action;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    const-string v2, ""

    const/16 v8, 0x578

    move-object v0, v9

    move v3, p0

    move v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/core/Action;-><init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;I)V

    return-object v9
.end method

.method public static tap(Ljava/lang/String;Lcom/cq/popo/core/Observation$Point;Ljava/lang/String;)Lcom/cq/popo/core/Action;
    .locals 10

    .line 17
    if-nez p1, :cond_0

    invoke-static {p2}, Lcom/cq/popo/core/Action;->waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance v9, Lcom/cq/popo/core/Action;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->TAP:Lcom/cq/popo/core/Action$Kind;

    iget v3, p1, Lcom/cq/popo/core/Observation$Point;->x:F

    iget v4, p1, Lcom/cq/popo/core/Observation$Point;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x514

    move-object v0, v9

    move-object v2, p0

    move-object v7, p2

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/core/Action;-><init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;I)V

    move-object p0, v9

    :goto_0
    return-object p0
.end method

.method public static townDrag(FFZLjava/lang/String;)Lcom/cq/popo/core/Action;
    .locals 11

    .line 23
    new-instance v10, Lcom/cq/popo/core/Action;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    const-string v2, "town_scroll"

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v3, p0, v0

    mul-float v6, p1, v0

    if-eqz p2, :cond_0

    const p1, 0x3f547ae1    # 0.83f

    goto :goto_0

    :cond_0
    const p1, 0x3e2e147b    # 0.17f

    :goto_0
    mul-float v5, p0, p1

    const/16 v8, 0x5dc

    const/16 v9, 0x4b0

    move-object v0, v10

    move v4, v6

    move-object v7, p3

    invoke-direct/range {v0 .. v9}, Lcom/cq/popo/core/Action;-><init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;II)V

    return-object v10
.end method

.method public static waitFor(Ljava/lang/String;)Lcom/cq/popo/core/Action;
    .locals 10

    .line 15
    new-instance v9, Lcom/cq/popo/core/Action;

    sget-object v1, Lcom/cq/popo/core/Action$Kind;->NONE:Lcom/cq/popo/core/Action$Kind;

    const-string v2, ""

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x384

    move-object v0, v9

    move-object v7, p0

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/core/Action;-><init>(Lcom/cq/popo/core/Action$Kind;Ljava/lang/String;FFFFLjava/lang/String;I)V

    return-object v9
.end method
