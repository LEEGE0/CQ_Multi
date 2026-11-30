.class Lcom/cq/duel/TouchController$2;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "TouchController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/duel/TouchController;->send([Lcom/cq/duel/core/Coordinates$Point;ZLjava/lang/Runnable;Ljava/lang/Runnable;Lcom/cq/duel/TouchController$Guard;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cq/duel/TouchController;

.field final synthetic val$id:J

.field final synthetic val$issuedEpoch:I

.field final synthetic val$onCompleted:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/cq/duel/TouchController;JILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    iput-wide p2, p0, Lcom/cq/duel/TouchController$2;->val$id:J

    iput p4, p0, Lcom/cq/duel/TouchController$2;->val$issuedEpoch:I

    iput-object p5, p0, Lcom/cq/duel/TouchController$2;->val$onCompleted:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method

.method private done(Z)V
    .locals 5

    .line 146
    iget-object v0, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    monitor-enter v0

    .line 147
    :try_start_0
    iget-wide v1, p0, Lcom/cq/duel/TouchController$2;->val$id:J

    iget-object v3, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v3}, Lcom/cq/duel/TouchController;->access$1400(Lcom/cq/duel/TouchController;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$300(Lcom/cq/duel/TouchController;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 148
    :cond_0
    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/cq/duel/TouchController;->access$302(Lcom/cq/duel/TouchController;Z)Z

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$1500(Lcom/cq/duel/TouchController;)V

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_1

    const-string v3, "cancelled "

    goto :goto_0

    :cond_1
    const-string v3, "completed "

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/cq/duel/TouchController$2;->val$id:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/cq/duel/TouchController;->access$1600(Lcom/cq/duel/TouchController;Ljava/lang/String;)V

    .line 149
    if-nez p1, :cond_2

    iget v1, p0, Lcom/cq/duel/TouchController$2;->val$issuedEpoch:I

    iget-object v2, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v2}, Lcom/cq/duel/TouchController;->access$1700(Lcom/cq/duel/TouchController;)I

    move-result v2

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->val$onCompleted:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->val$onCompleted:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 150
    :cond_2
    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$000(Lcom/cq/duel/TouchController;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 151
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x14

    add-long/2addr v1, v3

    invoke-static {p1, v1, v2}, Lcom/cq/duel/TouchController;->access$402(Lcom/cq/duel/TouchController;J)J

    .line 152
    :cond_3
    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {p1}, Lcom/cq/duel/TouchController;->access$1800(Lcom/cq/duel/TouchController;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {p1}, Lcom/cq/duel/TouchController;->access$1900(Lcom/cq/duel/TouchController;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {p1}, Lcom/cq/duel/TouchController;->access$2000(Lcom/cq/duel/TouchController;)J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-ltz p1, :cond_4

    .line 153
    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {p1}, Lcom/cq/duel/TouchController;->access$2100(Lcom/cq/duel/TouchController;)Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$1800(Lcom/cq/duel/TouchController;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {p1}, Lcom/cq/duel/TouchController;->access$2100(Lcom/cq/duel/TouchController;)Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {v1}, Lcom/cq/duel/TouchController;->access$1800(Lcom/cq/duel/TouchController;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 155
    :cond_4
    iget-object p1, p0, Lcom/cq/duel/TouchController$2;->this$0:Lcom/cq/duel/TouchController;

    invoke-static {p1}, Lcom/cq/duel/TouchController;->access$500(Lcom/cq/duel/TouchController;)V

    .line 157
    :cond_5
    monitor-exit v0

    return-void

    .line 147
    :cond_6
    :goto_1
    monitor-exit v0

    return-void

    .line 157
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 0

    .line 159
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController$2;->done(Z)V

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 0

    .line 158
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/cq/duel/TouchController$2;->done(Z)V

    return-void
.end method
