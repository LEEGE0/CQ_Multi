.class public final Lcom/cq/popo/DuelSnapshot;
.super Ljava/lang/Object;
.source "DuelSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/DuelSnapshot$FrameSignature;
    }
.end annotation


# static fields
.field private static final OWNERS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lcom/cq/popo/PopoService;",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/cq/popo/PopoDuelBridge;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public final capturedAt:J

.field private final capturedOverlay:Landroid/graphics/Rect;

.field public final height:I

.field public final observation:Lcom/cq/duel/core/Vision$Result;

.field public final session:I

.field public final signature:Lcom/cq/popo/DuelSnapshot$FrameSignature;

.field public final width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/cq/popo/DuelSnapshot;->OWNERS:Ljava/util/WeakHashMap;

    return-void
.end method

.method constructor <init>(IIIJLcom/cq/duel/core/Vision$Result;)V
    .locals 8

    .line 18
    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, p4

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/cq/popo/DuelSnapshot;-><init>(IIIJLcom/cq/duel/core/Vision$Result;[I)V

    .line 19
    return-void
.end method

.method constructor <init>(IIIJLcom/cq/duel/core/Vision$Result;[I)V
    .locals 9

    .line 21
    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, p4

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/cq/popo/DuelSnapshot;-><init>(IIIJLcom/cq/duel/core/Vision$Result;[ILandroid/graphics/Rect;)V

    .line 22
    return-void
.end method

.method constructor <init>(IIIJLcom/cq/duel/core/Vision$Result;[ILandroid/graphics/Rect;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/cq/popo/DuelSnapshot;->session:I

    iput p2, p0, Lcom/cq/popo/DuelSnapshot;->width:I

    iput p3, p0, Lcom/cq/popo/DuelSnapshot;->height:I

    iput-wide p4, p0, Lcom/cq/popo/DuelSnapshot;->capturedAt:J

    iput-object p6, p0, Lcom/cq/popo/DuelSnapshot;->observation:Lcom/cq/duel/core/Vision$Result;

    .line 25
    if-nez p7, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/cq/popo/DuelSnapshot$FrameSignature;

    invoke-direct {p1, p7}, Lcom/cq/popo/DuelSnapshot$FrameSignature;-><init>([I)V

    :goto_0
    iput-object p1, p0, Lcom/cq/popo/DuelSnapshot;->signature:Lcom/cq/popo/DuelSnapshot$FrameSignature;

    .line 26
    new-instance p1, Landroid/graphics/Rect;

    if-nez p8, :cond_1

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    goto :goto_1

    :cond_1
    invoke-direct {p1, p8}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    :goto_1
    iput-object p1, p0, Lcom/cq/popo/DuelSnapshot;->capturedOverlay:Landroid/graphics/Rect;

    .line 27
    return-void
.end method

.method public static capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;IJ)Lcom/cq/popo/DuelSnapshot;
    .locals 6

    .line 76
    move-object v0, p0

    move-object v1, p1

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/cq/popo/DuelSnapshot;->capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJ)Lcom/cq/popo/DuelSnapshot;

    move-result-object p0

    return-object p0
.end method

.method public static capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJ)Lcom/cq/popo/DuelSnapshot;
    .locals 7

    .line 80
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v6}, Lcom/cq/popo/DuelSnapshot;->capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;)Lcom/cq/popo/DuelSnapshot;

    move-result-object p0

    return-object p0
.end method

.method public static capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;)Lcom/cq/popo/DuelSnapshot;
    .locals 8

    .line 83
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    move-object v6, p6

    invoke-static/range {v0 .. v7}, Lcom/cq/popo/DuelSnapshot;->capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;Z)Lcom/cq/popo/DuelSnapshot;

    move-result-object p0

    return-object p0
.end method

.method public static capture(Lcom/cq/popo/PopoService;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;Z)Lcom/cq/popo/DuelSnapshot;
    .locals 11

    .line 88
    const-class v1, Lcom/cq/popo/DuelSnapshot;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/cq/popo/DuelSnapshot;->OWNERS:Ljava/util/WeakHashMap;

    move-object v2, p0

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cq/popo/PopoDuelBridge;

    move-object v3, v0

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide v7, p4

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v3 .. v10}, Lcom/cq/popo/PopoDuelBridge;->capture(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IJLandroid/graphics/Rect;Z)Lcom/cq/popo/DuelSnapshot;

    move-result-object v2

    :goto_1
    return-object v2

    .line 88
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static declared-synchronized register(Lcom/cq/popo/PopoService;Lcom/cq/popo/PopoDuelBridge;)V
    .locals 3

    const-class v0, Lcom/cq/popo/DuelSnapshot;

    monitor-enter v0

    .line 72
    :try_start_0
    sget-object v1, Lcom/cq/popo/DuelSnapshot;->OWNERS:Ljava/util/WeakHashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 72
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized unregister(Lcom/cq/popo/PopoService;)V
    .locals 2

    const-class v0, Lcom/cq/popo/DuelSnapshot;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lcom/cq/popo/DuelSnapshot;->OWNERS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 73
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public overlayBounds()Landroid/graphics/Rect;
    .locals 2

    .line 29
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/cq/popo/DuelSnapshot;->capturedOverlay:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method
