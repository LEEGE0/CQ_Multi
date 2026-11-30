.class final Lcom/cq/popo/MultiService$WindowIdentity;
.super Ljava/lang/Object;
.source "MultiService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WindowIdentity"
.end annotation


# instance fields
.field final manual:Z

.field final pkg:Ljava/lang/String;

.field final rootBounds:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/Rect;Z)V
    .locals 0

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$WindowIdentity;->pkg:Ljava/lang/String;

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    :goto_0
    iput-object p1, p0, Lcom/cq/popo/MultiService$WindowIdentity;->rootBounds:Landroid/graphics/Rect;

    iput-boolean p3, p0, Lcom/cq/popo/MultiService$WindowIdentity;->manual:Z

    return-void
.end method
