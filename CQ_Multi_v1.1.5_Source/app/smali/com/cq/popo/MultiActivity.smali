.class public final Lcom/cq/popo/MultiActivity;
.super Landroid/app/Activity;
.source "MultiActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cq/popo/MultiActivity$DiagnosticState;,
        Lcom/cq/popo/MultiActivity$DiagnosticExport;
    }
.end annotation


# static fields
.field private static final SAVE_DIAGNOSTICS:I = 0x68

.field private static volatile exportingDiagnostics:Z


# instance fields
.field private diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

.field private diagnosticsStarted:Z

.field private openedGameDiagnostics:Lcom/cq/popo/MultiDiagnostics$Snapshot;

.field private pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

.field private preserveOpenedGame:Z

.field private retainingDiagnosticLease:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 1

    .line 75
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private chooseWindow(I)V
    .locals 8

    .line 160
    sget-object v0, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    .line 161
    const-string v1, "\ud655\uc778"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\uba3c\uc800 \uc811\uadfc\uc131\uc5d0\uc11c \ud06c\ud018 \uba40\ud2f0\ub97c \ucf1c\uc138\uc694."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 162
    :cond_0
    invoke-virtual {v0}, Lcom/cq/popo/MultiService;->bindingCandidates()Ljava/util/List;

    move-result-object v3

    .line 163
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\uac8c\uc784 \ub450 \uac1c\ub97c \ubd84\ud560 \ud654\uba74\uc73c\ub85c \uc5f0 \ub4a4 \uac8c\uc784 \uc704 \ud328\ub110\uc758 \u2018\ucc3d \uc5f0\uacb0\u2019\uc744 \uc0ac\uc6a9\ud558\uc138\uc694."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 164
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Ljava/lang/String;

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/GameWindowPolicy$Candidate;

    invoke-static {v7, v3}, Lcom/cq/popo/GameWindowPolicy;->position(Lcom/cq/popo/GameWindowPolicy$Candidate;Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 \ucc3d "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget v7, v7, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget-object v7, v7, Lcom/cq/popo/GameWindowPolicy$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 165
    :cond_2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\uc2ac\ub86f "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \uac8c\uc784 \ucc3d \ud655\uc778 \ud6c4 \uc120\ud0dd"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v5, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0, p1, v3}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda13;-><init>(Lcom/cq/popo/MultiService;ILjava/util/List;)V

    invoke-virtual {v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\ub2eb\uae30"

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 166
    return-void
.end method

.method static diagnosticHeader()Ljava/lang/String;
    .locals 2

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CQ Multi 1.2.1 diagnostic\nBuild: 20261201-R1\nRecorded: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nDevice: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " SDK "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nEach frame is the latest sampled recognition input for its slot; frame and event times are uptime milliseconds.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$chooseWindow$13(Lcom/cq/popo/MultiService;ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 165
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/cq/popo/GameWindowPolicy$Candidate;

    iget p2, p2, Lcom/cq/popo/GameWindowPolicy$Candidate;->id:I

    invoke-virtual {p0, p1, p2}, Lcom/cq/popo/MultiService;->bind(II)V

    return-void
.end method

.method static synthetic lambda$onActivityResult$10(Lcom/cq/popo/MultiDiagnostics$Frame;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lcom/cq/popo/MultiDiagnostics$Frame;->pixels()[I

    move-result-object v0

    iget v1, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->width:I

    iget p0, p0, Lcom/cq/popo/MultiDiagnostics$Frame;->height:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, p0, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 150
    :try_start_0
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 151
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 152
    return-void

    .line 150
    :cond_0
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "PNG encoding failed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 151
    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    throw p1
.end method

.method static synthetic lambda$render$2(Landroid/view/View;)V
    .locals 0

    .line 85
    sget-object p0, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->closePanel()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$render$4(Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 99
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "duel_during_timer"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object p0, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->refreshPanel()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$render$6(ILandroid/view/View;)V
    .locals 0

    .line 104
    sget-object p1, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p0

    invoke-virtual {p0}, Lcom/cq/popo/PopoService;->stopRun()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$render$8(Landroid/view/View;)V
    .locals 0

    .line 108
    sget-object p0, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/cq/popo/MultiService;->stopAll()V

    :cond_0
    return-void
.end method

.method private releaseDiagnosticLease()V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->close(J)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    :cond_0
    return-void
.end method

.method private render()V
    .locals 14

    .line 77
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const v1, -0xece8db

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 78
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 79
    const-string v3, "\ud06c\ud018 \uba40\ud2f0"

    const/16 v4, 0x1e

    invoke-direct {p0, v3, v4}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "1.2.1 \u00b7 20261201-R1 \u00b7 \ub450 \uac8c\uc784 \ucc3d\uc744 \ud568\uaed8 \uc9c4\ud589"

    const/16 v4, 0x10

    invoke-direct {p0, v3, v4}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    const-string v3, "1. \uc811\uadfc\uc131\uc5d0\uc11c \u2018\ud06c\ud018 \uba40\ud2f0\u2019\ub97c \ucf1c\uc138\uc694.\n2. \ud06c\ud018 \ub450 \uac1c\ub97c \ubd84\ud560 \ud654\uba74\uc73c\ub85c \uc5ec\uc138\uc694.\n3. \uc791\uc740 \ud328\ub110\uc758 \uff0b\ub97c \ub20c\ub7ec \uac01 \ucc3d\uc744 \uc5f0\uacb0\ud558\uace0 \uc2dc\uc791\ud558\uc138\uc694. \uc190\uc7a1\uc774\ub85c \ud328\ub110\uc744 \uc774\ub3d9\ud560 \uc218 \uc788\uc2b5\ub2c8\ub2e4.\n\u00d7\ub97c \ub204\ub974\uba74 \ub450 \uac8c\uc784\uc744 \uc815\uc9c0\ud558\uace0 \ud328\ub110\uc744 \ub2eb\uc2b5\ub2c8\ub2e4."

    const/16 v4, 0xf

    invoke-direct {p0, v3, v4}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    new-instance v3, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda3;-><init>(Lcom/cq/popo/MultiActivity;)V

    const-string v4, "\uc811\uadfc\uc131 \uc124\uc815 \uc5f4\uae30"

    invoke-direct {p0, v4, v3}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    sget-object v3, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    .line 83
    if-nez v3, :cond_0

    const-string v4, "\uc811\uadfc\uc131 \uc5f0\uacb0 \ub300\uae30"

    goto :goto_0

    :cond_0
    const-string v4, "\uc811\uadfc\uc131 \uc5f0\uacb0\ub428 \u00b7 \uac8c\uc784 \uc704 \ud328\ub110 \uc0ac\uc6a9 \uac00\ub2a5"

    :goto_0
    const/16 v5, 0xe

    invoke-direct {p0, v4, v5}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    new-instance v4, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda4;-><init>(Lcom/cq/popo/MultiActivity;)V

    const-string v6, "\uc870\uc791 \ud328\ub110 \uc5f4\uae30"

    invoke-direct {p0, v6, v4}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    new-instance v4, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda5;-><init>()V

    const-string v6, "\uc815\uc9c0\ud558\uace0 \uc870\uc791 \ud328\ub110 \ub2eb\uae30"

    invoke-direct {p0, v6, v4}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    new-instance v4, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda6;-><init>(Lcom/cq/popo/MultiActivity;)V

    const-string v6, "\uc9c4\ub2e8 \ud30c\uc77c \uc800\uc7a5"

    invoke-direct {p0, v6, v4}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    const-string v4, "\uac8c\uc784\uc5d0\uc11c \ubb38\uc81c\uac00 \uc0dd\uae34 \ub4a4 \uc5ec\uae30\uc11c \uc9c4\ub2e8 \ud30c\uc77c\uc744 \uc800\uc7a5\ud558\uc138\uc694. \ucd5c\uadfc \ucc3d \uc0c1\ud0dc\uc640 \uc2ac\ub86f\ubcc4 \ud310\ub3c5 \ud654\uba74\uc774 \ud3ec\ud568\ub429\ub2c8\ub2e4."

    invoke-direct {p0, v4, v5}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    move v4, v2

    :goto_1
    const/4 v6, 0x2

    if-gt v4, v6, :cond_6

    .line 89
    nop

    .line 90
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "state-slot"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {p0, v6, v7}, Lcom/cq/popo/MultiActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 91
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\uc2ac\ub86f "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x16

    invoke-direct {p0, v8, v10}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    const/4 v8, 0x6

    new-array v10, v8, [Ljava/lang/String;

    move v11, v7

    :goto_2
    if-ge v11, v8, :cond_1

    add-int/lit8 v12, v11, 0x1

    invoke-static {v12}, Lcom/cq/popo/ChallengeStages;->name(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v10, v11

    move v11, v12

    goto :goto_2

    .line 93
    :cond_1
    const-string v8, "\ud3ec\ud3ec\uc791 \uc2a4\ud14c\uc774\uc9c0"

    invoke-direct {p0, v8, v5}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v8, Landroid/widget/Spinner;

    invoke-direct {v8, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroid/widget/ArrayAdapter;

    const v12, 0x1090009

    invoke-direct {v11, p0, v12, v10}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v8, v11}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const-string v10, "target_stage"

    const/4 v11, 0x3

    invoke-interface {v6, v10, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    sub-int/2addr v10, v2

    const/4 v11, 0x5

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/Spinner;->setSelection(I)V

    .line 95
    new-instance v10, Lcom/cq/popo/MultiActivity$1;

    invoke-direct {v10, p0, v6, v4}, Lcom/cq/popo/MultiActivity$1;-><init>(Lcom/cq/popo/MultiActivity;Landroid/content/SharedPreferences;I)V

    invoke-virtual {v8, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 98
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance v8, Landroid/widget/Switch;

    invoke-direct {v8, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    const-string v10, "\ud3ec\ud3ec \ud0c0\uc774\uba38 \ub300\uae30 \uc911 \uacb0\ud22c"

    invoke-virtual {v8, v10}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, -0x1

    invoke-virtual {v8, v10}, Landroid/widget/Switch;->setTextColor(I)V

    const-string v10, "duel_during_timer"

    invoke-interface {v6, v10, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v10, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda7;

    invoke-direct {v10, v6}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda7;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v8, v10}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    if-nez v3, :cond_2

    const/4 v8, 0x0

    goto :goto_3

    :cond_2
    invoke-virtual {v3, v4}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object v8

    .line 101
    :goto_3
    if-nez v8, :cond_3

    const-string v10, "cycles"

    invoke-interface {v6, v10, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    goto :goto_4

    :cond_3
    invoke-virtual {v8}, Lcom/cq/popo/PopoService;->cycles()I

    move-result v10

    :goto_4
    if-nez v8, :cond_4

    const-string v11, "tickets"

    invoke-interface {v6, v11, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    goto :goto_5

    :cond_4
    invoke-virtual {v8}, Lcom/cq/popo/PopoService;->tickets()I

    move-result v11

    :goto_5
    if-nez v8, :cond_5

    const-string v8, "keys"

    invoke-interface {v6, v8, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    goto :goto_6

    :cond_5
    invoke-virtual {v8}, Lcom/cq/popo/PopoService;->keys()I

    move-result v7

    .line 102
    :goto_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\uc644\ub8cc "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "\ud68c \u00b7 \ud2f0\ucf13 "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " \u00b7 \uc5f4\uc1e0 "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v5}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    new-instance v7, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0, v4}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda8;-><init>(Lcom/cq/popo/MultiActivity;I)V

    const-string v8, "\uac8c\uc784 \ucc3d \uc120\ud0dd"

    invoke-direct {p0, v8, v7}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \uc815\uc9c0"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda9;

    invoke-direct {v8, v4}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda9;-><init>(I)V

    invoke-direct {p0, v7, v8}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    new-instance v7, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;

    invoke-direct {v7, p0, v4, v6}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda10;-><init>(Lcom/cq/popo/MultiActivity;ILandroid/content/SharedPreferences;)V

    const-string v6, "\uce74\uc6b4\ud130 \ucd08\uae30\ud654"

    invoke-direct {p0, v6, v7}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 107
    :cond_6
    const-string v2, "\uacb0\ud22c ON: \ud0c0\uc774\uba38 \ub300\uae30 \uc911 \ud2f0\ucf13\uc774 \ub0a8\uc544 \uc788\uc73c\uba74 \uacb0\ud22c\ub97c \uc774\uc5b4 \uac00\uba70, \ud2f0\ucf13\uc774 0\uac1c\uc77c \ub54c \ub9c8\uc744\ub85c \ub3cc\uc544\uc635\ub2c8\ub2e4. \uc774\ubbf8 \uc2dc\uc791\ud55c \uacb0\ud22c\ub294 \uacb0\uacfc\uae4c\uc9c0 \uc720\uc9c0\ud569\ub2c8\ub2e4. \uc120\ud0dd\ud55c \ud300\uacfc \uc5ec\uc2e0\uc744 \uc0ac\uc6a9\ud569\ub2c8\ub2e4.\n\n\ucc3d\uc774 \uc0ac\ub77c\uc9c0\uac70\ub098 \ub2e4\ub978 \uc571\uc774 \ub36e\uc73c\uba74 \ud574\ub2f9 \uc2ac\ub86f\ub9cc \uc785\ub825\uc744 \ubcf4\ub958\ud569\ub2c8\ub2e4. \ucc3d ID\uac00 \ubc14\ub00c\uba74 \u2018\uac8c\uc784 \ucc3d \uc120\ud0dd\u2019\uc5d0\uc11c \ub2e4\uc2dc \uc5f0\uacb0\ud558\uc138\uc694."

    invoke-direct {p0, v2, v5}, Lcom/cq/popo/MultiActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v2, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda11;-><init>()V

    const-string v3, "\uc804\uccb4 STOP"

    invoke-direct {p0, v3, v2}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    new-instance v2, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda12;-><init>(Lcom/cq/popo/MultiActivity;)V

    const-string v3, "\uac8c\uc784\uc73c\ub85c \ub3cc\uc544\uac00\uae30"

    invoke-direct {p0, v3, v2}, Lcom/cq/popo/MultiActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/cq/popo/MultiActivity;->setContentView(Landroid/view/View;)V

    .line 110
    return-void
.end method

.method private saveDiagnostics()V
    .locals 3

    .line 129
    sget-boolean v0, Lcom/cq/popo/MultiActivity;->exportingDiagnostics:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 131
    :cond_0
    new-instance v0, Lcom/cq/popo/MultiActivity$DiagnosticExport;

    sget-object v1, Lcom/cq/popo/MultiDiagnostics;->INSTANCE:Lcom/cq/popo/MultiDiagnostics;

    invoke-static {}, Lcom/cq/popo/MultiActivity;->diagnosticHeader()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cq/popo/MultiDiagnostics;->snapshot(Ljava/lang/String;)Lcom/cq/popo/MultiDiagnostics$Snapshot;

    move-result-object v1

    iget-object v2, p0, Lcom/cq/popo/MultiActivity;->openedGameDiagnostics:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    invoke-direct {v0, v1, v2}, Lcom/cq/popo/MultiActivity$DiagnosticExport;-><init>(Lcom/cq/popo/MultiDiagnostics$Snapshot;Lcom/cq/popo/MultiDiagnostics$Snapshot;)V

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    .line 132
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 133
    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "CQ_Multi_v1.2.1_Diagnostics.zip"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 134
    const/16 v1, 0x68

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/cq/popo/MultiActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    const-string v0, "\ud30c\uc77c \uc800\uc7a5 \ud654\uba74\uc744 \uc5f4 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 136
    :goto_0
    return-void

    .line 129
    :cond_1
    :goto_1
    const-string v0, "\uc9c4\ub2e8 \ud30c\uc77c \uc800\uc7a5\uc774 \uc9c4\ud589 \uc911\uc785\ub2c8\ub2e4"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private text(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    .line 74
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    const/16 p2, 0x8

    invoke-virtual {v0, p1, p2, p1, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$onActivityResult$11$com-cq-popo-MultiActivity(Z)V
    .locals 2

    .line 156
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string p1, "\uc9c4\ub2e8 \ud30c\uc77c\uc744 \uc800\uc7a5\ud588\uc2b5\ub2c8\ub2e4"

    goto :goto_0

    :cond_0
    const-string p1, "\uc9c4\ub2e8 \ud30c\uc77c \uc800\uc7a5\uc5d0 \uc2e4\ud328\ud588\uc2b5\ub2c8\ub2e4 \u00b7 \ub2e4\uc2dc \uc800\uc7a5\ud558\uc138\uc694"

    :goto_0
    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onActivityResult$12$com-cq-popo-MultiActivity(Landroid/net/Uri;Lcom/cq/popo/MultiActivity$DiagnosticExport;)V
    .locals 3

    .line 145
    nop

    .line 146
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "w"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 147
    if-eqz p1, :cond_1

    .line 148
    :try_start_1
    new-instance v1, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p2, p1, v1}, Lcom/cq/popo/MultiActivity$DiagnosticExport;->writeTo(Ljava/io/OutputStream;Lcom/cq/popo/MultiDiagnostics$FrameEncoder;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 152
    nop

    .line 153
    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 154
    :cond_0
    sput-boolean v0, Lcom/cq/popo/MultiActivity;->exportingDiagnostics:Z

    const/4 v0, 0x1

    goto :goto_2

    .line 146
    :catchall_0
    move-exception p2

    goto :goto_0

    .line 147
    :cond_1
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v1, "empty output"

    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 146
    :goto_0
    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 154
    :catchall_2
    move-exception p1

    goto :goto_3

    .line 153
    :catch_0
    move-exception p1

    :try_start_6
    const-string p2, "export"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/cq/popo/MultiService;->trace(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 154
    sput-boolean v0, Lcom/cq/popo/MultiActivity;->exportingDiagnostics:Z

    .line 155
    :goto_2
    nop

    .line 156
    new-instance p1, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, v0}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda1;-><init>(Lcom/cq/popo/MultiActivity;Z)V

    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 157
    return-void

    .line 154
    :goto_3
    sput-boolean v0, Lcom/cq/popo/MultiActivity;->exportingDiagnostics:Z

    throw p1
.end method

.method synthetic lambda$render$0$com-cq-popo-MultiActivity(Landroid/view/View;)V
    .locals 1

    .line 81
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$render$1$com-cq-popo-MultiActivity(Landroid/view/View;)V
    .locals 1

    .line 84
    sget-object p1, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cq/popo/MultiService;->openPanel()V

    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->finish()V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/cq/popo/MultiActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$render$3$com-cq-popo-MultiActivity(Landroid/view/View;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->saveDiagnostics()V

    return-void
.end method

.method synthetic lambda$render$5$com-cq-popo-MultiActivity(ILandroid/view/View;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/cq/popo/MultiActivity;->chooseWindow(I)V

    return-void
.end method

.method synthetic lambda$render$7$com-cq-popo-MultiActivity(ILandroid/content/SharedPreferences;Landroid/view/View;)V
    .locals 0

    .line 105
    sget-object p3, Lcom/cq/popo/MultiService;->instance:Lcom/cq/popo/MultiService;

    if-eqz p3, :cond_0

    invoke-virtual {p3, p1}, Lcom/cq/popo/MultiService;->pane(I)Lcom/cq/popo/PopoService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cq/popo/PopoService;->resetCounters()V

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "cycles"

    const/4 p3, 0x0

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "tickets"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "keys"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->render()V

    return-void
.end method

.method synthetic lambda$render$9$com-cq-popo-MultiActivity(Landroid/view/View;)V
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->finish()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 138
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x68

    if-eq p1, v0, :cond_0

    return-void

    .line 139
    :cond_0
    iget-object p1, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    .line 140
    iget-boolean v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticsStarted:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->releaseDiagnosticLease()V

    .line 141
    :cond_1
    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_0

    .line 142
    :cond_2
    const/4 p2, 0x1

    if-nez p1, :cond_3

    const-string p1, "\uc9c4\ub2e8 \uae30\ub85d\uc774 \uc5c6\uc5b4 \ub2e4\uc2dc \uc800\uc7a5\ud574\uc57c \ud569\ub2c8\ub2e4"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 143
    :cond_3
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    sput-boolean p2, Lcom/cq/popo/MultiActivity;->exportingDiagnostics:Z

    .line 144
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p3, p1}, Lcom/cq/popo/MultiActivity$$ExternalSyntheticLambda2;-><init>(Lcom/cq/popo/MultiActivity;Landroid/net/Uri;Lcom/cq/popo/MultiActivity$DiagnosticExport;)V

    const-string p1, "cq-diagnostic-export"

    invoke-direct {p2, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 158
    return-void

    .line 141
    :cond_4
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 40
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 41
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object p1

    .line 42
    instance-of v0, p1, Lcom/cq/popo/MultiActivity$DiagnosticState;

    if-eqz v0, :cond_0

    .line 43
    check-cast p1, Lcom/cq/popo/MultiActivity$DiagnosticState;

    .line 44
    iget-object v0, p1, Lcom/cq/popo/MultiActivity$DiagnosticState;->pending:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    iget-object v0, p1, Lcom/cq/popo/MultiActivity$DiagnosticState;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->openedGameDiagnostics:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iget-object p1, p1, Lcom/cq/popo/MultiActivity$DiagnosticState;->lease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    iput-object p1, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cq/popo/MultiActivity;->preserveOpenedGame:Z

    .line 46
    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->render()V

    .line 47
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 70
    :try_start_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cq/popo/MultiActivity;->retainingDiagnosticLease:Z

    if-nez v0, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->releaseDiagnosticLease()V

    .line 72
    :cond_1
    return-void

    .line 71
    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->isChangingConfigurations()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/cq/popo/MultiActivity;->retainingDiagnosticLease:Z

    if-nez v1, :cond_3

    :cond_2
    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->releaseDiagnosticLease()V

    :cond_3
    throw v0
.end method

.method protected onResume()V
    .locals 0

    .line 73
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->render()V

    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .locals 4

    .line 49
    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/cq/popo/MultiActivity;->retainingDiagnosticLease:Z

    .line 50
    new-instance v0, Lcom/cq/popo/MultiActivity$DiagnosticState;

    iget-object v1, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    iget-object v2, p0, Lcom/cq/popo/MultiActivity;->openedGameDiagnostics:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iget-boolean v3, p0, Lcom/cq/popo/MultiActivity;->retainingDiagnosticLease:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-direct {v0, v1, v2, v3}, Lcom/cq/popo/MultiActivity$DiagnosticState;-><init>(Lcom/cq/popo/MultiActivity$DiagnosticExport;Lcom/cq/popo/MultiDiagnostics$Snapshot;Lcom/cq/popo/GameDiagnosticsArchive$Lease;)V

    return-object v0
.end method

.method protected onStart()V
    .locals 1

    .line 53
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 54
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticsStarted:Z

    .line 55
    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    if-nez v0, :cond_0

    .line 56
    invoke-static {}, Lcom/cq/popo/MultiService;->openGameDiagnostics()Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    move-result-object v0

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    .line 57
    iget-boolean v0, p0, Lcom/cq/popo/MultiActivity;->preserveOpenedGame:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticLease:Lcom/cq/popo/GameDiagnosticsArchive$Lease;

    iget-object v0, v0, Lcom/cq/popo/GameDiagnosticsArchive$Lease;->game:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    iput-object v0, p0, Lcom/cq/popo/MultiActivity;->openedGameDiagnostics:Lcom/cq/popo/MultiDiagnostics$Snapshot;

    .line 59
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/MultiActivity;->preserveOpenedGame:Z

    .line 60
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cq/popo/MultiActivity;->diagnosticsStarted:Z

    .line 63
    invoke-virtual {p0}, Lcom/cq/popo/MultiActivity;->isChangingConfigurations()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Lcom/cq/popo/MultiActivity;->preserveOpenedGame:Z

    .line 65
    iget-object v0, p0, Lcom/cq/popo/MultiActivity;->pendingDiagnostics:Lcom/cq/popo/MultiActivity$DiagnosticExport;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/cq/popo/MultiActivity;->releaseDiagnosticLease()V

    .line 66
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 67
    return-void
.end method
