.class public final synthetic Lcom/cq/popo/core/Recognizer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/cq/popo/core/Observation$Product;

    check-cast p2, Lcom/cq/popo/core/Observation$Product;

    invoke-static {p1, p2}, Lcom/cq/popo/core/Recognizer;->lambda$0(Lcom/cq/popo/core/Observation$Product;Lcom/cq/popo/core/Observation$Product;)I

    move-result p1

    return p1
.end method
