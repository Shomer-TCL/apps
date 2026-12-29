.class public Lcom/brochos/jstream/streamer/g;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Landroid/content/SharedPreferences;)I
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 31
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_2

    .line 32
    const-string v1, "useNative"

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 33
    if-eqz v1, :cond_1

    .line 44
    :cond_0
    :goto_0
    return v0

    .line 34
    :cond_1
    const/4 v0, 0x3

    goto :goto_0

    .line 36
    :cond_2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x8

    if-lt v2, v3, :cond_3

    .line 37
    const-string v2, "useOld"

    invoke-interface {p0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 38
    if-nez v2, :cond_0

    move v0, v1

    .line 39
    goto :goto_0

    .line 42
    :cond_3
    const-string v2, "useOld"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 43
    if-nez v2, :cond_0

    move v0, v1

    .line 44
    goto :goto_0
.end method

.method public static a(ILandroid/content/Context;Lcom/brochos/jstream/streamer/i;)Lcom/brochos/jstream/streamer/h;
    .locals 2

    .prologue
    .line 19
    packed-switch p0, :pswitch_data_0

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Asked for unknown cType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    .line 26
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 20
    :pswitch_0
    new-instance v0, Lcom/brochos/jstream/streamer/a;

    invoke-direct {v0, p1, p2}, Lcom/brochos/jstream/streamer/a;-><init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;)V

    goto :goto_0

    .line 21
    :pswitch_1
    new-instance v0, Lcom/brochos/jstream/streamer/j;

    invoke-direct {v0, p1, p2, p0}, Lcom/brochos/jstream/streamer/j;-><init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;I)V

    goto :goto_0

    .line 22
    :pswitch_2
    new-instance v0, Lcom/brochos/jstream/streamer/j;

    invoke-direct {v0, p1, p2, p0}, Lcom/brochos/jstream/streamer/j;-><init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;I)V

    goto :goto_0

    .line 19
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static a(Lcom/brochos/jstream/streamer/h;Landroid/content/Context;Lcom/brochos/jstream/streamer/i;Landroid/content/SharedPreferences;)Lcom/brochos/jstream/streamer/h;
    .locals 2

    .prologue
    .line 49
    if-nez p3, :cond_0

    .line 50
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    .line 53
    :cond_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/brochos/jstream/streamer/h;->g()I

    move-result v0

    .line 54
    :goto_0
    invoke-static {p3}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I

    move-result v1

    .line 55
    if-ne v0, v1, :cond_2

    .line 60
    :goto_1
    return-object p0

    .line 53
    :cond_1
    const/4 v0, -0x1

    goto :goto_0

    .line 59
    :cond_2
    if-eqz p0, :cond_3

    invoke-interface {p0}, Lcom/brochos/jstream/streamer/h;->d()V

    .line 60
    :cond_3
    invoke-static {v1, p1, p2}, Lcom/brochos/jstream/streamer/g;->a(ILandroid/content/Context;Lcom/brochos/jstream/streamer/i;)Lcom/brochos/jstream/streamer/h;

    move-result-object p0

    goto :goto_1
.end method
