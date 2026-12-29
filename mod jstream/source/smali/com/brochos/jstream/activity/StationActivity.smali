.class public Lcom/brochos/jstream/activity/StationActivity;
.super Lcom/brochos/jstream/activity/a;
.source "SourceFile"

# interfaces
.implements Landroid/support/v7/a/e;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/brochos/jstream/b/a;
.implements Lcom/brochos/jstream/c/d;
.implements Lcom/brochos/jstream/d/c;


# instance fields
.field private shomerMenuOpen:Z
.field private shomerMenuOrigin:Z
.field private shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
.field public j:Ljava/util/concurrent/ConcurrentHashMap;

.field public k:Ljava/lang/String;

.field public l:Lcom/brochos/jstream/d/b;

.field private m:Landroid/support/v4/view/ViewPager;

.field private n:Lcom/brochos/jstream/activity/m;

.field private o:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Lcom/brochos/jstream/activity/a;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->o:Ljava/util/List;

    .line 222
    return-void
.end method

.method private n()V
    .locals 2

    .prologue
    .line 130
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 131
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/c/a;

    .line 132
    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/brochos/jstream/c/a;->c_()V

    goto :goto_0

    .line 134
    :cond_1
    return-void
.end method


# virtual methods
.method public a(Landroid/support/v4/app/n;)V
    .locals 2

    .prologue
    .line 123
    instance-of v0, p1, Lcom/brochos/jstream/c/a;

    if-eqz v0, :cond_0

    .line 124
    check-cast p1, Lcom/brochos/jstream/c/a;

    .line 125
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->o:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    :cond_0
    return-void
.end method

.method public a(Landroid/support/v7/a/d;Landroid/support/v4/app/aj;)V
    .locals 2

    .prologue
    .line 168
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1}, Landroid/support/v7/a/d;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 169
    return-void
.end method

.method public a(Lcom/brochos/jstream/Station;)V
    .locals 2

    .prologue
    .line 183
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 184
    const-string v1, "station"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 185
    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/brochos/jstream/activity/StationActivity;->setResult(ILandroid/content/Intent;)V

    .line 186
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->finish()V

    .line 187
    return-void
.end method

.method public b(Landroid/support/v7/a/d;Landroid/support/v4/app/aj;)V
    .locals 0

    .prologue
    .line 174
    return-void
.end method

.method public c(Landroid/support/v7/a/d;Landroid/support/v4/app/aj;)V
    .locals 0

    .prologue
    .line 179
    return-void
.end method

.method public d(Z)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 111
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    .line 113
    if-eqz p1, :cond_0

    .line 115
    invoke-direct {p0}, Lcom/brochos/jstream/activity/StationActivity;->n()V

    .line 117
    :cond_0
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/StationActivity;->c(Z)V

    .line 118
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/StationActivity;->b(Z)V

    .line 119
    return-void
.end method

