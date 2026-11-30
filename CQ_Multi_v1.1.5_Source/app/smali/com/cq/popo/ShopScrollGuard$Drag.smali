.class final Lcom/cq/popo/ShopScrollGuard$Drag;
.super Ljava/lang/Object;
.source "ShopScrollGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopScrollGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drag"
.end annotation


# instance fields
.field final duration:I

.field final kind:Lcom/cq/popo/ShopScrollGuard$Probe;

.field final recovery:Z

.field final settle:I

.field final x:F

.field final x2:F

.field final y:F

.field final y2:F


# direct methods
.method constructor <init>(FFFFIIZLcom/cq/popo/ShopScrollGuard$Probe;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->x:F

    iput p2, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->y:F

    iput p3, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->x2:F

    iput p4, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->y2:F

    iput p5, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->duration:I

    iput p6, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->settle:I

    iput-boolean p7, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->recovery:Z

    iput-object p8, p0, Lcom/cq/popo/ShopScrollGuard$Drag;->kind:Lcom/cq/popo/ShopScrollGuard$Probe;

    return-void
.end method
