.class Lcom/cq/popo/MultiService$4;
.super Ljava/lang/Object;
.source "MultiService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/MultiService;->showPanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field startX:I

.field startY:I

.field final synthetic this$0:Lcom/cq/popo/MultiService;


# direct methods
.method constructor <init>(Lcom/cq/popo/MultiService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 663
    iput-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 665
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const-wide/16 v0, 0x5dc

    const/4 v2, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    add-long/2addr v3, v0

    invoke-static {p1, v3, v4}, Lcom/cq/popo/MultiService;->access$702(Lcom/cq/popo/MultiService;J)J

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/cq/popo/MultiService$4;->startX:I

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/cq/popo/MultiService$4;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/cq/popo/MultiService$4;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/cq/popo/MultiService$4;->downY:F

    return v2

    .line 666
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne p1, v3, :cond_1

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    add-long/2addr v5, v0

    invoke-static {p1, v5, v6}, Lcom/cq/popo/MultiService;->access$702(Lcom/cq/popo/MultiService;J)J

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/MultiService$4;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v3, p0, Lcom/cq/popo/MultiService$4;->downX:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/cq/popo/MultiService$4;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/cq/popo/MultiService$4;->downY:F

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v0, p2

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$900(Lcom/cq/popo/MultiService;)V

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$1100(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p2}, Lcom/cq/popo/MultiService;->access$1000(Lcom/cq/popo/MultiService;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object v0, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {v0}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-virtual {p1}, Lcom/cq/popo/MultiService;->overlayBounds()Landroid/graphics/Rect;

    return v2

    .line 667
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eq p1, v2, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_3

    :cond_2
    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v5, 0x12c

    add-long/2addr v0, v5

    invoke-static {p1, v0, v1}, Lcom/cq/popo/MultiService;->access$702(Lcom/cq/popo/MultiService;J)J

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p1}, Lcom/cq/popo/MultiService;->access$900(Lcom/cq/popo/MultiService;)V

    iget-object p1, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    const-string p2, "multi-panel"

    invoke-virtual {p1, p2, v4}, Lcom/cq/popo/MultiService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p2}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    const-string v0, "x"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/cq/popo/MultiService$4;->this$0:Lcom/cq/popo/MultiService;

    invoke-static {p2}, Lcom/cq/popo/MultiService;->access$800(Lcom/cq/popo/MultiService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v0, "y"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    return v2
.end method
