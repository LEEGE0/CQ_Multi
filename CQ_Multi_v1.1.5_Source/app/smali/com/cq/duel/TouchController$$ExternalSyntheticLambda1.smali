.class public final synthetic Lcom/cq/duel/TouchController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cq/duel/TouchController$Entropy;


# instance fields
.field public final synthetic f$0:Ljava/util/Random;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Random;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda1;->f$0:Ljava/util/Random;

    return-void
.end method


# virtual methods
.method public final nextInt(I)I
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cq/duel/TouchController$$ExternalSyntheticLambda1;->f$0:Ljava/util/Random;

    invoke-virtual {v0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1
.end method
