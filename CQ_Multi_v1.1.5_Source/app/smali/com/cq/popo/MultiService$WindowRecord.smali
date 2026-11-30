.class final Lcom/cq/popo/MultiService$WindowRecord;
.super Ljava/lang/Object;
.source "MultiService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WindowRecord"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field final id:I

.field final layer:I

.field final pkg:Ljava/lang/String;

.field final region:Landroid/graphics/Region;

.field final title:Ljava/lang/String;

.field final type:I


# direct methods
.method constructor <init>(IIILjava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/graphics/Region;)V
    .locals 0

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    iput p1, p0, Lcom/cq/popo/MultiService$WindowRecord;->id:I

    iput p2, p0, Lcom/cq/popo/MultiService$WindowRecord;->type:I

    iput p3, p0, Lcom/cq/popo/MultiService$WindowRecord;->layer:I

    iput-object p4, p0, Lcom/cq/popo/MultiService$WindowRecord;->pkg:Ljava/lang/String;

    iput-object p5, p0, Lcom/cq/popo/MultiService$WindowRecord;->title:Ljava/lang/String;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p6}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object p1, p0, Lcom/cq/popo/MultiService$WindowRecord;->bounds:Landroid/graphics/Rect;

    .line 231
    const/4 p1, 0x0

    if-eqz p7, :cond_0

    :try_start_0
    new-instance p2, Landroid/graphics/Region;

    invoke-direct {p2, p7}, Landroid/graphics/Region;-><init>(Landroid/graphics/Region;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p1, p2

    goto :goto_0

    :catch_0
    move-exception p2

    :cond_0
    :goto_0
    iput-object p1, p0, Lcom/cq/popo/MultiService$WindowRecord;->region:Landroid/graphics/Region;

    .line 232
    return-void
.end method
