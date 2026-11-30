.class public final Lcom/cq/duel/core/Pixels;
.super Ljava/lang/Object;
.source "Pixels.java"


# instance fields
.field public final argb:[I

.field public final height:I

.field public final width:I


# direct methods
.method public constructor <init>(II[I)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cq/duel/core/Pixels;->width:I

    iput p2, p0, Lcom/cq/duel/core/Pixels;->height:I

    iput-object p3, p0, Lcom/cq/duel/core/Pixels;->argb:[I

    return-void
.end method
