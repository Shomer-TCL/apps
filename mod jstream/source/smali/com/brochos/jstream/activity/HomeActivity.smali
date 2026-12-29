.class public Lcom/brochos/jstream/activity/HomeActivity;
.super Lcom/brochos/jstream/activity/a;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/brochos/jstream/g;


# instance fields
.field private shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
.field public j:Lcom/brochos/jstream/a/a;

.field private k:Lcom/brochos/jstream/Station;

.field private l:Ljava/lang/String;

.field private m:I

.field private n:I

.field private o:I

.field private p:J

.field private q:Landroid/widget/ImageButton;

.field private r:Landroid/widget/TextView;

.field private s:Landroid/widget/TextView;

.field private t:Landroid/widget/TextView;

.field private u:Landroid/widget/TextView;

.field private v:Landroid/view/View;

.field private w:Landroid/view/View;

.field private x:Lcom/brochos/jstream/activity/j;

.field private y:Lcom/brochos/jstream/e;

.field private z:Lcom/brochos/jstream/activity/h;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0}, Lcom/brochos/jstream/activity/a;-><init>()V

    .line 60
    const v0, 0x7f070030

    iput v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->m:I

    .line 664
    return-void
.end method

.method static synthetic a(Lcom/brochos/jstream/activity/HomeActivity;Lcom/brochos/jstream/activity/j;)Lcom/brochos/jstream/activity/j;
    .locals 0

    .prologue
    .line 48
    iput-object p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->x:Lcom/brochos/jstream/activity/j;

    return-object p1
.end method

.method private a(II)V
    .locals 7

    .prologue
    const/16 v6, 0x3a

    const/16 v5, 0x30

    const/16 v4, 0xa

    .line 554
    const v0, 0x7f07002e

    if-ne p1, v0, :cond_3

    if-lez p2, :cond_3

    .line 555
    div-int/lit16 v0, p2, 0x3e8

    .line 556
    div-int/lit16 v1, v0, 0xe10

    .line 557
    mul-int/lit16 v2, v1, 0xe10

    sub-int/2addr v0, v2

    .line 558
    div-int/lit8 v2, v0, 0x3c

    .line 559
    mul-int/lit8 v3, v2, 0x3c

    sub-int p2, v0, v3

    .line 561
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 562
    if-lez v1, :cond_0

    .line 563
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 565
    :cond_0
    if-ge v2, v4, :cond_1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 566
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 567
    if-ge p2, v4, :cond_2

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 568
    :cond_2
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 569
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->r:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 573
    :goto_0
    iput p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->m:I

    .line 574
    iput p2, p0, Lcom/brochos/jstream/activity/HomeActivity;->o:I

    .line 575
    return-void

    .line 571
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->r:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0
.end method

.method private a(J)V
    .locals 7

    .prologue
    const/16 v6, 0x3a

    const/16 v5, 0x30

    const/16 v4, 0xa

    .line 578
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_3

    .line 579
    const-wide/16 v0, 0x3e8

    div-long/2addr p1, v0

    .line 580
    long-to-int v0, p1

    .line 581
    div-int/lit16 v1, v0, 0xe10

    .line 582
    mul-int/lit16 v2, v1, 0xe10

    sub-int/2addr v0, v2

    .line 583
    div-int/lit8 v2, v0, 0x3c

    .line 584
    mul-int/lit8 v3, v2, 0x3c

    sub-int/2addr v0, v3

    .line 586
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 587
    if-lez v1, :cond_0

    .line 588
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 590
    :cond_0
    if-ge v2, v4, :cond_1

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 591
    :cond_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 592
    if-ge v0, v4, :cond_2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 593
    :cond_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 594
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->u:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 595
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->u:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 600
    :goto_0
    iput-wide p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->p:J

    .line 601
    return-void

    .line 598
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->u:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method

.method private a(Lcom/brochos/jstream/Station;Z)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 468
    if-eqz p1, :cond_1

    .line 469
    iput-object p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    .line 470
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->s:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v1}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 471
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->t:Landroid/widget/TextView;

    const v1, 0x7f070025

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 472
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v0}, Lcom/brochos/jstream/Station;->d()Z

    move-result v0

    if-nez v0, :cond_2

    .line 473
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->s:Landroid/widget/TextView;

    const v1, 0x7f020057

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 477
    :goto_0
    if-eqz p2, :cond_0

    .line 478
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->p()V

    .line 480
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "curSong"

    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v2}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 482
    :cond_1
    return-void

    .line 475
    :cond_2
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->s:Landroid/widget/TextView;

    const v1, 0x7f02004d

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/brochos/jstream/activity/HomeActivity;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->m()V

    return-void
