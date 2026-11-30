.class public final Lcom/cq/popo/ShopViewportAdapter$Result;
.super Ljava/lang/Object;
.source "ShopViewportAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/ShopViewportAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final observation:Lcom/cq/popo/core/Observation;

.field public final offsetX:F


# direct methods
.method private constructor <init>(Lcom/cq/popo/core/Observation;F)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/ShopViewportAdapter$Result;->observation:Lcom/cq/popo/core/Observation;

    iput p2, p0, Lcom/cq/popo/ShopViewportAdapter$Result;->offsetX:F

    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/popo/core/Observation;FLcom/cq/popo/ShopViewportAdapter$1;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/ShopViewportAdapter$Result;-><init>(Lcom/cq/popo/core/Observation;F)V

    return-void
.end method
