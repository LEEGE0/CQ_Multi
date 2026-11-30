.class public final Lcom/cq/popo/DuelSettings;
.super Ljava/lang/Object;
.source "DuelSettings.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "duel_during_timer"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 6

    .line 15
    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 16
    const-string v1, "\ud3ec\ud3ec \ud0c0\uc774\uba38 \ub300\uae30 \uc911 \uacb0\ud22c\uc7a5 \uc0ac\uc6a9"

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 17
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextColor(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setTextSize(F)V

    .line 18
    const/16 v2, 0xc

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-virtual {v0, v3, v4, v3, v2}, Landroid/widget/Switch;->setPadding(IIII)V

    invoke-static {p0}, Lcom/cq/popo/DuelSettings;->enabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 19
    new-instance v2, Lcom/cq/popo/DuelSettings$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/cq/popo/DuelSettings$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 20
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v2, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 21
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 22
    const-string p0, "ON: \ud3ec\ud3ec \ub300\uae30 \uc911 \ud2f0\ucf13\uc774 \ub0a8\uc544 \uc788\uc73c\uba74 \uacb0\ud22c\ub97c \uacc4\uc18d\ud558\uace0, \ud2f0\ucf13\uc774 0\uac1c\uc77c \ub54c\ub9cc \ub9c8\uc744\ub85c \ub3cc\uc544\uc640 \ud0c0\uc774\uba38\ub97c \ud655\uc778\ud569\ub2c8\ub2e4. OFF: \uae30\uc874 \ud3ec\ud3ec\uc791\uc73c\ub85c \uc9c4\ud589\ud569\ub2c8\ub2e4. \uc774\ubbf8 \uc785\uc7a5\ud55c \uacb0\ud22c\ub294 \ub9c8\uce5c \ub4a4 \ub3cc\uc544\uc635\ub2c8\ub2e4."

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 23
    const p0, -0x3a4735

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v3, v3, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 24
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 13
    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "duel_during_timer"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$attach$0(Landroid/content/Context;Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 19
    const-string p1, "state"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "duel_during_timer"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