.end method

.method static synthetic a(Lcom/brochos/jstream/activity/HomeActivity;Lcom/brochos/jstream/Station;Z)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1, p2}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/Station;Z)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 535
    if-eqz p1, :shomer_metadata_preserve_null
    invoke-static {p1}, Lcom/brochos/jstream/ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    :shomer_metadata_preserve_null
    iput-object p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->l:Ljava/lang/String;

    .line 536
    if-eqz p1, :cond_0

    .line 538
    invoke-direct {p0, p1}, Lcom/brochos/jstream/activity/HomeActivity;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 539
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->t:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 543
    :goto_0
    return-void

    .line 541
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->t:Landroid/widget/TextView;

    const v1, 0x7f070025

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 546
    const-string v0, " - "

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 547
    const-string v0, " - "

    const-string v1, "\n"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 550
    :cond_0
    return-object p1
.end method

.method private b(I)V
    .locals 2

    .prologue
    .line 524
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 525
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;

    const v1, 0x7f02005d

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V
    const-string v1, "Stop"
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 526
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;

    const-string v1, "Stop"

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 531
    :cond_0
    :goto_0
    iput p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    .line 532
    return-void

    .line 527
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 528
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;

    const v1, 0x7f020058

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V
    const-string v1, "Play"
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 529
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;

    const-string v1, "Play"

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private m()V
    .locals 2

    .prologue
    .line 163
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->v:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 164
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->w:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/brochos/jstream/activity/a;->restoreShomerFocus()V
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-nez v0, :flip_focus_done
    const v0, 0x7f0e0062
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :flip_focus_done
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :flip_focus_done
    .line 165
    return-void
.end method

.method private n()V
    .locals 1
    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerOpenStations(Z)V
    return-void
.end method

.method private shomerOpenStations(Z)V
    .locals 3

    .prologue
    .line 451
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/brochos/jstream/activity/StationActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 452
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    if-eqz v1, :cond_0

    .line 453
    const-string v1, "NowP"

    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v2}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 455
    :cond_0
    const-string v1, "shomerOpenMenu"
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 456
    return-void
.end method

.method private o()V
    .locals 3

    .prologue
    .line 459
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/brochos/jstream/activity/FavsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 461
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    if-eqz v1, :cond_0

    .line 462
    const-string v1, "NowP"

    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v2}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 464
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 465
    return-void
.end method

.method private p()V
    .locals 3

    .prologue
    .line 485
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_0

    .line 486
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/brochos/jstream/streamer/Streamer;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 487
    const-string v1, "com.shomer.jstream.streamer"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 488
    const-string v1, "command"

    const-string v2, "play"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 489
    const-string v1, "station"

    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 490
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 495
    :goto_0
    return-void

    .line 493
    :cond_0
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->n()V

    goto :goto_0
.end method

.method private q()V
    .locals 3

    .prologue
    .line 498
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/brochos/jstream/streamer/Streamer;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 499
    const-string v1, "com.shomer.jstream.streamer"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 500
    const-string v1, "command"

    const-string v2, "stop"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 501
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 502
    return-void
.end method

.method private r()V
    .locals 6

    .prologue
    .line 509
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->y:Lcom/brochos/jstream/e;

    .line 512
    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->c()I

    move-result v2

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->c()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->b(I)V

    .line 513
    :cond_0
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->l:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v2

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->a(Ljava/lang/String;)V

    .line 514
    :cond_1
    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->m:I

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->f()I

    move-result v2

    if-ne v1, v2, :cond_2

    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->o:I

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->d()I

    move-result v2

    if-eq v1, v2, :cond_3

    .line 515
    :cond_2
    invoke-virtual {v0}, Lcom/brochos/jstream/e;->f()I

    move-result v1

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->d()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/brochos/jstream/activity/HomeActivity;->a(II)V

    .line 517
    :cond_3
    iget-wide v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->p:J

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->h()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->h()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->a(J)V

    .line 520
    :cond_4
    return-void
.end method


