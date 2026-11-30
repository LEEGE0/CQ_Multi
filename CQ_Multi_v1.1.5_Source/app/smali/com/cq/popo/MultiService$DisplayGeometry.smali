.class final Lcom/cq/popo/MultiService$DisplayGeometry;
.super Ljava/lang/Object;
.source "MultiService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DisplayGeometry"
.end annotation


# instance fields
.field final client:Landroid/graphics/Rect;

.field final cutouts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/graphics/Rect;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    .line 368
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$DisplayGeometry;->client:Landroid/graphics/Rect;

    iput-object p2, p0, Lcom/cq/popo/MultiService$DisplayGeometry;->cutouts:Ljava/util/List;

    return-void
.end method
