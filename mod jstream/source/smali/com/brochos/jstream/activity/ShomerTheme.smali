.class public final Lcom/brochos/jstream/activity/ShomerTheme;
.super Ljava/lang/Object;

.method public static resolve(Landroid/app/Activity;)I
    .locals 4
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "shomerTheme"
    const-string v2, "system"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "dark"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :dark
    const-string v1, "light"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :light
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 0x30
    const/16 v1, 0x20
    if-eq v0, v1, :dark
    :light
    const v0, 0x7f0a0134
    return v0
    :dark
    const v0, 0x7f0a0135
    return v0
.end method

.method public static apply(Landroid/app/Activity;)I
    .locals 1
    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->resolve(Landroid/app/Activity;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V
    return v0
.end method

.method public static refresh(Landroid/app/Activity;I)V
    .locals 1
    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->resolve(Landroid/app/Activity;)I
    move-result v0
    if-eq v0, p1, :done
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    :done
    return-void
.end method
