.class public final Lcom/brochos/jstream/activity/FlipMenu;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;

.field private final owner:Landroid/app/Activity;

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/brochos/jstream/activity/FlipMenu;->owner:Landroid/app/Activity;
    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 3
    const v0, 0x7f0e008f
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    new-instance v1, Lcom/brochos/jstream/activity/FlipMenu;
    invoke-direct {v1, p0}, Lcom/brochos/jstream/activity/FlipMenu;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const v0, 0x7f0e0090
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const v0, 0x7f0e0091
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    iget-object v0, p0, Lcom/brochos/jstream/activity/FlipMenu;->owner:Landroid/app/Activity;
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v1
    const v2, 0x7f0e008f
    if-ne v1, v2, :quality
    new-instance v2, Landroid/widget/PopupMenu;
    invoke-direct {v2, v0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
    invoke-virtual {v2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v3
    invoke-virtual {v0, v3}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z
    move-result v4
    if-eqz v4, :done
    invoke-virtual {v0, v3}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z
    move-result v4
    if-eqz v4, :done
    invoke-virtual {v2, p0}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    invoke-virtual {v2}, Landroid/widget/PopupMenu;->show()V
    return-void
    :quality
    const v2, 0x7f0e0052
    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    check-cast v2, Landroid/support/v4/view/ViewPager;
    const v3, 0x7f0e0090
    const/4 v4, 0x0
    if-eq v1, v3, :page
    const/4 v4, 0x1
    :page
    invoke-virtual {v2, v4}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V
    :done
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1
    iget-object v0, p0, Lcom/brochos/jstream/activity/FlipMenu;->owner:Landroid/app/Activity;
    invoke-virtual {v0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    return v0
.end method

.method public static markQuality(Landroid/app/Activity;I)V
    .locals 3
    const v0, 0x7f0e0090
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const v1, 0x7f0e0091
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v0, :done
    if-eqz v1, :done
    const/4 v2, 0x0
    if-nez p1, :radio
    const/4 v2, 0x1
    :radio
    invoke-virtual {v0, v2}, Landroid/view/View;->setActivated(Z)V
    xor-int/lit8 v2, v2, 0x1
    invoke-virtual {v1, v2}, Landroid/view/View;->setActivated(Z)V
    :done
    return-void
.end method
