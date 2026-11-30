.class final Lcom/cq/popo/MultiGestureBroker$Request;
.super Ljava/lang/Object;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiGestureBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field accepted:Z

.field final callback:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

.field final current:Lcom/cq/duel/TouchController$Guard;

.field final duration:J

.field finished:Z

.field finishedReason:Ljava/lang/String;

.field final generation:J

.field final geometry:Lcom/cq/popo/PaneGeometry;

.field final handler:Landroid/os/Handler;

.field final id:J

.field volatile invalidReason:Ljava/lang/String;

.field joinedAt:J

.field final onActualAccepted:Ljava/lang/Runnable;

.field final original:Landroid/accessibilityservice/GestureDescription;

.field final pane:Lcom/cq/popo/PopoService;

.field participated:Z

.field final repeat:Z

.field final tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Track;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(JLcom/cq/popo/PopoService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;Z)V
    .locals 1

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 328
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    .line 332
    iput-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->id:J

    iput-object p3, p0, Lcom/cq/popo/MultiGestureBroker$Request;->pane:Lcom/cq/popo/PopoService;

    iput-object p4, p0, Lcom/cq/popo/MultiGestureBroker$Request;->original:Landroid/accessibilityservice/GestureDescription;

    iput-object p5, p0, Lcom/cq/popo/MultiGestureBroker$Request;->callback:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    iput-object p6, p0, Lcom/cq/popo/MultiGestureBroker$Request;->handler:Landroid/os/Handler;

    iput-object p7, p0, Lcom/cq/popo/MultiGestureBroker$Request;->onActualAccepted:Ljava/lang/Runnable;

    iput-object p8, p0, Lcom/cq/popo/MultiGestureBroker$Request;->current:Lcom/cq/duel/TouchController$Guard;

    iput-boolean p9, p0, Lcom/cq/popo/MultiGestureBroker$Request;->repeat:Z

    .line 333
    invoke-virtual {p3}, Lcom/cq/popo/PopoService;->geometry()Lcom/cq/popo/PaneGeometry;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-virtual {p3}, Lcom/cq/popo/PopoService;->generation()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->generation:J

    .line 334
    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->geometry:Lcom/cq/popo/PaneGeometry;

    if-eqz p1, :cond_1

    .line 335
    const-wide/16 p1, 0x0

    const/4 p3, 0x0

    :goto_0
    invoke-virtual {p4}, Landroid/accessibilityservice/GestureDescription;->getStrokeCount()I

    move-result p5

    if-ge p3, p5, :cond_0

    new-instance p5, Lcom/cq/popo/MultiGestureBroker$Track;

    invoke-virtual {p4, p3}, Landroid/accessibilityservice/GestureDescription;->getStroke(I)Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    move-result-object p6

    iget-object p7, p0, Lcom/cq/popo/MultiGestureBroker$Request;->geometry:Lcom/cq/popo/PaneGeometry;

    invoke-direct {p5, p6, p7}, Lcom/cq/popo/MultiGestureBroker$Track;-><init>(Landroid/accessibilityservice/GestureDescription$StrokeDescription;Lcom/cq/popo/PaneGeometry;)V

    iget-object p6, p0, Lcom/cq/popo/MultiGestureBroker$Request;->tracks:Ljava/util/List;

    invoke-interface {p6, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-wide p6, p5, Lcom/cq/popo/MultiGestureBroker$Track;->start:J

    iget-wide p8, p5, Lcom/cq/popo/MultiGestureBroker$Track;->duration:J

    add-long/2addr p6, p8

    invoke-static {p1, p2, p6, p7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 336
    :cond_0
    iput-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Request;->duration:J

    .line 337
    return-void

    .line 334
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "pane unavailable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