# virtual methods
.method public a(Lcom/brochos/jstream/activity/h;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 204
    iput-object p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->z:Lcom/brochos/jstream/activity/h;

    .line 205
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->z:Lcom/brochos/jstream/activity/h;

    iget-boolean v0, v0, Lcom/brochos/jstream/activity/h;->a:Z

    if-nez v0, :cond_1

    .line 220
    :cond_0
    :goto_0
    return-void

    .line 209
    :cond_1
    const v0, 0x7f0e006a

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 210
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 211
    iget-object v1, p1, Lcom/brochos/jstream/activity/h;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 213
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 214
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    iget-object v1, p1, Lcom/brochos/jstream/activity/h;->d:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 217
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p1, Lcom/brochos/jstream/activity/h;->d:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 218
    invoke-virtual {v0, v1, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0
.end method

.method public b_()V
    .locals 0

    .prologue
    .line 505
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->r()V

    .line 506
    return-void
.end method

.method public c()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 183
    new-instance v0, Lcom/brochos/jstream/activity/i;

    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->z:Lcom/brochos/jstream/activity/h;

    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-direct {v0, v1, v2}, Lcom/brochos/jstream/activity/i;-><init>(Lcom/brochos/jstream/activity/h;Lcom/brochos/jstream/Station;)V

    return-object v0
.end method

.method public l()V
    .locals 8

    .prologue
    const/4 v0, 0x0

    .line 349
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SENDTO"

    const-string v3, "mailto:yossie.android@gmail.com"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 350
    const-string v2, "android.intent.extra.SUBJECT"

    const-string v3, "JStream - Help"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 354
    :try_start_0
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v0, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 359
    :goto_0
    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I

    move-result v2

    .line 360
    iget-object v3, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    const-string v4, "lastUpdate"

    const-wide/16 v6, 0x0

    invoke-interface {v3, v4, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 362
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 363
    const-string v6, "\n\n---\n\nPlease don\'t edit anything below..."

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    const-string v6, "\n\nAndroid Version: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 365
    const-string v6, "\nJStream Version: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 366
    const-string v0, "\nDevice Name: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    const-string v0, "\nCarrier/Manuf.: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    const-string v0, "\ncPlayer: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 369
    const-string v0, "\nUpd: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 370
    const-string v0, "\n\n---\n\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 373
    const v0, 0x7f07001e

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 374
    return-void

    .line 355
    :catch_0
    move-exception v2

    goto/16 :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 377
    invoke-super {p0, p1, p2, p3}, Lcom/brochos/jstream/activity/a;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1
    if-ne p1, v0, :station_result
    if-ne p2, v0, :station_result
    if-eqz p3, :station_result
    const-string v0, "shomerMenuAction"
    const/4 v1, 0x0
    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    const v1, 0x7f0e0089
    if-eq v0, v1, :old_action
    const v1, 0x7f0e008b
    if-eq v0, v1, :old_action
    const v1, 0x7f0e008c
    if-ne v0, v1, :station_result
    :old_action
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerChooseMenu(I)Z
    return-void
    :station_result

    .line 379
    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    .line 380
    const-string v0, "station"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/Station;

    .line 381
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    if-eqz v1, :cond_2

    .line 382
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v1, v0}, Lcom/brochos/jstream/Station;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    if-ne v1, v2, :cond_1

    .line 383
    :cond_0
    invoke-direct {p0, v0, v2}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/Station;Z)V

    .line 390
    :cond_1
    :goto_0
    return-void

    .line 387
    :cond_2
    invoke-direct {p0, v0, v2}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/Station;Z)V

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 393
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 414
    :cond_0
    :goto_0
    return-void

    .line 395
    :sswitch_0
    iget v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 396
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->p()V

    goto :goto_0

    .line 397
    :cond_1
    iget v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 398
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->q()V

    goto :goto_0

    .line 402
    :sswitch_1
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->n()V

    goto :goto_0

    .line 405
    :sswitch_2
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->o()V

    goto :goto_0

    .line 408
    :sswitch_3
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->z:Lcom/brochos/jstream/activity/h;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->z:Lcom/brochos/jstream/activity/h;

    iget-object v0, v0, Lcom/brochos/jstream/activity/h;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v0, "External link unavailable in this keypad edition."
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 393
    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0e0065 -> :sswitch_0
        0x7f0e006a -> :sswitch_3
        0x7f0e006c -> :sswitch_2
        0x7f0e006e -> :sswitch_1
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 10

    .prologue
    const/4 v3, 0x0

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 78
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onCreate(Landroid/os/Bundle;)V

    .line 81
    const v0, 0x7f03001f

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->setContentView(I)V

    # Player footer is hint-only; physical keys are dispatched above.

    .line 83
    const v0, 0x7f0e0062

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->v:Landroid/view/View;

    .line 84
    const v0, 0x7f0e0059

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->w:Landroid/view/View;

    .line 86
    const v0, 0x7f0e0065

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setLongClickable(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V


    .line 88
    const v0, 0x7f0e0066

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->r:Landroid/widget/TextView;

    .line 89
    const v0, 0x7f0e0063

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->s:Landroid/widget/TextView;

    .line 90
    const v0, 0x7f0e0064

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->t:Landroid/widget/TextView;

    .line 91
    const v0, 0x7f0e0067

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->u:Landroid/widget/TextView;

    .line 97
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->setVolumeControlStream(I)V

    .line 100
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "disclaimerV2"

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 101
    invoke-virtual {p0, v7}, Lcom/brochos/jstream/activity/HomeActivity;->showDialog(I)V

    .line 107
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    move-object v2, v0

    .line 113
    :goto_0
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/JStreamApp;

    .line 114
    iget-object v1, v0, Lcom/brochos/jstream/JStreamApp;->b:Lcom/brochos/jstream/e;

    iput-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->y:Lcom/brochos/jstream/e;

    .line 118
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    const-string v4, "curSong"

    const-string v5, "notAllowed"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 120
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/brochos/jstream/activity/i;

    .line 123
    if-eqz v1, :cond_7

    .line 125
    iget-object v3, v1, Lcom/brochos/jstream/activity/i;->a:Lcom/brochos/jstream/activity/h;

    .line 126
    iget-object v1, v1, Lcom/brochos/jstream/activity/i;->b:Lcom/brochos/jstream/Station;

    move-object v9, v3

    move-object v3, v1

    move-object v1, v9

    .line 128
    :goto_1
    iget-object v5, v0, Lcom/brochos/jstream/JStreamApp;->b:Lcom/brochos/jstream/e;

    invoke-virtual {v5}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v5

    .line 130
    if-eqz v3, :cond_2

    .line 131
    invoke-direct {p0, v3, v6}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/Station;Z)V

    .line 132
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->m()V

    .line 144
    :goto_2
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/brochos/jstream/activity/h;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 145
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/activity/h;)V

    .line 154
    :goto_3
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "lastUpdate"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 157
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/brochos/jstream/UpdateService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 158
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 160
    :cond_1
    return-void

    .line 108
    :catch_0
    move-exception v0

    .line 110
    const-string v0, "?"

    move-object v2, v0

    goto :goto_0

    .line 133
    :cond_2
    if-eqz v5, :cond_3

    .line 135
    invoke-direct {p0, v5, v6}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/Station;Z)V

    .line 136
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->m()V

    goto :goto_2

    .line 137
    :cond_3
    const-string v3, "notAllowed"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 138
    new-instance v3, Lcom/brochos/jstream/activity/j;

    iget-object v0, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    invoke-direct {v3, p0, v0}, Lcom/brochos/jstream/activity/j;-><init>(Lcom/brochos/jstream/activity/HomeActivity;Lcom/brochos/jstream/b;)V

    iput-object v3, p0, Lcom/brochos/jstream/activity/HomeActivity;->x:Lcom/brochos/jstream/activity/j;

    .line 139
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->x:Lcom/brochos/jstream/activity/j;

    new-array v3, v7, [Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-virtual {v0, v3}, Lcom/brochos/jstream/activity/j;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_2

    .line 141
    :cond_4
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->m()V

    goto :goto_2

    .line 147
    :cond_5
    new-instance v0, Lcom/brochos/jstream/a/a;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/a/a;-><init>(Lcom/brochos/jstream/activity/HomeActivity;)V

    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->j:Lcom/brochos/jstream/a/a;

    .line 148
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 149
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v1, v3, :cond_6

    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->j:Lcom/brochos/jstream/a/a;

    new-array v3, v8, [Ljava/lang/String;

    aput-object v2, v3, v6

    aput-object v0, v3, v7

    invoke-static {v1, v3}, Lcom/brochos/jstream/f/l;->a(Landroid/os/AsyncTask;[Ljava/lang/String;)V

    goto :goto_3

    .line 150
    :cond_6
    iget-object v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->j:Lcom/brochos/jstream/a/a;

    new-array v3, v8, [Ljava/lang/String;

    aput-object v2, v3, v6

    aput-object v0, v3, v7

    invoke-virtual {v1, v3}, Lcom/brochos/jstream/a/a;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_3

    :cond_7
    move-object v1, v3

    goto/16 :goto_1
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 285
    const/4 v0, 0x0

    .line 286
    if-ne p1, v3, :cond_1

    .line 288
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 289
    const v1, 0x7f070015

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Yes"

    new-instance v3, Lcom/brochos/jstream/activity/d;

    invoke-direct {v3, p0}, Lcom/brochos/jstream/activity/d;-><init>(Lcom/brochos/jstream/activity/HomeActivity;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "No"

    new-instance v3, Lcom/brochos/jstream/activity/c;

    invoke-direct {v3, p0}, Lcom/brochos/jstream/activity/c;-><init>(Lcom/brochos/jstream/activity/HomeActivity;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 310
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 345
    :cond_0
    :goto_0
    return-object v0

    .line 313
    :cond_1
    if-ne p1, v5, :cond_0

    .line 315
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 316
    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "15"

    aput-object v2, v1, v4

    const-string v2, "20"

    aput-object v2, v1, v3

    const-string v2, "30"

    aput-object v2, v1, v5

    const/4 v2, 0x3

    const-string v3, "60"

    aput-object v3, v1, v2

    .line 317
    new-array v2, v6, [I

    fill-array-data v2, :array_0

    .line 318
    const-string v2, "Sleep Timer"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/brochos/jstream/activity/g;

    invoke-direct {v3, p0}, Lcom/brochos/jstream/activity/g;-><init>(Lcom/brochos/jstream/activity/HomeActivity;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Yes"

    new-instance v3, Lcom/brochos/jstream/activity/f;

    invoke-direct {v3, p0}, Lcom/brochos/jstream/activity/f;-><init>(Lcom/brochos/jstream/activity/HomeActivity;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "No"

    new-instance v3, Lcom/brochos/jstream/activity/e;

    invoke-direct {v3, p0}, Lcom/brochos/jstream/activity/e;-><init>(Lcom/brochos/jstream/activity/HomeActivity;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 342
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    goto :goto_0

    .line 317
    nop

    :array_0
    .array-data 4
        0xf
        0x14
        0x1e
        0x3c
    .end array-data
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 223
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 224
    const v1, 0x7f0f0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 225
    const/4 v0, 0x1

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 169
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onDestroy()V

    .line 172
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->j:Lcom/brochos/jstream/a/a;

    if-eqz v0, :cond_0

    .line 173
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->j:Lcom/brochos/jstream/a/a;

    iput-object v1, v0, Lcom/brochos/jstream/a/a;->a:Lcom/brochos/jstream/activity/HomeActivity;

    .line 175
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->x:Lcom/brochos/jstream/activity/j;

    if-eqz v0, :cond_1

    .line 176
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->x:Lcom/brochos/jstream/activity/j;

    iput-object v1, v0, Lcom/brochos/jstream/activity/j;->a:Lcom/brochos/jstream/activity/HomeActivity;

    .line 178
    :cond_1
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    const/4 v2, 0x2

    const/4 v0, 0x1

    .line 419
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_0

    .line 420
    sparse-switch p1, :sswitch_data_0

    .line 447
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/brochos/jstream/activity/a;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    :cond_1
    :goto_0
    return v0

    .line 422
    :sswitch_0
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->o()V

    goto :goto_0

    .line 425
    :sswitch_1
    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    if-ne v1, v0, :cond_1

    .line 426
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->p()V

    goto :goto_0

    .line 430
    :sswitch_2
    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    if-ne v1, v0, :cond_2

    .line 431
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->p()V

    goto :goto_0

    .line 432
    :cond_2
    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    if-ne v1, v2, :cond_1

    .line 433
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->q()V

    goto :goto_0

    .line 438
    :sswitch_3
    iget v1, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I

    if-ne v1, v2, :cond_1

    .line 439
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->q()V

    goto :goto_0

    .line 443
    :sswitch_4
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->n()V

    goto :goto_0

    .line 420
    :sswitch_data_0
    .sparse-switch
        0x55 -> :sswitch_2
        0x56 -> :sswitch_3
        0x57 -> :sswitch_4
        0x7e -> :sswitch_1
        0x7f -> :sswitch_3
        0xae -> :sswitch_0
    .end sparse-switch
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerChooseMenu(I)Z
    move-result v0
    if-nez v0, :done
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    :done
    return v0
.end method

.method public shomerChooseMenu(I)Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    .line 229
    move v1, p1

    packed-switch v1, :pswitch_data_0

    .line 279
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 231
    :pswitch_0
    const-string v1, "UI Action"

    const-string v2, "Menu Press"

    const-string v3, "Contact Us"

    invoke-static {p0, v1, v2, v3}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->l()V

    goto :goto_0

    .line 236
    :pswitch_1
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/brochos/jstream/streamer/Streamer;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 237
    const-string v2, "com.shomer.jstream.streamer"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    const-string v2, "command"

    const-string v3, "sleepstart"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 239
    const-string v2, "sleeptime"

    const/16 v3, 0xf

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 240
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 244
    :pswitch_2
    const-string v1, "UI Action"

    const-string v2, "Menu Press"

    const-string v3, "Rate App"

    invoke-static {p0, v1, v2, v3}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    const-string v3, "market://details?id=com.brochos.jstream"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 249
    :catch_0
    move-exception v1

    goto :goto_0

    .line 255
    :pswitch_3
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/brochos/jstream/activity/PrefActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 259
    :pswitch_4
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 260
    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 261
    const-string v2, "android.intent.extra.SUBJECT"

    const-string v3, "Jewish Music Streaming for Android"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    iget-object v2, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    if-eqz v2, :cond_1

    .line 263
    const-string v2, "UI Action"

    const-string v3, "Menu Press"

    const-string v4, "Share Specific"

    invoke-static {p0, v2, v3, v4}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 265
    const-string v3, "Listening to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    iget-object v3, p0, Lcom/brochos/jstream/activity/HomeActivity;->l:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/brochos/jstream/activity/HomeActivity;->l:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " on "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    :cond_0
    iget-object v3, p0, Lcom/brochos/jstream/activity/HomeActivity;->k:Lcom/brochos/jstream/Station;

    invoke-virtual {v3}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    const-string v3, " with JStream for Android http://jstream.brochos.com/download"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    const-string v3, "android.intent.extra.TEXT"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 275
    :goto_1
    const-string v2, "Share"

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 272
    :cond_1
    const-string v2, "UI Action"

    const-string v3, "Menu Press"

    const-string v4, "Share General"

    invoke-static {p0, v2, v3, v4}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    const-string v2, "android.intent.extra.TEXT"

    const-string v3, "Check out JStream: A free Jewish Music streaming app for android. http://jstream.brochos.com/download"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_1

    .line 229
    nop

    :pswitch_data_0
    .packed-switch 0x7f0e0089
        :pswitch_4
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 198
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onPause()V
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :shomer_no_pending_key
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :shomer_no_pending_key


    .line 200
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->y:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->a()V

    .line 201
    return-void
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 189
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onResume()V

    .line 192
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->y:Lcom/brochos/jstream/e;

    invoke-virtual {v0, p0}, Lcom/brochos/jstream/e;->a(Lcom/brochos/jstream/g;)V

    .line 193
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->r()V

    .line 194
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-nez v0, :ready
    new-instance v0, Lcom/brochos/jstream/activity/ShomerSoftKeys;
    invoke-direct {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;-><init>()V
    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    :ready
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, 1
    invoke-static {v1, v2}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->kind(IZ)I
    move-result v1
    invoke-virtual {v0, p1, v1}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->track(Landroid/view/KeyEvent;I)I
    move-result v1
    if-ltz v1, :pass
    if-eqz v1, :consume
    const v2, 0x7f0e0062
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :consume
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z
    move-result v2
    if-eqz v2, :consume
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->shomerSoftAction(I)V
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
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method

.method public shomerSoftAction(I)V
    .locals 2
    const/4 v0, 0x1
    if-ne p1, v0, :not_left
    invoke-direct {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerOpenStations(Z)V
    return-void
    :not_left
    const/4 v1, 0x2
    if-ne p1, v1, :center
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->n()V
    return-void
    :center
    iget v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I
    const/4 v1, 0x1
    if-ne v0, v1, :not_play
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->p()V
    return-void
    :not_play
    const/4 v1, 0x2
    if-ne v0, v1, :done
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->q()V
    :done
    return-void
.end method
