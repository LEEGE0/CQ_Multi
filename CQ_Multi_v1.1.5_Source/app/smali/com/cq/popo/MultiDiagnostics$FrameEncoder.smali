.class public interface abstract Lcom/cq/popo/MultiDiagnostics$FrameEncoder;
.super Ljava/lang/Object;
.source "MultiDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cq/popo/MultiDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FrameEncoder"
.end annotation


# virtual methods
.method public abstract encode(Lcom/cq/popo/MultiDiagnostics$Frame;Ljava/io/OutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
