.class public final Lcom/cq/duel/core/DuelEngine$Decision;
.super Ljava/lang/Object;
.source "DuelEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/duel/core/DuelEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Decision"
.end annotation


# instance fields
.field public final action:Lcom/cq/duel/core/DuelEngine$Action;

.field public final status:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cq/duel/core/DuelEngine$Action;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/duel/core/DuelEngine$Decision;->action:Lcom/cq/duel/core/DuelEngine$Action;

    iput-object p2, p0, Lcom/cq/duel/core/DuelEngine$Decision;->status:Ljava/lang/String;

    return-void
.end method
