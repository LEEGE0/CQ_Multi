.class final Lcom/cq/popo/MultiGestureBroker$Update;
.super Ljava/lang/Object;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiGestureBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

.field final delay:J

.field final previousContinued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

.field final progress:J

.field final track:Lcom/cq/popo/MultiGestureBroker$Track;

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiGestureBroker$Track;JJLandroid/accessibilityservice/GestureDescription$StrokeDescription;FF)V
    .locals 0

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->track:Lcom/cq/popo/MultiGestureBroker$Track;

    iput-wide p2, p0, Lcom/cq/popo/MultiGestureBroker$Update;->progress:J

    iput-wide p4, p0, Lcom/cq/popo/MultiGestureBroker$Update;->delay:J

    iput-object p6, p0, Lcom/cq/popo/MultiGestureBroker$Update;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iget-object p1, p1, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iput-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->previousContinued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iput p7, p0, Lcom/cq/popo/MultiGestureBroker$Update;->x:F

    iput p8, p0, Lcom/cq/popo/MultiGestureBroker$Update;->y:F

    return-void
.end method


# virtual methods
.method commit(Z)V
    .locals 3

    .line 352
    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Update;->track:Lcom/cq/popo/MultiGestureBroker$Track;

    iget-wide v1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->progress:J

    iput-wide v1, v0, Lcom/cq/popo/MultiGestureBroker$Track;->progress:J

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Update;->track:Lcom/cq/popo/MultiGestureBroker$Track;

    iget-wide v1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->delay:J

    iput-wide v1, v0, Lcom/cq/popo/MultiGestureBroker$Track;->delay:J

    iget-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Update;->track:Lcom/cq/popo/MultiGestureBroker$Track;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->previousContinued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    :goto_0
    iput-object p1, v0, Lcom/cq/popo/MultiGestureBroker$Track;->continued:Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->track:Lcom/cq/popo/MultiGestureBroker$Track;

    iget v0, p0, Lcom/cq/popo/MultiGestureBroker$Update;->x:F

    iput v0, p1, Lcom/cq/popo/MultiGestureBroker$Track;->x:F

    iget-object p1, p0, Lcom/cq/popo/MultiGestureBroker$Update;->track:Lcom/cq/popo/MultiGestureBroker$Track;

    iget v0, p0, Lcom/cq/popo/MultiGestureBroker$Update;->y:F

    iput v0, p1, Lcom/cq/popo/MultiGestureBroker$Track;->y:F

    return-void
.end method