.method public l()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public m()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 99
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    if-nez v0, :cond_0

    .line 100
    new-instance v0, Lcom/brochos/jstream/d/b;

    iget-object v1, p0, Lcom/brochos/jstream/activity/StationActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, p0, v1}, Lcom/brochos/jstream/d/b;-><init>(Lcom/brochos/jstream/d/c;Ljava/util/concurrent/ConcurrentHashMap;)V

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    .line 101
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    invoke-static {v0}, Lcom/brochos/jstream/f/l;->a(Landroid/os/AsyncTask;)V

    .line 104
    :goto_0
    invoke-virtual {p0, v2}, Lcom/brochos/jstream/activity/StationActivity;->b(Z)V

    .line 105
    invoke-virtual {p0, v2}, Lcom/brochos/jstream/activity/StationActivity;->c(Z)V

    .line 107
    :cond_0
    return-void

    .line 102
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/d/b;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 47
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 49
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onCreate(Landroid/os/Bundle;)V

    .line 50
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->a(I)Z

    .line 51
    const v0, 0x7f030019

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->setContentView(I)V

    invoke-direct {p0}, Lcom/brochos/jstream/activity/StationActivity;->bindShomerMenu()V

    .line 53
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->setVolumeControlStream(I)V

    .line 55
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 56
    if-eqz v0, :cond_0

    .line 57
    const-string v2, "NowP"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->k:Ljava/lang/String;

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->k:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, ""

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->k:Ljava/lang/String;

    .line 61
    :cond_1
    const/4 v2, 0x0

    .line 65
    new-instance v0, Lcom/brochos/jstream/activity/m;

    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->g()Landroid/support/v4/app/x;

    move-result-object v3

    iget-object v4, p0, Lcom/brochos/jstream/activity/StationActivity;->k:Ljava/lang/String;

    invoke-direct {v0, v3, p0, v4}, Lcom/brochos/jstream/activity/m;-><init>(Landroid/support/v4/app/x;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->n:Lcom/brochos/jstream/activity/m;

    .line 67
    const v0, 0x7f0e0052

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;

    .line 68
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;

    iget-object v3, p0, Lcom/brochos/jstream/activity/StationActivity;->n:Lcom/brochos/jstream/activity/m;

    invoke-virtual {v0, v3}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/bn;)V

    .line 70
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;

    new-instance v3, Lcom/brochos/jstream/activity/l;

    invoke-direct {v3, p0, v2}, Lcom/brochos/jstream/activity/l;-><init>(Lcom/brochos/jstream/activity/StationActivity;Landroid/support/v7/a/a;)V

    invoke-virtual {v0, v3}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/dk;)V

    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;
    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I
    move-result v0
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V

    .line 85
    :cond_2

    .line 87
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/StationActivity;->setResult(I)V

    .line 89
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->m()V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "shomerOpenMenu"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOrigin:Z
    if-eqz p1, :initial_menu
    const-string v1, "shomerMenuOpen"
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :initial_menu
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    .line 90
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 147
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 148
    const v1, 0x7f0f0002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 149
    const/4 v0, 0x1

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 138
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onDestroy()V

    .line 140
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    iput-object v1, v0, Lcom/brochos/jstream/d/b;->a:Lcom/brochos/jstream/d/c;

    .line 142
    iput-object v1, p0, Lcom/brochos/jstream/activity/StationActivity;->l:Lcom/brochos/jstream/d/b;

    .line 144
    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    .line 153
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    .line 162
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_0
    return v0

    .line 155
    :sswitch_0
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->finish()V

    goto :goto_0

    .line 158
    :sswitch_1
    const-string v1, "UI Action"

    const-string v2, "Menu Press"

    const-string v3, "Refresh"

    invoke-static {p0, v1, v2, v3}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->m()V

    goto :goto_0

    .line 153
    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_0
        0x7f0e008e -> :sswitch_1
    .end sparse-switch
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-nez v0, :ready
    new-instance v0, Lcom/brochos/jstream/activity/ShomerSoftKeys;
    invoke-direct {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;-><init>()V
    iput-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    :ready
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, 0
    invoke-static {v1, v2}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->kind(IZ)I
    move-result v1
    invoke-virtual {v0, p1, v1}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->track(Landroid/view/KeyEvent;I)I
    move-result v1
    if-ltz v1, :pass
    if-eqz v1, :consume
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/StationActivity;->shomerSoftAction(I)V
    :consume
    const/4 v0, 0x1
    return v0
    :pass
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onWindowFocusChanged(Z)V
    if-nez p1, :done
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method

.method protected onPause()V
    .locals 1
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onPause()V
    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method

.method private bindShomerMenu()V
    .locals 4
    const/16 v0, 0x8
    new-array v0, v0, [I
    fill-array-data v0, :keys
    const/4 v1, 0x0
    :loop
    array-length v2, v0
    if-ge v1, v2, :done
    aget v2, v0, v1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :next
    invoke-virtual {v3, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :done
    return-void
    :keys
    .array-data 4
        0x7f0e0090
        0x7f0e0091
        0x7f0e008f
        0x7f0e008d
        0x7f0e0093
        0x7f0e0089
        0x7f0e008b
        0x7f0e008c
    .end array-data
.end method

.method public showShomerMenu(Z)V
    .locals 5
    iput-boolean p1, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    const v0, 0x7f0e0092
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const v1, 0x7f0e008f
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    const v2, 0x7f0e006e
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;
    const/4 v4, 0x0
    if-eqz p1, :list
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V
    const/16 v0, 0x8
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v1, p1}, Landroid/view/View;->setActivated(Z)V
    const-string v0, "Stations"
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v0, 0x7f0e0090
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0, v4}, Landroid/view/View;->setActivated(Z)V
    const v0, 0x7f0e0091
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0, v4}, Landroid/view/View;->setActivated(Z)V
    const v0, 0x7f0e008d
    goto :focus
    :list
    const/16 v4, 0x8
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v1, v4}, Landroid/view/View;->setActivated(Z)V
    const-string v0, "Menu"
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v3}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I
    move-result v0
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V
    if-nez v0, :radio
    const v0, 0x7f0e0090
    goto :focus
    :radio
    const v0, 0x7f0e0091
    :focus
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    return-void
.end method

.method public shomerMarkQuality(I)V
    .locals 1
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    if-nez v0, :done
    invoke-static {p0, p1}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V
    :done
    return-void
.end method

.method public shomerSoftAction(I)V
    .locals 1
    const/4 v0, 0x1
    if-ne p1, v0, :menu
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->m()V
    return-void
    :menu
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    xor-int/lit8 v0, v0, 0x1
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v0
    const v1, 0x7f0e008f
    if-ne v0, v1, :not_menu
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    return-void
    :not_menu
    const v1, 0x7f0e0090
    if-eq v0, v1, :high
    const v1, 0x7f0e0091
    if-eq v0, v1, :radio
    const v1, 0x7f0e008d
    if-ne v0, v1, :not_settings
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/brochos/jstream/activity/PrefActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
    :not_settings
    const v1, 0x7f0e0093
    if-ne v0, v1, :old_action
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/brochos/jstream/activity/FavsActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "NowP"
    iget-object v2, p0, Lcom/brochos/jstream/activity/StationActivity;->k:Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x63
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
    :old_action
    const v1, 0x7f0e0089
    if-eq v0, v1, :send
    const v1, 0x7f0e008b
    if-eq v0, v1, :send
    const v1, 0x7f0e008c
    if-ne v0, v1, :done
    :send
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V
    const-string v2, "shomerMenuAction"
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    const/4 v0, 0x1
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    return-void
    :high
    const/4 v0, 0x0
    goto :page
    :radio
    const/4 v0, 0x1
    :page
    iget-object v1, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;
    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    :done
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2
    invoke-super {p0, p1, p2, p3}, Lcom/brochos/jstream/activity/a;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x63
    if-ne p1, v0, :done
    const/4 v0, -0x1
    if-ne p2, v0, :done
    if-eqz p3, :done
    const-string v0, "station"
    invoke-virtual {p3, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p0, p2, p3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :done
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onSaveInstanceState(Landroid/os/Bundle;)V
    const-string v0, "shomerMenuOpen"
    iget-boolean v1, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    return-void
.end method

.method public onBackPressed()V
    .locals 1
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    if-eqz v0, :back
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOrigin:Z
    if-nez v0, :back
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    return-void
    :back
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onBackPressed()V
    return-void
.end method
