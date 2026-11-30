.class public final Lcom/cq/popo/DisplayClientBounds$Bar;
.super Ljava/lang/Object;
.source "DisplayClientBounds.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/DisplayClientBounds;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Bar"
.end annotation


# instance fields
.field private final bounds:Landroid/graphics/Rect;

.field private final title:Ljava/lang/String;

.field private final type:I


# direct methods
.method public constructor <init>(ILjava/lang/CharSequence;Landroid/graphics/Rect;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/cq/popo/DisplayClientBounds$Bar;->type:I

    if-nez p2, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/cq/popo/DisplayClientBounds$Bar;->title:Ljava/lang/String;

    .line 16
    new-instance p1, Landroid/graphics/Rect;

    if-nez p3, :cond_1

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    goto :goto_1

    :cond_1
    invoke-direct {p1, p3}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    :goto_1
    iput-object p1, p0, Lcom/cq/popo/DisplayClientBounds$Bar;->bounds:Landroid/graphics/Rect;

    .line 17
    return-void
.end method

.method static synthetic access$000(Lcom/cq/popo/DisplayClientBounds$Bar;)I
    .locals 0

    .line 10
    iget p0, p0, Lcom/cq/popo/DisplayClientBounds$Bar;->type:I

    return p0
.end method

.method static synthetic access$100(Lcom/cq/popo/DisplayClientBounds$Bar;)Landroid/graphics/Rect;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/cq/popo/DisplayClientBounds$Bar;->bounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$200(Lcom/cq/popo/DisplayClientBounds$Bar;)Ljava/lang/String;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/cq/popo/DisplayClientBounds$Bar;->title:Ljava/lang/String;

    return-object p0
.end method
