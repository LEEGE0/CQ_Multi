.class final Lcom/cq/popo/VisibleApplicationPolicy;
.super Ljava/lang/Object;
.source "VisibleApplicationPolicy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static manualApplication(Ljava/lang/String;Landroid/content/pm/PackageManager;)Z
    .locals 2

    .line 8
    invoke-static {p0}, Lcom/cq/popo/GameWindowPolicy;->manualPackage(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 9
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 p0, p0, 0x81

    if-nez p0, :cond_1

    move v1, v0

    :cond_1
    return v1

    .line 10
    :catch_0
    move-exception p0

    .line 13
    return v0
.end method
