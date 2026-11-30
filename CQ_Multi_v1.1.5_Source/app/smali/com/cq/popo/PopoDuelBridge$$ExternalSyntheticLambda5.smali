.class public final synthetic Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cq/popo/PopoDuelBridge;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/cq/duel/core/CombatInputGate$Foreground;

.field public final synthetic f$4:Landroid/graphics/Rect;

.field public final synthetic f$5:I

.field public final synthetic f$6:J

.field public final synthetic f$7:J


# direct methods
.method public synthetic constructor <init>(Lcom/cq/popo/PopoDuelBridge;IJLcom/cq/duel/core/CombatInputGate$Foreground;Landroid/graphics/Rect;IJJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iput p2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$1:I

    iput-wide p3, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$2:J

    iput-object p5, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$3:Lcom/cq/duel/core/CombatInputGate$Foreground;

    iput-object p6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$4:Landroid/graphics/Rect;

    iput p7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$5:I

    iput-wide p8, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$6:J

    iput-wide p10, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$7:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 0
    iget-object v0, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$0:Lcom/cq/popo/PopoDuelBridge;

    iget v1, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$1:I

    iget-wide v2, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$2:J

    iget-object v4, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$3:Lcom/cq/duel/core/CombatInputGate$Foreground;

    iget-object v5, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$4:Landroid/graphics/Rect;

    iget v6, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$5:I

    iget-wide v7, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$6:J

    iget-wide v9, p0, Lcom/cq/popo/PopoDuelBridge$$ExternalSyntheticLambda5;->f$7:J

    invoke-virtual/range {v0 .. v10}, Lcom/cq/popo/PopoDuelBridge;->lambda$requestForeground$13$com-cq-popo-PopoDuelBridge(IJLcom/cq/duel/core/CombatInputGate$Foreground;Landroid/graphics/Rect;IJJ)V

    return-void
.end method
