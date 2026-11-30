.class public final Lcom/cq/popo/PopoService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "PopoService.java"


# static fields
.field public static instance:Lcom/cq/popo/PopoService;


# instance fields
.field private final quizBridge:Lcom/cq/popo/PopoQuizBridge;

.field private final duelBridge:Lcom/cq/popo/PopoDuelBridge;

.field private final controller:Lcom/cq/popo/core/Controller;

.field private counterLabel:Landroid/widget/TextView;

.field private foreground:Ljava/lang/String;

.field private final gate:Lcom/cq/popo/core/SessionGate;

.field private final handler:Landroid/os/Handler;

.field private label:Landroid/widget/TextView;

.field private lastMessage:Ljava/lang/String;

.field private panel:Landroid/widget/LinearLayout;

.field private panelParams:Landroid/view/WindowManager$LayoutParams;

.field private processing:Z

.field private recognizer:Lcom/cq/popo/core/Recognizer;

.field private runButton:Landroid/widget/Button;

.field private final tick:Ljava/lang/Runnable;

.field private wm:Landroid/view/WindowManager;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$yqWBiJc2LeRevLDfOQO-jhsM75A(Lcom/cq/popo/PopoService;)V
    .locals 0

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->capture()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    new-instance v0, Lcom/cq/popo/PopoQuizBridge;
    invoke-direct {v0, p0}, Lcom/cq/popo/PopoQuizBridge;-><init>(Lcom/cq/popo/PopoService;)V
    iput-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    .line 21
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/PopoService;->worker:Ljava/util/concurrent/ExecutorService;

    .line 22
    new-instance v0, Lcom/cq/popo/core/Controller;

    invoke-direct {v0}, Lcom/cq/popo/core/Controller;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    .line 23
    new-instance v0, Lcom/cq/popo/core/SessionGate;

    invoke-direct {v0}, Lcom/cq/popo/core/SessionGate;-><init>()V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/cq/popo/PopoService;->foreground:Ljava/lang/String;

    iput-object v0, p0, Lcom/cq/popo/PopoService;->lastMessage:Ljava/lang/String;

    .line 32
    new-instance v0, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda0;-><init>(Lcom/cq/popo/PopoService;)V

    iput-object v0, p0, Lcom/cq/popo/PopoService;->tick:Ljava/lang/Runnable;

    new-instance v0, Lcom/cq/popo/PopoDuelBridge;
    invoke-direct {v0, p0}, Lcom/cq/popo/PopoDuelBridge;-><init>(Lcom/cq/popo/PopoService;)V
    iput-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;

    .line 18
    return-void
.end method

