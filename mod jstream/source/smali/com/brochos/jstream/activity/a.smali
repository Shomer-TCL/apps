.class public Lcom/brochos/jstream/activity/a;
.super Landroid/support/v7/a/v;
.source "SourceFile"


# instance fields
.field private shomerTheme:I
.field private shomerSavedFocus:I
.field protected i:Landroid/content/SharedPreferences;

.field private j:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Landroid/support/v7/a/v;-><init>()V

    return-void
.end method

.method private b(I)V
    .locals 1

    .prologue
    .line 52
    iget v0, p0, Lcom/brochos/jstream/activity/a;->j:I

    if-ne v0, p1, :cond_0

    .line 65
    :goto_0
    return-void

    .line 53
    :cond_0
    iput p1, p0, Lcom/brochos/jstream/activity/a;->j:I

    .line 54
    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 56
    :pswitch_1
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/a;->setRequestedOrientation(I)V

    goto :goto_0

    .line 59
    :pswitch_2
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/a;->setRequestedOrientation(I)V

    goto :goto_0

    .line 62
    :pswitch_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/a;->setRequestedOrientation(I)V

    goto :goto_0

    .line 54
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 23
    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->apply(Landroid/app/Activity;)I
    move-result v0
    iput v0, p0, Lcom/brochos/jstream/activity/a;->shomerTheme:I

    invoke-super {p0, p1}, Landroid/support/v7/a/v;->onCreate(Landroid/os/Bundle;)V
    if-eqz p1, :shomer_no_focus
    const-string v0, "shomerSavedFocus"
    const/4 v1, -0x1
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/brochos/jstream/activity/a;->shomerSavedFocus:I
    :shomer_no_focus


    .line 25
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;)V

    .line 27
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/a;->i:Landroid/content/SharedPreferences;

    .line 29
    iget-object v0, p0, Lcom/brochos/jstream/activity/a;->i:Landroid/content/SharedPreferences;

    const-string v1, "orientLock"

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/activity/a;->b(I)V

    .line 30
    return-void
.end method

.method protected onResume()V
    .locals 3

    .prologue
    .line 46
    invoke-super {p0}, Landroid/support/v7/a/v;->onResume()V

    iget v0, p0, Lcom/brochos/jstream/activity/a;->shomerTheme:I
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/ShomerTheme;->refresh(Landroid/app/Activity;I)V


    .line 48
    iget-object v0, p0, Lcom/brochos/jstream/activity/a;->i:Landroid/content/SharedPreferences;

    const-string v1, "orientLock"

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/activity/a;->b(I)V

    .line 49
    return-void
.end method

.method protected onStart()V
    .locals 0

    .prologue
    .line 34
    invoke-super {p0}, Landroid/support/v7/a/v;->onStart()V

    .line 35
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->a(Landroid/app/Activity;)V

    .line 36
    return-void
.end method

.method protected onStop()V
    .locals 0

    .prologue
    .line 40
    invoke-super {p0}, Landroid/support/v7/a/v;->onStop()V

    .line 41
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->b(Landroid/app/Activity;)V

    .line 42
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3
    invoke-super {p0, p1}, Landroid/support/v7/a/v;->onSaveInstanceState(Landroid/os/Bundle;)V
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->getId()I
    move-result v1
    if-lez v1, :done
    const-string v2, "shomerSavedFocus"
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :done
    return-void
.end method

.method protected onPostResume()V
    .locals 0
    invoke-super {p0}, Landroid/support/v7/a/v;->onPostResume()V
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/a;->restoreShomerFocus()V
    return-void
.end method

.method protected restoreShomerFocus()V
    .locals 2
    iget v0, p0, Lcom/brochos/jstream/activity/a;->shomerSavedFocus:I
    if-lez v0, :done
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z
    move-result v1
    if-eqz v1, :done
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z
    move-result v1
    if-eqz v1, :done
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    move-result v1
    if-eqz v1, :done
    const/4 v1, -0x1
    iput v1, p0, Lcom/brochos/jstream/activity/a;->shomerSavedFocus:I
    :done
    return-void
.end method
