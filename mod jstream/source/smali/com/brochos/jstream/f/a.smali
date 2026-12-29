.class public Lcom/brochos/jstream/f/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Lcom/google/android/gms/analytics/s;


# direct methods
.method public static a(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 45
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    .line 48
    :goto_0
    return-void

    .line 47
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/analytics/j;->a(Landroid/content/Context;)Lcom/google/android/gms/analytics/j;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/analytics/j;->a(Landroid/app/Activity;)V

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 38
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    .line 42
    :goto_0
    return-void

    .line 41
    :cond_0
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->b(Landroid/content/Context;)Lcom/google/android/gms/analytics/s;

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 89
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 90
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    .line 75
    :goto_0
    return-void

    .line 69
    :cond_0
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->b(Landroid/content/Context;)Lcom/google/android/gms/analytics/s;

    move-result-object v0

    .line 70
    new-instance v1, Lcom/google/android/gms/analytics/n;

    invoke-direct {v1}, Lcom/google/android/gms/analytics/n;-><init>()V

    invoke-virtual {v1, p1}, Lcom/google/android/gms/analytics/n;->a(Ljava/lang/String;)Lcom/google/android/gms/analytics/n;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/google/android/gms/analytics/n;->b(Ljava/lang/String;)Lcom/google/android/gms/analytics/n;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/google/android/gms/analytics/n;->c(Ljava/lang/String;)Lcom/google/android/gms/analytics/n;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/n;->a()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/analytics/s;->a(Ljava/util/Map;)V

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 2

    .prologue
    .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    .line 86
    :goto_0
    return-void

    .line 80
    :cond_0
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->b(Landroid/content/Context;)Lcom/google/android/gms/analytics/s;

    move-result-object v0

    .line 81
    new-instance v1, Lcom/google/android/gms/analytics/o;

    invoke-direct {v1}, Lcom/google/android/gms/analytics/o;-><init>()V

    invoke-virtual {v1, p1}, Lcom/google/android/gms/analytics/o;->a(Ljava/lang/String;)Lcom/google/android/gms/analytics/o;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/google/android/gms/analytics/o;->a(Z)Lcom/google/android/gms/analytics/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/o;->a()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/analytics/s;->a(Ljava/util/Map;)V

    goto :goto_0
.end method

.method private static b(Landroid/content/Context;)Lcom/google/android/gms/analytics/s;
    .locals 2

    .prologue
    .line 24
    sget-object v0, Lcom/brochos/jstream/f/a;->a:Lcom/google/android/gms/analytics/s;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/brochos/jstream/f/a;->a:Lcom/google/android/gms/analytics/s;

    .line 34
    :goto_0
    return-object v0

    .line 26
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 27
    invoke-static {v0}, Lcom/google/android/gms/analytics/j;->a(Landroid/content/Context;)Lcom/google/android/gms/analytics/j;

    move-result-object v0

    .line 32
    const v1, 0x7f050004

    invoke-virtual {v0, v1}, Lcom/google/android/gms/analytics/j;->a(I)Lcom/google/android/gms/analytics/s;

    move-result-object v0

    .line 33
    sput-object v0, Lcom/brochos/jstream/f/a;->a:Lcom/google/android/gms/analytics/s;

    goto :goto_0
.end method

.method public static b(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 51
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    .line 54
    :goto_0
    return-void

    .line 53
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/analytics/j;->a(Landroid/content/Context;)Lcom/google/android/gms/analytics/j;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/analytics/j;->c(Landroid/app/Activity;)V

    goto :goto_0
.end method
