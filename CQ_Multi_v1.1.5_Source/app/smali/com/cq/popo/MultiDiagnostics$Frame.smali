.class public final Lcom/cq/popo/MultiDiagnostics$Frame;
.super Ljava/lang/Object;
.source "MultiDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field private final data:[I

.field public final description:Ljava/lang/String;

.field public final height:I

.field public final slot:I

.field public final width:I


# direct methods
.method private constructor <init>(III[ILjava/lang/String;)V
    .locals 0

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    iput p1, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->slot:I

    .line 158
    iput p2, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->width:I

    .line 159
    iput p3, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->height:I

    .line 160
    iput-object p5, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->description:Ljava/lang/String;

    .line 161
    array-length p1, p4

    invoke-static {p4, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->data:[I

    .line 162
    return-void
.end method

.method synthetic constructor <init>(III[ILjava/lang/String;Lcom/cq/popo/MultiDiagnostics$1;)V
    .locals 0

    .line 149
    invoke-direct/range {p0 .. p5}, Lcom/cq/popo/MultiDiagnostics$Frame;-><init>(III[ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public pixels()[I
    .locals 2

    .line 165
    iget-object v0, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->data:[I

    iget-object v1, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->data:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    return-object v0
.end method
