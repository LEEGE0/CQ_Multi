.class final Lcom/cq/popo/MultiGestureBroker$Batch;
.super Ljava/lang/Object;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiGestureBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Batch"
.end annotation


# instance fields
.field final builder:Landroid/accessibilityservice/GestureDescription$Builder;

.field cleanupOnly:Z

.field count:I

.field final duration:J

.field finishAt:J

.field gesture:Landroid/accessibilityservice/GestureDescription;

.field hasEvents:Z

.field final id:J

.field physicalReported:Z

.field final releases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Request;",
            ">;"
        }
    .end annotation
.end field

.field final sources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Request;",
            ">;"
        }
    .end annotation
.end field

.field final updates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Update;",
            ">;"
        }
    .end annotation
.end field

.field watchdog:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(J)V
    .locals 2

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 355
    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->access$200()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->id:J

    new-instance v0, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v0}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->builder:Landroid/accessibilityservice/GestureDescription$Builder;

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->updates:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->releases:Ljava/util/List;

    .line 357
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    .line 358
    iput-wide p1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->duration:J

    return-void
.end method


# virtual methods
.method add(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)V
    .locals 1

    .line 359
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/cq/popo/MultiGestureBroker$Batch;->add(Landroid/accessibilityservice/GestureDescription$StrokeDescription;Z)V

    return-void
.end method

.method add(Landroid/accessibilityservice/GestureDescription$StrokeDescription;Z)V
    .locals 2

    .line 360
    iget v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->count:I

    invoke-static {}, Lcom/cq/popo/MultiGestureBroker;->access$300()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->builder:Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-virtual {v0, p1}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    iget p1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->count:I

    iget-boolean p1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->hasEvents:Z

    or-int/2addr p1, p2

    iput-boolean p1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->hasEvents:Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "stroke cap"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method source(Lcom/cq/popo/MultiGestureBroker$Request;)V
    .locals 1

    .line 361
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->sources:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/cq/popo/MultiGestureBroker$Batch;->cleanupOnly:Z

    return-void
.end method
