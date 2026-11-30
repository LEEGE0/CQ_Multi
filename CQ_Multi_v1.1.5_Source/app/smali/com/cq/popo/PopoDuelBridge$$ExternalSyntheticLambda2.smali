.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:Lcom/cq/duel/core/TapTarget;

.field public final synthetic f$10:Ljava/lang/Integer;

.field public final synthetic f$11:J

.field public final synthetic f$12:J

.field public final synthetic f$2:Lcom/cq/duel/TouchController$Guard;

.field public final synthetic f$3:Lcom/cq/duel/core/DuelEngine$Decision;

.field public final synthetic f$4:I

.field public final synthetic f$5:J

.field public final synthetic f$6:J

.field public final synthetic f$7:J

.field public final synthetic f$8:Lcom/cq/popo/DuelSnapshot;

.field public final synthetic f$9:Landroid/graphics/Rect;


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/core/DuelEngine$Decision;IJJJLcom/cq/popo/DuelSnapshot;Landroid/graphics/Rect;Ljava/lang/Integer;JJ)V
    .locals 3

    .line 0
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$0:Lcom/cq/popo/PopoDuelBridge;

    move-object v1, p2

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$1:Lcom/cq/duel/core/TapTarget;

    move-object v1, p3

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$2:Lcom/cq/duel/TouchController$Guard;

    move-object v1, p4

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$3:Lcom/cq/duel/core/DuelEngine$Decision;

    move v1, p5

    iput v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$4:I

    move-wide v1, p6

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$5:J

    move-wide v1, p8

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$6:J

    move-wide v1, p10

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$7:J

    move-object v1, p12

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$8:Lcom/cq/popo/DuelSnapshot;

    move-object/from16 v1, p13

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$9:Landroid/graphics/Rect;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$10:Ljava/lang/Integer;

    move-wide/from16 v1, p15

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$11:J

    move-wide/from16 v1, p17

    iput-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$12:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 21

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget-object v2, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$1:Lcom/cq/duel/core/TapTarget;

    iget-object v3, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$2:Lcom/cq/duel/TouchController$Guard;

    iget-object v4, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$3:Lcom/cq/duel/core/DuelEngine$Decision;

    iget v5, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$4:I

    iget-wide v6, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$5:J

    iget-wide v8, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$6:J

    iget-wide v10, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$7:J

    iget-object v12, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$8:Lcom/cq/popo/DuelSnapshot;

    iget-object v13, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$9:Landroid/graphics/Rect;

    iget-object v14, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$10:Ljava/lang/Integer;

    move-object/from16 v19, v1

    move-object/from16 v20, v2

    iget-wide v1, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$11:J

    move-wide v15, v1

    iget-wide v0, v0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda2;->f$12:J

    move-wide/from16 v17, v0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    invoke-virtual/range {v1 .. v18}, Lcom/cq/popo/PopoDuelBridge;->lambda$onFrame$9$com-cq-popo-PopoDuelBridge(Lcom/cq/duel/core/TapTarget;Lcom/cq/duel/TouchController$Guard;Lcom/cq/duel/core/DuelEngine$Decision;IJJJLcom/cq/popo/DuelSnapshot;Landroid/graphics/Rect;Ljava/lang/Integer;JJ)V

    return-void
.end method
