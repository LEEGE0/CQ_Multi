.class Lcom/cq/popo/PopoQuizBridge$1;
.super Ljava/lang/Object;
.source "PopoQuizBridge.java"

# interfaces
.implements Lcom/cq/popo/PopoQuizBridge$Entropy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cq/popo/PopoQuizBridge;-><init>(Lcom/cq/popo/PopoService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final random:Ljava/util/Random;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoQuizBridge$1;->random:Ljava/util/Random;

    return-void
.end method


# virtual methods
.method public nextInt(I)I
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/cq/popo/PopoQuizBridge$1;->random:Ljava/util/Random;

    invoke-virtual {v0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1
.end method
