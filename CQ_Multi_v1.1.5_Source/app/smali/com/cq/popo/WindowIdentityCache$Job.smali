.class public final Lcom/cq/popo/WindowIdentityCache$Job;
.super Ljava/lang/Object;
.source "WindowIdentityCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/WindowIdentityCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Job"
.end annotation


# instance fields
.field private final epoch:J

.field public final key:Lcom/cq/popo/WindowIdentityCache$Key;

.field private final sequence:J


# direct methods
.method private constructor <init>(Lcom/cq/popo/WindowIdentityCache$Key;JJ)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cq/popo/WindowIdentityCache$Job;->key:Lcom/cq/popo/WindowIdentityCache$Key;

    iput-wide p2, p0, Lcom/cq/popo/WindowIdentityCache$Job;->epoch:J

    iput-wide p4, p0, Lcom/cq/popo/WindowIdentityCache$Job;->sequence:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/popo/WindowIdentityCache$Key;JJLcom/cq/popo/WindowIdentityCache$1;)V
    .locals 0

    .line 21
    invoke-direct/range {p0 .. p5}, Lcom/cq/popo/WindowIdentityCache$Job;-><init>(Lcom/cq/popo/WindowIdentityCache$Key;JJ)V

    return-void
.end method

.method static synthetic access$200(Lcom/cq/popo/WindowIdentityCache$Job;)J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/cq/popo/WindowIdentityCache$Job;->epoch:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/cq/popo/WindowIdentityCache$Job;)J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/cq/popo/WindowIdentityCache$Job;->sequence:J

    return-wide v0
.end method
