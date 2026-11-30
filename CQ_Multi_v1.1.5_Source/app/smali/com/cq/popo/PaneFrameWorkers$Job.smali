.class final Lcom/cq/popo/PaneFrameWorkers$Job;
.super Ljava/lang/Object;
.source "PaneFrameWorkers.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/PaneFrameWorkers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Job"
.end annotation


# static fields
.field static final DONE:I = 0x2

.field static final PENDING:I = 0x0

.field static final RUNNING:I = 0x1


# instance fields
.field final index:I

.field state:I

.field final task:Lcom/cq/popo/PaneFrameWorkers$Task;

.field final synthetic this$0:Lcom/cq/popo/PaneFrameWorkers;


# direct methods
.method constructor <init>(Lcom/cq/popo/PaneFrameWorkers;ILcom/cq/popo/PaneFrameWorkers$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    const/4 p1, 0x0

    iput p1, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    .line 116
    iput p2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    .line 117
    iput-object p3, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->task:Lcom/cq/popo/PaneFrameWorkers$Task;

    .line 118
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 121
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$000(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 122
    :try_start_0
    iget v1, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 123
    :cond_0
    const/4 v1, 0x1

    iput v1, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    .line 124
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 126
    const/4 v0, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    :try_start_1
    iget-object v4, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->task:Lcom/cq/popo/PaneFrameWorkers$Task;

    invoke-interface {v4}, Lcom/cq/popo/PaneFrameWorkers$Task;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 130
    nop

    .line 131
    iget-object v4, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v4}, Lcom/cq/popo/PaneFrameWorkers;->access$000(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 132
    :try_start_2
    iput v2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    .line 133
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v2}, Lcom/cq/popo/PaneFrameWorkers;->access$100(Lcom/cq/popo/PaneFrameWorkers;)[Lcom/cq/popo/PaneFrameWorkers$Job;

    move-result-object v2

    iget v5, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aget-object v2, v2, v5

    if-ne v2, p0, :cond_1

    .line 134
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v2}, Lcom/cq/popo/PaneFrameWorkers;->access$100(Lcom/cq/popo/PaneFrameWorkers;)[Lcom/cq/popo/PaneFrameWorkers$Job;

    move-result-object v2

    iget v3, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aput-object v0, v2, v3

    .line 135
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$200(Lcom/cq/popo/PaneFrameWorkers;)Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    .line 137
    :cond_1
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 139
    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$300(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 141
    :try_start_3
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$300(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 142
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 137
    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    .line 127
    :catchall_2
    move-exception v4

    .line 130
    nop

    .line 131
    iget-object v4, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v4}, Lcom/cq/popo/PaneFrameWorkers;->access$000(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 132
    :try_start_5
    iput v2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->state:I

    .line 133
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v2}, Lcom/cq/popo/PaneFrameWorkers;->access$100(Lcom/cq/popo/PaneFrameWorkers;)[Lcom/cq/popo/PaneFrameWorkers$Job;

    move-result-object v2

    iget v5, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aget-object v2, v2, v5

    if-ne v2, p0, :cond_2

    .line 134
    iget-object v2, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v2}, Lcom/cq/popo/PaneFrameWorkers;->access$100(Lcom/cq/popo/PaneFrameWorkers;)[Lcom/cq/popo/PaneFrameWorkers$Job;

    move-result-object v2

    iget v3, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->index:I

    aput-object v0, v2, v3

    .line 135
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$200(Lcom/cq/popo/PaneFrameWorkers;)Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    .line 137
    :cond_2
    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 139
    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$300(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 141
    :try_start_6
    iget-object v0, p0, Lcom/cq/popo/PaneFrameWorkers$Job;->this$0:Lcom/cq/popo/PaneFrameWorkers;

    invoke-static {v0}, Lcom/cq/popo/PaneFrameWorkers;->access$300(Lcom/cq/popo/PaneFrameWorkers;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 144
    :goto_0
    goto :goto_1

    .line 142
    :catchall_3
    move-exception v0

    .line 146
    :cond_3
    :goto_1
    nop

    .line 147
    return-void

    .line 137
    :catchall_4
    move-exception v0

    :try_start_7
    monitor-exit v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    throw v0

    .line 124
    :catchall_5
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    throw v1
.end method
