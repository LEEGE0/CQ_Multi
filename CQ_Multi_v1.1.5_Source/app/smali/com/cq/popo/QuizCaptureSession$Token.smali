.class public final Lcom/cq/popo/QuizCaptureSession$Token;
.super Ljava/lang/Object;
.source "QuizCaptureSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/QuizCaptureSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Token"
.end annotation


# instance fields
.field private final generation:J

.field private final owner:Lcom/cq/popo/QuizCaptureSession;

.field public final session:I

.field private final source:[I


# direct methods
.method private constructor <init>(Lcom/cq/popo/QuizCaptureSession;JI[I)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/cq/popo/QuizCaptureSession$Token;->owner:Lcom/cq/popo/QuizCaptureSession;

    iput-wide p2, p0, Lcom/cq/popo/QuizCaptureSession$Token;->generation:J

    iput p4, p0, Lcom/cq/popo/QuizCaptureSession$Token;->session:I

    invoke-virtual {p5}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/cq/popo/QuizCaptureSession$Token;->source:[I

    .line 17
    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/popo/QuizCaptureSession;JI[ILcom/cq/popo/QuizCaptureSession$1;)V
    .locals 0

    .line 10
    invoke-direct/range {p0 .. p5}, Lcom/cq/popo/QuizCaptureSession$Token;-><init>(Lcom/cq/popo/QuizCaptureSession;JI[I)V

    return-void
.end method

.method static synthetic access$100(Lcom/cq/popo/QuizCaptureSession$Token;)Lcom/cq/popo/QuizCaptureSession;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/cq/popo/QuizCaptureSession$Token;->owner:Lcom/cq/popo/QuizCaptureSession;

    return-object p0
.end method

.method static synthetic access$200(Lcom/cq/popo/QuizCaptureSession$Token;)J
    .locals 2

    .line 10
    iget-wide v0, p0, Lcom/cq/popo/QuizCaptureSession$Token;->generation:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/cq/popo/QuizCaptureSession$Token;)[I
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/cq/popo/QuizCaptureSession$Token;->source:[I

    return-object p0
.end method
