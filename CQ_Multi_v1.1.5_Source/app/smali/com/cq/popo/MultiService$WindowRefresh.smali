.class final Lcom/cq/popo/MultiService$WindowRefresh;
.super Ljava/lang/Object;
.source "MultiService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WindowRefresh"
.end annotation


# instance fields
.field final candidate:Lcom/cq/popo/GameWindowPolicy$Candidate;

.field final deadline:J

.field final identity:Lcom/cq/popo/MultiService$WindowIdentity;

.field final key:Lcom/cq/popo/WindowIdentityCache$Key;


# direct methods
.method constructor <init>(Lcom/cq/popo/WindowIdentityCache$Key;Lcom/cq/popo/MultiService$WindowIdentity;Lcom/cq/popo/GameWindowPolicy$Candidate;J)V
    .locals 0

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/MultiService$WindowRefresh;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iput-object p2, p0, Lcom/cq/popo/MultiService$WindowRefresh;->identity:Lcom/cq/popo/MultiService$WindowIdentity;

    iput-object p3, p0, Lcom/cq/popo/MultiService$WindowRefresh;->candidate:Lcom/cq/popo/GameWindowPolicy$Candidate;

    iput-wide p4, p0, Lcom/cq/popo/MultiService$WindowRefresh;->deadline:J

    return-void
.end method
