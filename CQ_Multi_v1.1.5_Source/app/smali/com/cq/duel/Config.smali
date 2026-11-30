.class public final Lcom/cq/duel/Config;
.super Ljava/lang/Object;
.source "Config.java"


# instance fields
.field public ax:I

.field public ay:I

.field public bx:I

.field public by:I

.field public gameLabel:Ljava/lang/String;

.field public gamePackage:Ljava/lang/String;

.field public intervalMs:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/cq/duel/Config;->gamePackage:Ljava/lang/String;

    const-string v0, "\uac8c\uc784\uc744 \uc120\ud0dd\ud574\uc8fc\uc138\uc694"

    iput-object v0, p0, Lcom/cq/duel/Config;->gameLabel:Ljava/lang/String;

    .line 6
    const/16 v0, 0x78a

    iput v0, p0, Lcom/cq/duel/Config;->ax:I

    const/16 v0, 0x357

    iput v0, p0, Lcom/cq/duel/Config;->ay:I

    const/16 v0, 0x77b

    iput v0, p0, Lcom/cq/duel/Config;->bx:I

    const/16 v0, 0x3fc

    iput v0, p0, Lcom/cq/duel/Config;->by:I

    const/16 v0, 0x78

    iput v0, p0, Lcom/cq/duel/Config;->intervalMs:I

    return-void
.end method

.method public static load(Landroid/content/Context;)Lcom/cq/duel/Config;
    .locals 3

    .line 8
    const-string v0, "duel"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Lcom/cq/duel/Config;

    invoke-direct {v0}, Lcom/cq/duel/Config;-><init>()V

    .line 9
    const-string v1, "package"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/cq/duel/Config;->gamePackage:Ljava/lang/String;

    const-string v1, "label"

    iget-object v2, v0, Lcom/cq/duel/Config;->gameLabel:Ljava/lang/String;

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/cq/duel/Config;->gameLabel:Ljava/lang/String;

    .line 10
    const-string v1, "ax"

    const/16 v2, 0x78a

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/cq/duel/Config;->ax:I

    const-string v1, "ay"

    const/16 v2, 0x357

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/cq/duel/Config;->ay:I

    const-string v1, "bx"

    const/16 v2, 0x77b

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/cq/duel/Config;->bx:I

    const-string v1, "by"

    const/16 v2, 0x3fc

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/cq/duel/Config;->by:I

    const-string v1, "interval"

    const/16 v2, 0x78

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/cq/duel/Config;->intervalMs:I

    return-object v0
.end method


# virtual methods
.method public save(Landroid/content/Context;)V
    .locals 2

    .line 12
    const-string v0, "duel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "package"

    iget-object v1, p0, Lcom/cq/duel/Config;->gamePackage:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "label"

    iget-object v1, p0, Lcom/cq/duel/Config;->gameLabel:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ax"

    iget v1, p0, Lcom/cq/duel/Config;->ax:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ay"

    iget v1, p0, Lcom/cq/duel/Config;->ay:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "bx"

    iget v1, p0, Lcom/cq/duel/Config;->bx:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "by"

    iget v1, p0, Lcom/cq/duel/Config;->by:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "interval"

    iget v1, p0, Lcom/cq/duel/Config;->intervalMs:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public valid()Z
    .locals 3

    .line 13
    iget-object v0, p0, Lcom/cq/duel/Config;->gamePackage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->ax:I

    const/16 v1, 0xd2

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->ax:I

    const/16 v2, 0x852

    if-ge v0, v2, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->bx:I

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->bx:I

    if-ge v0, v2, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->ay:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->ay:I

    const/16 v1, 0x438

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->by:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->by:I

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->intervalMs:I

    const/16 v1, 0x50

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/cq/duel/Config;->intervalMs:I

    const/16 v1, 0x7d0

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