.method static synthetic access$0(Lcom/cq/popo/PopoService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/cq/popo/PopoService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$1(Lcom/cq/popo/PopoService;)Landroid/view/WindowManager;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$10(Lcom/cq/popo/PopoService;Ljava/lang/String;)V
    .locals 0

    .line 168
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11(Lcom/cq/popo/PopoService;I)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void
.end method

.method static synthetic access$12(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)V
    .locals 0

    .line 151
    invoke-direct/range {p0 .. p5}, Lcom/cq/popo/PopoService;->gesture(ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)V

    return-void
.end method

.method static synthetic access$2(Lcom/cq/popo/PopoService;)Landroid/widget/LinearLayout;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$3(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Recognizer;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    return-object p0
.end method

.method static synthetic access$4(Lcom/cq/popo/PopoService;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$5(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/SessionGate;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    return-object p0
.end method

.method static synthetic access$6(Lcom/cq/popo/PopoService;Z)V
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/cq/popo/PopoService;->processing:Z

    return-void
.end method

.method static synthetic access$7(Lcom/cq/popo/PopoService;)Ljava/lang/String;
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/cq/popo/PopoService;->currentPackage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8(Lcom/cq/popo/PopoService;Ljava/lang/String;I)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$9(Lcom/cq/popo/PopoService;)Lcom/cq/popo/core/Controller;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    return-object p0
.end method

.method private capture()V
    .locals 11

    .line 110
    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/cq/popo/PopoService;->processing:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 111
    :cond_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const-string v1, "keyguard"

    invoke-virtual {p0, v1}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 112
    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    const/16 v2, 0x708

    if-eqz v0, :cond_5

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->token()I

    move-result v0

    .line 114
    iget-object v1, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->currentPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lcom/cq/popo/PopoService;->duelAccepts(ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v0, "\uc120\ud0dd\ud55c \uac8c\uc784\uc73c\ub85c \ub3cc\uc544\uc624\uba74 \uc790\ub3d9\uc73c\ub85c \uc774\uc5b4\uc9d1\ub2c8\ub2e4."

    const/16 v1, 0x578

    invoke-direct {p0, v0, v1}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void

    .line 115
    :cond_2
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v3, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 116
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-gt v3, v4, :cond_3

    const-string v0, "\uac8c\uc784\uc744 \uac00\ub85c \ud654\uba74\uc73c\ub85c \uc5f4\uc5b4 \uc8fc\uc138\uc694."

    invoke-direct {p0, v0, v2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void

    .line 117
    :cond_3
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {p0, v3, v1}, Lcom/cq/popo/PopoService;->gameBounds(II)Landroid/graphics/Rect;

    move-result-object v1

    .line 118
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 119
    iget-object v4, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_4

    const/4 v7, 0x2

    new-array v7, v7, [I

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    aget v4, v7, v5

    aget v8, v7, v6

    iget-object v9, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v9

    add-int/2addr v9, v4

    aget v7, v7, v6

    iget-object v10, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v10

    add-int/2addr v7, v10

    invoke-virtual {v3, v4, v8, v9, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 120
    :cond_4
    iput-boolean v6, p0, Lcom/cq/popo/PopoService;->processing:Z

    .line 122
    :try_start_0
    iget-object v4, p0, Lcom/cq/popo/PopoService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcom/cq/popo/PopoService$2;

    invoke-direct {v6, p0, v1, v3, v0}, Lcom/cq/popo/PopoService$2;-><init>(Lcom/cq/popo/PopoService;Landroid/graphics/Rect;Landroid/graphics/Rect;I)V

    invoke-virtual {p0, v5, v4, v6}, Lcom/cq/popo/PopoService;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    goto :goto_0

    :catch_0
    move-exception v0

    iput-boolean v5, p0, Lcom/cq/popo/PopoService;->processing:Z

    const-string v0, "\ud654\uba74 \ucea1\ucc98 \uc900\ube44 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    invoke-direct {p0, v0, v2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    .line 150
    :goto_0
    return-void

    .line 112
    :cond_5
    :goto_1
    const-string v0, "\uac8c\uc784 \ud654\uba74\uc774 \ucf1c\uc9c0\uae30\ub97c \uae30\ub2e4\ub9ac\ub294 \uc911"

    invoke-direct {p0, v0, v2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void

    .line 110
    :cond_6
    :goto_2
    return-void
.end method

.method private counterText()Ljava/lang/String;
    .locals 2

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\ubc18\ubcf5 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->cycles:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \ud2f0\ucf13 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->tickets:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \uc5f4\uc1e0 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->keys:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private currentPackage()Ljava/lang/String;
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 55
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->foreground:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object v1, p0, Lcom/cq/popo/PopoService;->foreground:Ljava/lang/String;

    :cond_1
    return-object v1

    .line 56
    :cond_2
    iget-object v0, p0, Lcom/cq/popo/PopoService;->foreground:Ljava/lang/String;

    return-object v0
.end method

.method private gameBounds(II)Landroid/graphics/Rect;
    .locals 7

    .line 100
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 101
    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->getWindows()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 106
    goto :goto_2

    .line 101
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 102
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->isActive()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 103
    :cond_2
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 104
    :cond_3
    iget-object v5, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v5}, Lcom/cq/popo/core/SessionGate;->target()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v6

    if-nez v6, :cond_4

    const-string v6, ""

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v6

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 105
    if-eqz v5, :cond_0

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v2}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v2, v1, v1, p1, p2}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_5

    move-object v0, v2

    goto :goto_2

    .line 106
    :catch_0
    move-exception p1

    .line 107
    :cond_5
    :goto_2
    return-object v0
.end method

.method private gesture(ILcom/cq/popo/core/Action;Landroid/graphics/Rect;FF)V
    .locals 9

    .line 152
    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->currentPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/cq/popo/core/SessionGate;->accepts(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "\uac8c\uc784 \ud654\uba74 \ub300\uae30"

    const/16 p2, 0x578

    invoke-direct {p0, p1, p2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    return-void

    .line 153
    :cond_0
    iget v0, p3, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p2, Lcom/cq/popo/core/Action;->x:F

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    div-float/2addr v1, p4

    add-float/2addr v0, v1

    iget v1, p3, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    iget v2, p2, Lcom/cq/popo/core/Action;->y:F

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    div-float/2addr v2, p5

    add-float/2addr v1, v2

    .line 154
    iget v2, p3, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, p2, Lcom/cq/popo/core/Action;->x2:F

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    div-float/2addr v3, p4

    add-float/2addr v2, v3

    iget p4, p3, Landroid/graphics/Rect;->top:I

    int-to-float p4, p4

    iget v3, p2, Lcom/cq/popo/core/Action;->y2:F

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    int-to-float p3, p3

    mul-float/2addr v3, p3

    div-float/2addr v3, p5

    add-float/2addr p4, v3

    .line 155
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p3, p2, Lcom/cq/popo/core/Action;->kind:Lcom/cq/popo/core/Action$Kind;

    sget-object p5, Lcom/cq/popo/core/Action$Kind;->SWIPE:Lcom/cq/popo/core/Action$Kind;

    if-ne p3, p5, :cond_1

    invoke-virtual {v4, v2, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 156
    :cond_1
    new-instance p3, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p3}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance p4, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v5, 0x0

    iget p5, p2, Lcom/cq/popo/core/Action;->duration:I

    int-to-long v7, p5

    move-object v3, p4

    invoke-direct/range {v3 .. v8}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p3, p4}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p3

    invoke-virtual {p3}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p3

    .line 157
    new-instance p4, Lcom/cq/popo/PopoService$3;

    invoke-direct {p4, p0, p1, p2}, Lcom/cq/popo/PopoService$3;-><init>(Lcom/cq/popo/PopoService;ILcom/cq/popo/core/Action;)V

    .line 160
    iget-object p1, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    .line 157
    invoke-virtual {p0, p3, p4, p1}, Lcom/cq/popo/PopoService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1

    .line 161
    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {p1, p2}, Lcom/cq/popo/core/Controller;->onActionCancelled(Lcom/cq/popo/core/Action;)V

    const-string p1, "\ud130\uce58 \uc900\ube44 \uc911 \u00b7 \uc790\ub3d9 \uc7ac\uc2dc\ub3c4"

    const/16 p2, 0x640

    invoke-direct {p0, p1, p2}, Lcom/cq/popo/PopoService;->unavailable(Ljava/lang/String;I)V

    .line 162
    :cond_2
    return-void
.end method

.method private overlayButton(Ljava/lang/String;IF)Landroid/widget/Button;
    .locals 2

    .line 82
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, p3

    invoke-virtual {v0, p1, v1}, Landroid/widget/Button;->setTextSize(IF)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumHeight(I)V

    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x40c00000    # 6.0f

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private saveCounters()V
    .locals 7

    .line 164
    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 165
    const-string v2, "cycles"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iget-object v4, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v4, v4, Lcom/cq/popo/core/Controller;->cycles:I

    const-string v5, "keys"

    const-string v6, "tickets"

    if-ne v3, v4, :cond_0

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iget-object v4, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v4, v4, Lcom/cq/popo/core/Controller;->tickets:I

    if-ne v3, v4, :cond_0

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget-object v3, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v3, v3, Lcom/cq/popo/core/Controller;->keys:I

    if-eq v1, v3, :cond_1

    .line 166
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->cycles:I

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->tickets:I

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    iget v1, v1, Lcom/cq/popo/core/Controller;->keys:I

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 167
    :cond_1
    return-void
.end method

.method private schedule(I)V
    .locals 4

    .line 97
    iget-object v0, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoService;->tick:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private startRun()V
    .locals 6

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    .line 85
    iget-object v0, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    if-nez v0, :cond_0

    const-string v0, "\uc778\uc2dd \uc790\ub8cc \uc900\ube44 \uc911"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void

    .line 86
    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/PopoService;->currentPackage()Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "com.android.systemui"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "com.android.settings"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "launcher"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 90
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v2, "state"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "target_stage"

    const/4 v5, 0x3

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/cq/popo/core/Controller;->setTargetStage(I)V

    .line 91
    iget-object v1, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    invoke-virtual {v1}, Lcom/cq/popo/core/Recognizer;->resetTracking()V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v1}, Lcom/cq/popo/core/Controller;->start()V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v1, v0}, Lcom/cq/popo/core/SessionGate;->start(Ljava/lang/String;)I

    iget-object v1, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;
    invoke-virtual {v1}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    iput-boolean v3, p0, Lcom/cq/popo/PopoService;->processing:Z

    iget-object v0, p0, Lcom/cq/popo/PopoService;->runButton:Landroid/widget/Button;

    if-eqz v0, :cond_2

    const-string v1, "\uc2e4\ud589 \uc911"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    const-string v0, "\uac8c\uc784 \ud654\uba74 \ud655\uc778 \uc911"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    const/16 v0, 0x1f4

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->schedule(I)V

    .line 92
    return-void

    .line 88
    :cond_3
    :goto_0
    const-string v0, "\ud06c\ud018 \uac8c\uc784 \ud654\uba74\uc744 \uc5f0 \ub4a4 \uc2dc\uc791\uc744 \ub204\ub974\uc138\uc694."

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method private status(Ljava/lang/String;)V
    .locals 8

    .line 169
    invoke-direct {p0}, Lcom/cq/popo/PopoService;->saveCounters()V

    .line 170
    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 171
    :goto_0
    iget-object v1, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    :cond_1
    iget-object v1, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->counterText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->counterText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 174
    iget-object v3, p0, Lcom/cq/popo/PopoService;->lastMessage:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    :cond_3
    iput-object v1, p0, Lcom/cq/popo/PopoService;->lastMessage:Ljava/lang/String;

    .line 175
    const-string v3, "state"

    invoke-virtual {p0, v3, v2}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, ""

    const-string v4, "log"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 176
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "HH:mm:ss"

    sget-object v7, Ljava/util/Locale;->KOREA:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v3, 0x20

    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 177
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x2ee0

    if-le v0, v3, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 178
    :cond_4
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "status"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 179
    return-void
.end method

.method private unavailable(Ljava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->onUnavailable()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->suspend()V

    .line 98
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->onUnavailable()V

    invoke-direct {p0, p1}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/cq/popo/PopoService;->schedule(I)V

    return-void
.end method


# virtual methods
.method public hidePanel()V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/cq/popo/PopoService;->runButton:Landroid/widget/Button;

    :cond_0
    return-void
.end method

.method synthetic lambda$1$com-cq-popo-PopoService(Landroid/view/View;)V
    .locals 0

    .line 72
    iget-object p1, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {p1}, Lcom/cq/popo/core/SessionGate;->running()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/PopoService;->startRun()V

    :goto_0
    return-void
.end method

.method synthetic lambda$2$com-cq-popo-PopoService(Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopAndHidePanel()V

    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0, p1}, Lcom/cq/popo/PopoDuelBridge;->onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 51
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/PopoService;->foreground:Ljava/lang/String;

    .line 52
    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->close()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    .line 182
    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->stop()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->stop()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->hidePanel()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    sput-object v1, Lcom/cq/popo/PopoService;->instance:Lcom/cq/popo/PopoService;

    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .line 181
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    return-void
.end method

.method protected onServiceConnected()V
    .locals 15

    .line 35
    sput-object p0, Lcom/cq/popo/PopoService;->instance:Lcom/cq/popo/PopoService;

    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/cq/popo/PopoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;

    .line 36
    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/PopoService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 37
    iget-object v2, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v3, "cycles"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v2, Lcom/cq/popo/core/Controller;->cycles:I

    iget-object v2, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v3, "tickets"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v2, Lcom/cq/popo/core/Controller;->tickets:I

    iget-object v2, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v3, "keys"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/cq/popo/core/Controller;->keys:I

    .line 38
    iget-object v1, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    const-string v2, "target_stage"

    const/4 v3, 0x3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/cq/popo/core/Controller;->setTargetStage(I)V

    .line 40
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 41
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "templates/catalog.txt"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 42
    nop

    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    .line 47
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    new-instance v1, Lcom/cq/popo/core/Recognizer;

    invoke-direct {v1, v0}, Lcom/cq/popo/core/Recognizer;-><init>(Ljava/util/Map;)V

    iput-object v1, p0, Lcom/cq/popo/PopoService;->recognizer:Lcom/cq/popo/core/Recognizer;

    const-string v0, "\uc811\uadfc\uc131 \uc900\ube44 \uc644\ub8cc \u00b7 \uac8c\uc784 \ud654\uba74\uc5d0\uc11c \uc2dc\uc791\ud558\uc138\uc694."

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    goto/16 :goto_1

    .line 43
    :cond_1
    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "templates/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 44
    :try_start_2
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    new-array v14, v5, [I

    const/4 v7, 0x0

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    move-object v5, v13

    move-object v6, v14

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 45
    new-instance v5, Lcom/cq/popo/core/RgbImage;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-direct {v5, v6, v7, v14}, Lcom/cq/popo/core/RgbImage;-><init>(II[I)V

    invoke-interface {v0, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 46
    if-eqz v4, :cond_0

    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_2
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v3, :cond_4

    if-eq v3, v0, :cond_3

    :try_start_4
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    move-object v0, v3

    :cond_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 48
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\ud654\uba74 \uc778\uc2dd \uc790\ub8cc\ub97c \uc5f4 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    .line 49
    :goto_1
    return-void
.end method

.method public resetCounters()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->resetCounters()V

    const-string v0, "\uc9d1\uacc4 \ucd08\uae30\ud654 \uc644\ub8cc"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method public setTargetStage(I)V
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0, p1}, Lcom/cq/popo/core/Controller;->setTargetStage(I)V

    return-void
.end method

.method public showPanel()V
    .locals 11

    .line 59
    iget-object v0, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 61
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x44314000    # 709.0f

    div-float/2addr v0, v1

    .line 62
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 63
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v0

    float-to-int v4, v4

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float/2addr v5, v0

    float-to-int v5, v5

    invoke-virtual {v2, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0x11e9ccdd

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v0

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    add-float v5, v0, v1

    float-to-int v5, v5

    const v6, -0x6937a6

    invoke-virtual {v2, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x43480000    # 200.0f

    mul-float/2addr v7, v0

    float-to-int v7, v7

    const/high16 v8, 0x42140000    # 37.0f

    mul-float/2addr v8, v0

    float-to-int v8, v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    const v6, -0x1c0b34

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    const/high16 v7, 0x41500000    # 13.0f

    mul-float/2addr v7, v0

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    const-string v7, "CQ \ud3ec\ud3ec\uc791 \u00b7 \uc815\uc9c0"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v0

    invoke-virtual {v5, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/cq/popo/PopoService;->counterText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object v5, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v5, v7, v6, v3, v8}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    iget-object v3, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v8, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    const-string v2, "\uc2dc\uc791"

    const v3, -0x8e60ca

    invoke-direct {p0, v2, v3, v0}, Lcom/cq/popo/PopoService;->overlayButton(Ljava/lang/String;IF)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, p0, Lcom/cq/popo/PopoService;->runButton:Landroid/widget/Button;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42c40000    # 98.0f

    mul-float/2addr v5, v0

    float-to-int v5, v5

    const/high16 v6, 0x42100000    # 36.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    const-string v2, "\uc815\uc9c0"

    const v3, -0x74b0c3

    invoke-direct {p0, v2, v3, v0}, Lcom/cq/popo/PopoService;->overlayButton(Ljava/lang/String;IF)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, v0

    float-to-int v5, v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    iget-object v1, p0, Lcom/cq/popo/PopoService;->runButton:Landroid/widget/Button;

    new-instance v3, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/PopoService;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/cq/popo/PopoService$$ExternalSyntheticLambda2;-><init>(Lcom/cq/popo/PopoService;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->runButton:Landroid/widget/Button;
    const/4 v3, 0x0
    invoke-static {v1, p0, v3}, Lcom/cq/popo/DuelControlBindings;->bind(Landroid/widget/Button;Lcom/cq/popo/PopoService;Z)V
    const/4 v3, 0x1
    invoke-static {v2, p0, v3}, Lcom/cq/popo/DuelControlBindings;->bind(Landroid/widget/Button;Lcom/cq/popo/PopoService;Z)V

    .line 73
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/high16 v2, 0x43580000    # 216.0f

    mul-float/2addr v2, v0

    float-to-int v6, v2

    const/4 v7, -0x2

    const/16 v8, 0x7f0

    .line 74
    const/16 v9, 0xa8

    const/4 v10, -0x3

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 73
    iput-object v1, p0, Lcom/cq/popo/PopoService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    .line 75
    const/16 v2, 0x33

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v1, p0, Lcom/cq/popo/PopoService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    float-to-int v2, v4

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/cq/popo/PopoService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 76
    new-instance v0, Lcom/cq/popo/PopoService$1;

    invoke-direct {v0, p0}, Lcom/cq/popo/PopoService$1;-><init>(Lcom/cq/popo/PopoService;)V

    .line 79
    iget-object v1, p0, Lcom/cq/popo/PopoService;->label:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v1, p0, Lcom/cq/popo/PopoService;->counterLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 80
    iget-object v0, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/cq/popo/PopoService;->panel:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/cq/popo/PopoService;->panelParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    return-void
.end method

.method public stopAndHidePanel()V
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->hidePanel()V

    return-void
.end method

.method public stopRun()V
    .locals 2

    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->reset()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->reset()V

    .line 93
    iget-object v0, p0, Lcom/cq/popo/PopoService;->gate:Lcom/cq/popo/core/SessionGate;

    invoke-virtual {v0}, Lcom/cq/popo/core/SessionGate;->stop()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->controller:Lcom/cq/popo/core/Controller;

    invoke-virtual {v0}, Lcom/cq/popo/core/Controller;->stop()V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cq/popo/PopoService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/cq/popo/PopoService;->runButton:Landroid/widget/Button;

    if-eqz v0, :cond_0

    const-string v1, "\uc2dc\uc791"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const-string v0, "\uc815\uc9c0\ub428"

    invoke-direct {p0, v0}, Lcom/cq/popo/PopoService;->status(Ljava/lang/String;)V

    return-void
.end method

.method public quizHandle(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    .locals 1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;
    invoke-virtual {v0, p1, p2, p3}, Lcom/cq/popo/PopoQuizBridge;->onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    move-result v0
    return v0
.end method

.method public quizCurrentBounds()Landroid/graphics/Rect;
    .locals 3
    new-instance v0, Landroid/util/DisplayMetrics;
    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V
    iget-object v1, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-direct {p0, v1, v2}, Lcom/cq/popo/PopoService;->gameBounds(II)Landroid/graphics/Rect;
    move-result-object v0
    return-object v0
.end method

.method public duelHandle(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    .locals 1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0, p1, p2, p3}, Lcom/cq/popo/PopoDuelBridge;->onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    move-result v0
    return v0
.end method

.method public duelPauseForQuiz()V
    .locals 1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    if-eqz v0, :duel_pause_done
    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->pauseForQuiz()V
    :duel_pause_done
    return-void
.end method

.method public duelAccepts(ILjava/lang/String;)Z
    .locals 1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0, p1, p2}, Lcom/cq/popo/PopoDuelBridge;->acceptsHost(ILjava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public duelIsActive()Z
    .locals 1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->duelBridge:Lcom/cq/popo/PopoDuelBridge;
    invoke-virtual {v0}, Lcom/cq/popo/PopoDuelBridge;->active()Z
    move-result v0
    return v0
.end method
