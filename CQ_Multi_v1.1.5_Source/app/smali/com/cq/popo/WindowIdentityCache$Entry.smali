.class final Lcom/cq/popo/WindowIdentityCache$Entry;
.super Ljava/lang/Object;
.source "WindowIdentityCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/WindowIdentityCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final key:Lcom/cq/popo/WindowIdentityCache$Key;

.field pending:J

.field refreshUntil:J

.field retryAt:J

.field value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/cq/popo/WindowIdentityCache$Key;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/WindowIdentityCache$Entry;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    return-void
.end method
