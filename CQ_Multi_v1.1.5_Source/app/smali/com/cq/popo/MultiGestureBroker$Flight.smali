.class final Lcom/cq/popo/MultiGestureBroker$Flight;
.super Ljava/lang/Object;
.source "MultiGestureBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiGestureBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Flight"
.end annotation


# instance fields
.field aborted:Z

.field batch:Lcom/cq/popo/MultiGestureBroker$Batch;

.field elapsed:J

.field final requests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Request;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cq/popo/MultiGestureBroker$Request;",
            ">;)V"
        }
    .end annotation

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/cq/popo/MultiGestureBroker$Flight;->requests:Ljava/util/List;

    return-void
.end method
