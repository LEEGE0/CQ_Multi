.class final Lcom/cq/popo/PopoDuelBridge$StartAttempt;
.super Ljava/lang/Object;
.source "PopoDuelBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PopoDuelBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StartAttempt"
.end annotation


# instance fields
.field volatile acceptedAt:J

.field final bout:J

.field final combat:J

.field volatile latestAt:J

.field volatile loadingAt:J

.field final mapping:J

.field final queuedAt:J

.field final session:I

.field final source:Lcom/cq/popo/DuelSnapshot$FrameSignature;

.field final sourceOverlay:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(IJJJJLcom/cq/popo/DuelSnapshot$FrameSignature;Landroid/graphics/Rect;)V
    .locals 2

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->acceptedAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->loadingAt:J

    iput-wide v0, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->latestAt:J

    .line 63
    iput p1, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->session:I

    iput-wide p2, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->bout:J

    iput-wide p4, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->combat:J

    iput-wide p6, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->mapping:J

    iput-wide p8, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->queuedAt:J

    iput-object p10, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->source:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p11}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object p1, p0, Lcom/cq/popo/PopoDuelBridge$StartAttempt;->sourceOverlay:Landroid/graphics/Rect;

    .line 64
    return-void
.end method
