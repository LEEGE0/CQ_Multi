.class public final Lcom/cq/popo/QuizSnapshot;
.super Ljava/lang/Object;
.source "QuizSnapshot.java"

# interfaces
.implements Lexample/quiz/QuizIntegration$Coordinates;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/QuizSnapshot$Recognition;
    }
.end annotation


# instance fields
.field public final capturedAt:J

.field private final coordinates:Lexample/quiz/CenteredCropCoordinates;

.field public final observation:Lkr/cq/common/quiz/QuizVision$Observation;

.field private final owner:Lcom/cq/popo/QuizSnapshot$Recognition;

.field private final token:Lcom/cq/popo/QuizCaptureSession$Token;

.field public final viewport:Landroid/graphics/Rect;


# direct methods
.method private constructor <init>(Lcom/cq/popo/QuizSnapshot$Recognition;Lkr/cq/common/quiz/QuizVision$Observation;JLandroid/graphics/Rect;IILcom/cq/popo/QuizCaptureSession$Token;)V
    .locals 14

    .line 22
    move-object v0, p0

    move-object/from16 v1, p5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    move-object v2, p1

    iput-object v2, v0, Lcom/cq/popo/QuizSnapshot;->owner:Lcom/cq/popo/QuizSnapshot$Recognition;

    .line 24
    move-object/from16 v2, p8

    iput-object v2, v0, Lcom/cq/popo/QuizSnapshot;->token:Lcom/cq/popo/QuizCaptureSession$Token;

    .line 25
    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;

    .line 26
    move-wide/from16 v2, p3

    iput-wide v2, v0, Lcom/cq/popo/QuizSnapshot;->capturedAt:J

    .line 27
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v2, v0, Lcom/cq/popo/QuizSnapshot;->viewport:Landroid/graphics/Rect;

    .line 28
    new-instance v2, Lexample/quiz/CenteredCropCoordinates;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    int-to-double v6, v3

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-double v8, v3

    .line 29
    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-double v10, v3

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-double v12, v1

    move-object v3, v2

    move/from16 v4, p6

    move/from16 v5, p7

    invoke-direct/range {v3 .. v13}, Lexample/quiz/CenteredCropCoordinates;-><init>(IIDDDD)V

    iput-object v2, v0, Lcom/cq/popo/QuizSnapshot;->coordinates:Lexample/quiz/CenteredCropCoordinates;

    .line 30
    return-void
.end method

.method synthetic constructor <init>(Lcom/cq/popo/QuizSnapshot$Recognition;Lkr/cq/common/quiz/QuizVision$Observation;JLandroid/graphics/Rect;IILcom/cq/popo/QuizCaptureSession$Token;Lcom/cq/popo/QuizSnapshot$1;)V
    .locals 0

    .line 13
    invoke-direct/range {p0 .. p8}, Lcom/cq/popo/QuizSnapshot;-><init>(Lcom/cq/popo/QuizSnapshot$Recognition;Lkr/cq/common/quiz/QuizVision$Observation;JLandroid/graphics/Rect;IILcom/cq/popo/QuizCaptureSession$Token;)V

    return-void
.end method


# virtual methods
.method public current(I)Z
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/cq/popo/QuizSnapshot;->owner:Lcom/cq/popo/QuizSnapshot$Recognition;

    invoke-static {v0}, Lcom/cq/popo/QuizSnapshot$Recognition;->access$100(Lcom/cq/popo/QuizSnapshot$Recognition;)Lcom/cq/popo/QuizCaptureSession;

    move-result-object v0

    iget-object v1, p0, Lcom/cq/popo/QuizSnapshot;->token:Lcom/cq/popo/QuizCaptureSession$Token;

    invoke-virtual {v0, v1, p1}, Lcom/cq/popo/QuizCaptureSession;->current(Lcom/cq/popo/QuizCaptureSession$Token;I)Z

    move-result p1

    return p1
.end method

.method public screenX(I)F
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/cq/popo/QuizSnapshot;->coordinates:Lexample/quiz/CenteredCropCoordinates;

    invoke-virtual {v0, p1}, Lexample/quiz/CenteredCropCoordinates;->screenX(I)F

    move-result p1

    return p1
.end method

.method public screenY(I)F
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/cq/popo/QuizSnapshot;->coordinates:Lexample/quiz/CenteredCropCoordinates;

    invoke-virtual {v0, p1}, Lexample/quiz/CenteredCropCoordinates;->screenY(I)F

    move-result p1

    return p1
.end method
