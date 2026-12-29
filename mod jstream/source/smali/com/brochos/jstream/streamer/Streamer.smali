.class public Lcom/brochos/jstream/streamer/Streamer;
.super Landroid/app/Service;
.source "SourceFile"

# interfaces
.implements Lcom/brochos/jstream/a/c;
.implements Lcom/brochos/jstream/d;
.implements Lcom/brochos/jstream/streamer/i;


# instance fields
.field private shomerLookup:Lcom/brochos/jstream/streamer/ShomerLookup;
.field private shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
.field private shomerEngine:I
.field public a:Lcom/brochos/jstream/a/b;

.field private b:Z

.field private final c:Lcom/brochos/jstream/streamer/n;

.field private final d:Lcom/brochos/jstream/f/h;

.field private e:Z

.field private f:Lcom/brochos/jstream/e;

.field private g:Lcom/brochos/jstream/streamer/h;

.field private h:Landroid/app/NotificationManager;

.field private i:Landroid/media/AudioManager;

.field private j:Landroid/net/ConnectivityManager;

.field private k:Landroid/net/wifi/WifiManager$WifiLock;

.field private l:Landroid/content/SharedPreferences;

.field private m:Lcom/brochos/jstream/a;

.field private n:Landroid/telephony/TelephonyManager;

.field private o:Landroid/telephony/PhoneStateListener;

.field private p:Z

.field private q:Lcom/brochos/jstream/b;

.field private r:Landroid/support/v4/media/session/MediaSessionCompat;

.field private s:J

.field private t:J

.field private u:Z

.field private v:Z

.field private w:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 55
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 81
    new-instance v0, Lcom/brochos/jstream/streamer/n;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/streamer/n;-><init>(Lcom/brochos/jstream/streamer/Streamer;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    .line 82
    new-instance v0, Lcom/brochos/jstream/f/h;

    invoke-direct {v0}, Lcom/brochos/jstream/f/h;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->d:Lcom/brochos/jstream/f/h;

    .line 111
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    .line 117
    new-instance v0, Lcom/brochos/jstream/streamer/l;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/streamer/l;-><init>(Lcom/brochos/jstream/streamer/Streamer;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->w:Landroid/content/BroadcastReceiver;

    .line 914
    return-void
.end method

.method private final a(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/brochos/jstream/Station;Ljava/lang/String;)Landroid/app/Notification;
    .locals 12

    .prologue
    const/16 v11, 0x64

    const/high16 v10, 0x8000000

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 758
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->b:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 831
    :goto_0
    return-object v0

    .line 760
    :cond_0
    new-instance v7, Landroid/support/v7/a/ay;

    invoke-direct {v7, p0}, Landroid/support/v7/a/ay;-><init>(Landroid/content/Context;)V

    .line 762
    const/16 v0, 0x67

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.shomer.jstream.streamer"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "command"

    const-string v3, "shut"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v8

    .line 764
    new-instance v0, Landroid/support/v7/a/bc;

    invoke-direct {v0}, Landroid/support/v7/a/bc;-><init>()V

    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaSessionCompat;->c()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/a/bc;->a(Landroid/support/v4/media/session/MediaSessionCompat$Token;)Landroid/support/v7/a/bc;

    move-result-object v0

    new-array v1, v5, [I

    aput v6, v1, v6

    invoke-virtual {v0, v1}, Landroid/support/v7/a/bc;->a([I)Landroid/support/v7/a/bc;

    move-result-object v0

    .line 767
    invoke-virtual {v0, v8}, Landroid/support/v7/a/bc;->a(Landroid/app/PendingIntent;)Landroid/support/v7/a/bc;

    .line 768
    invoke-virtual {v0, v5}, Landroid/support/v7/a/bc;->a(Z)Landroid/support/v7/a/bc;

    .line 769
    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->a(Landroid/support/v4/app/bx;)Landroid/support/v4/app/bl;

    .line 771
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->c()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    move v4, v5

    .line 777
    :goto_1
    if-eqz v4, :cond_2

    .line 778
    const-string v1, "Pause"

    .line 781
    const v2, 0x7f020052

    .line 782
    new-instance v0, Landroid/content/Intent;

    const-string v3, "com.shomer.jstream.streamer"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v3, "command"

    const-string v9, "togglepause"

    invoke-virtual {v0, v3, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v11, v0, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 783
    const v0, 0x7f020055

    .line 792
    :goto_2
    new-instance v9, Landroid/support/v4/app/bh;

    invoke-direct {v9, v2, v1, v3}, Landroid/support/v4/app/bh;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v7, v9}, Landroid/support/v7/a/ay;->a(Landroid/support/v4/app/bh;)Landroid/support/v4/app/bl;

    .line 794
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_3

    .line 795
    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->a(I)Landroid/support/v4/app/bl;

    .line 801
    :goto_3
    if-eqz p3, :cond_4

    if-eqz p2, :cond_4

    .line 802
    invoke-virtual {v7, p3}, Landroid/support/v7/a/ay;->a(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    .line 803
    invoke-virtual {p2}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->b(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    .line 813
    :goto_4
    const-wide/16 v0, 0x0

    invoke-virtual {v7, v0, v1}, Landroid/support/v7/a/ay;->a(J)Landroid/support/v4/app/bl;

    .line 814
    invoke-virtual {v7, v5}, Landroid/support/v7/a/ay;->b(I)Landroid/support/v4/app/bl;

    .line 817
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 818
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 819
    invoke-static {p0, v6, v0, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 821
    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->a(Landroid/app/PendingIntent;)Landroid/support/v4/app/bl;

    .line 822
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_6

    .line 823
    invoke-virtual {v7, v4}, Landroid/support/v7/a/ay;->a(Z)Landroid/support/v4/app/bl;

    .line 824
    invoke-virtual {v7, v8}, Landroid/support/v7/a/ay;->b(Landroid/app/PendingIntent;)Landroid/support/v4/app/bl;

    .line 830
    :goto_5
    invoke-virtual {v7}, Landroid/support/v7/a/ay;->a()Landroid/app/Notification;

    move-result-object v0

    goto/16 :goto_0

    :cond_1
    move v4, v6

    .line 771
    goto :goto_1

    .line 787
    :cond_2
    const-string v1, "Play"

    .line 788
    const v2, 0x7f020053

    .line 789
    new-instance v0, Landroid/content/Intent;

    const-string v3, "com.shomer.jstream.streamer"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v3, "command"

    const-string v9, "togglepause"

    invoke-virtual {v0, v3, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v11, v0, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 790
    const v0, 0x7f020054

    goto :goto_2

    .line 798
    :cond_3
    const v0, 0x7f020059

    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->a(I)Landroid/support/v4/app/bl;

    goto :goto_3

    .line 805
    :cond_4
    if-eqz p2, :cond_5

    .line 806
    const-string v0, "JStream"

    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->a(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    .line 807
    invoke-virtual {p2}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->b(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    goto :goto_4

    .line 810
    :cond_5
    const-string v0, "JStream"

    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->a(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    .line 811
    const-string v0, ""

    invoke-virtual {v7, v0}, Landroid/support/v7/a/ay;->b(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    goto :goto_4

    .line 827
    :cond_6
    invoke-virtual {v7, v5}, Landroid/support/v7/a/ay;->a(Z)Landroid/support/v4/app/bl;

    goto :goto_5
.end method

.method private a(Landroid/content/Intent;)V
    .locals 5

    .prologue
    const v4, 0x7f070029

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 676
    const-string v0, "command"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 677
    if-nez v0, :cond_1

    .line 739
    :cond_0
    :goto_0
    return-void

    .line 679
    :cond_1
    const-string v1, "play"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 680
    const-string v0, "stationId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 681
    const-string v0, "stationId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Ljava/lang/String;)V

    goto :goto_0

    .line 683
    :cond_2
    const-string v0, "station"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 684
    const-string v0, "station"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/Station;

    .line 685
    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Lcom/brochos/jstream/Station;)V

    goto :goto_0

    .line 691
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 693
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Lcom/brochos/jstream/Station;)V

    goto :goto_0

    .line 697
    :cond_4
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->f()Z

    move-result v0

    if-nez v0, :cond_0

    .line 698
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 699
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V

    goto :goto_0

    .line 704
    :cond_5
    const-string v1, "togglepause"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 705
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 707
    invoke-direct {p0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    goto :goto_0

    .line 709
    :cond_6
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 711
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Lcom/brochos/jstream/Station;)V

    goto :goto_0

    .line 715
    :cond_7
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->f()Z

    move-result v0

    if-nez v0, :cond_0

    .line 716
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 717
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V

    goto/16 :goto_0

    .line 721
    :cond_8
    const-string v1, "pause"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 722
    invoke-direct {p0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 724
    :cond_9
    const-string v1, "stop"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 725
    const/4 v0, 0x1

    invoke-direct {p0, v0, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 727
    :cond_a
    const-string v1, "shut"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 728
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->j()V
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V

    goto/16 :goto_0

    .line 730
    :cond_b
    const-string v1, "sleepstart"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 731
    const-string v0, "sleeptime"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 732
    if-lez v0, :cond_0

    .line 733
    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(I)V

    goto/16 :goto_0

    .line 736
    :cond_c
    const-string v1, "sleepstop"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 737
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->i()V

    goto/16 :goto_0
.end method

.method static synthetic a(Lcom/brochos/jstream/streamer/Streamer;)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    return-void
.end method

.method static synthetic a(Lcom/brochos/jstream/streamer/Streamer;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->a(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic a(Lcom/brochos/jstream/streamer/Streamer;ZLjava/lang/String;)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/CharSequence;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 488
    new-instance v0, Landroid/support/v7/a/ay;

    invoke-direct {v0, p0}, Landroid/support/v7/a/ay;-><init>(Landroid/content/Context;)V

    .line 490
    const-string v1, "JStream Error"

    invoke-virtual {v0, v1}, Landroid/support/v7/a/ay;->a(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    .line 491
    const v1, 0x7f02004b

    invoke-virtual {v0, v1}, Landroid/support/v7/a/ay;->a(I)Landroid/support/v4/app/bl;

    .line 492
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/support/v7/a/ay;->a(J)Landroid/support/v4/app/bl;

    .line 493
    invoke-virtual {v0, p1}, Landroid/support/v7/a/ay;->b(Ljava/lang/CharSequence;)Landroid/support/v4/app/bl;

    .line 494
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/a/ay;->b(Z)Landroid/support/v4/app/bl;

    .line 496
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 497
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 498
    invoke-static {p0, v4, v1, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 499
    invoke-virtual {v0, v1}, Landroid/support/v7/a/ay;->a(Landroid/app/PendingIntent;)Landroid/support/v4/app/bl;

    .line 501
    invoke-virtual {v0}, Landroid/support/v7/a/ay;->a()Landroid/app/Notification;

    move-result-object v0

    .line 502
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->h:Landroid/app/NotificationManager;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 503
    return-void
.end method

.method private a(ZLjava/lang/String;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x4

    const/4 v0, 0x1

    const/4 v3, 0x0

    .line 408
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xe

    if-ge v1, v2, :cond_0

    move p1, v0

    .line 410
    :cond_0
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v2, 0x7f070030

    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->c(I)V

    .line 411
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1, v0}, Lcom/brochos/jstream/e;->a(I)V

    .line 412
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, v5}, Lcom/brochos/jstream/e;->a(Ljava/lang/String;)V

    .line 413
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, v3}, Lcom/brochos/jstream/e;->b(I)V

    .line 415
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->j()V
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    .line 420
    :cond_1
    invoke-direct {p0, v5}, Lcom/brochos/jstream/streamer/Streamer;->d(Ljava/lang/String;)V

    .line 421
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    .line 423
    if-eqz p1, :cond_2

    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->p:Z

    if-eqz v0, :cond_2

    .line 425
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->m:Lcom/brochos/jstream/a;

    invoke-virtual {v0}, Lcom/brochos/jstream/a;->b()Z

    .line 426
    iput-boolean v3, p0, Lcom/brochos/jstream/streamer/Streamer;->p:Z

    .line 428
    :cond_2
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->stopForeground(Z)V

    .line 430
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    .line 432
    :cond_3
    if-eqz p1, :cond_4

    .line 433
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V

    .line 439
    :goto_0
    return-void

    .line 436
    :cond_4
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    invoke-virtual {v0, v4}, Lcom/brochos/jstream/streamer/n;->removeMessages(I)V

    .line 437
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v4, v2, v3}, Lcom/brochos/jstream/streamer/n;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0
.end method

.method static synthetic b(Lcom/brochos/jstream/streamer/Streamer;)Landroid/content/SharedPreferences;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method private b(I)V
    .locals 4

    .prologue
    .line 591
    mul-int/lit16 v0, p1, 0x3e8

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    .line 592
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/brochos/jstream/streamer/Streamer;->s:J

    .line 593
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    const/4 v1, 0x3

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/brochos/jstream/streamer/n;->sendEmptyMessageDelayed(IJ)Z

    .line 594
    return-void
.end method

.method private b(Lcom/brochos/jstream/Station;)V
    .locals 1

    .prologue
    .line 329
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Ljava/lang/String;)V

    .line 331
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 321
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/streamer/n;->removeMessages(I)V

    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    move-result v0
    if-nez v0, :released_before_lookup
    const/16 v0, 0x5355
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    return-void
    :released_before_lookup
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    .line 323
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->u:Z

    .line 324
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->a(I)V

    .line 326
    invoke-direct {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->c(Ljava/lang/String;)V

    .line 327
    return-void
.end method

.method private c(Lcom/brochos/jstream/Station;)V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 342
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->b:Z
    if-nez v0, :cond_0
    if-nez p1, :cond_1

    .line 394
    :cond_0
    :goto_0
    return-void

    .line 343
    :cond_1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->m()V

    .line 346
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;

    const-string v1, "onlyWifi"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 347
    if-eqz v0, :cond_2

    .line 348
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->d()Z

    move-result v0

    .line 349
    if-nez v0, :cond_2

    .line 352
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f070032

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 353
    invoke-direct {p0, v2, v4}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    goto :goto_0

    .line 358
    :cond_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, p1}, Lcom/brochos/jstream/e;->a(Lcom/brochos/jstream/Station;)V

    .line 362
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->m:Lcom/brochos/jstream/a;

    if-eqz v0, :cond_3

    .line 363
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->m:Lcom/brochos/jstream/a;

    invoke-virtual {v0}, Lcom/brochos/jstream/a;->a()Z

    .line 364
    iput-boolean v3, p0, Lcom/brochos/jstream/streamer/Streamer;->p:Z

    .line 367
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->a()Z

    move-result v0

    if-nez v0, :cond_4

    .line 368
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0, v3}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Z)V

    .line 372
    :cond_4
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-direct {p0, v0, p1, v4}, Lcom/brochos/jstream/streamer/Streamer;->a(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/brochos/jstream/Station;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    .line 374
    invoke-virtual {p0, v3, v0}, Lcom/brochos/jstream/streamer/Streamer;->startForeground(ILandroid/app/Notification;)V

    .line 377
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->h:Landroid/app/NotificationManager;

    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    .line 379
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002f

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 380
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, v5}, Lcom/brochos/jstream/e;->a(I)V

    .line 382
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I
    move-result v0
    invoke-static {p1, v0}, Lcom/brochos/jstream/streamer/ShomerFailure;->initialEngine(Lcom/brochos/jstream/Station;I)I
    move-result v0
    invoke-direct {p0, p1, v0}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v0
    if-eqz v0, :cond_0

    .line 388
    :cond_5
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->l()V

    .line 389
    invoke-direct {p0, v4}, Lcom/brochos/jstream/streamer/Streamer;->d(Ljava/lang/String;)V

    .line 390
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    .line 392
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    goto/16 :goto_0
.end method

.method private c(Ljava/lang/String;)V
    .locals 5
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->j()V
    new-instance v0, Lcom/brochos/jstream/streamer/ShomerLookup;
    invoke-direct {v0,p0}, Lcom/brochos/jstream/streamer/ShomerLookup;-><init>(Lcom/brochos/jstream/streamer/Streamer;)V
    iput-object v0,p0,Lcom/brochos/jstream/streamer/Streamer;->shomerLookup:Lcom/brochos/jstream/streamer/ShomerLookup;
    if-eqz p1, :missing
    new-instance v1, Lcom/brochos/jstream/a/b;
    iget-object v2,p0,Lcom/brochos/jstream/streamer/Streamer;->q:Lcom/brochos/jstream/b;
    invoke-direct {v1,v0,v2},Lcom/brochos/jstream/a/b;-><init>(Lcom/brochos/jstream/a/c;Lcom/brochos/jstream/b;)V
    iput-object v1,p0,Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;
    iget-object v2,p0,Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    const-wide/16 v3,0x2710
    invoke-virtual {v2,v0,v3,v4},Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    const/4 v2,0x1
    new-array v2,v2,[Ljava/lang/String;
    const/4 v3,0x0
    aput-object p1,v2,v3
    # The default serial executor can sit behind catalog/song HTTP tasks.
    sget-object v3,Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;
    :try_start
    invoke-virtual {v1,v3,v2},Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end
    .catch Ljava/lang/RuntimeException; {:try_start .. :try_end} :rejected
    return-void
    :rejected
    move-exception v1
    :missing
    const/4 v1,0x0
    invoke-virtual {p0,v0,v1},Lcom/brochos/jstream/streamer/Streamer;->shomerLookupResult(Lcom/brochos/jstream/streamer/ShomerLookup;Lcom/brochos/jstream/Station;)V
    return-void
.end method

.method private d(Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v1, 0x2

    .line 867
    const-wide/16 v2, -0x1

    .line 868
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->c()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 869
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->d()I

    move-result v0

    int-to-long v2, v0

    .line 872
    :cond_0
    new-instance v0, Landroid/support/v4/media/session/ar;

    invoke-direct {v0}, Landroid/support/v4/media/session/ar;-><init>()V

    .line 874
    const-wide/16 v4, 0x404

    .line 875
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z

    move-result v6

    if-eqz v6, :cond_1

    const-wide/16 v6, 0x2

    or-long/2addr v4, v6

    .line 876
    :cond_1
    invoke-virtual {v0, v4, v5}, Landroid/support/v4/media/session/ar;->a(J)Landroid/support/v4/media/session/ar;

    .line 879
    iget-object v4, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-eqz v4, :cond_2

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v1}, Lcom/brochos/jstream/streamer/h;->e()I

    move-result v1

    .line 881
    :cond_2
    if-eqz p1, :cond_3

    .line 882
    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/ar;->a(Ljava/lang/CharSequence;)Landroid/support/v4/media/session/ar;

    .line 883
    const/4 v1, 0x7

    .line 885
    :cond_3
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual/range {v0 .. v6}, Landroid/support/v4/media/session/ar;->a(IJFJ)Landroid/support/v4/media/session/ar;

    .line 887
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/ar;->a()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    .line 888
    return-void
.end method

.method private e()Z
    .locals 2

    .prologue
    .line 89
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->c()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private f()Z
    .locals 3

    .prologue
    .line 296
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;

    const-string v1, "curSong"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 298
    if-eqz v0, :cond_0

    .line 300
    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Ljava/lang/String;)V

    .line 301
    const/4 v0, 0x1

    .line 304
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private g()V
    .locals 2

    .prologue
    .line 312
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->b()V

    .line 314
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-static {v0, v1}, Lcom/brochos/jstream/Widget1Provider;->a(Landroid/content/Context;Lcom/brochos/jstream/e;)V

    .line 316
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->k()V

    .line 318
    return-void
.end method

.method private h()V
    .locals 1

    .prologue
    .line 442
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-eqz v0, :cond_0

    .line 443
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->c()V

    .line 445
    :cond_0
    return-void
.end method

.method private i()V
    .locals 2

    .prologue
    .line 597
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    .line 598
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/brochos/jstream/streamer/Streamer;->s:J

    .line 599
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/streamer/n;->removeMessages(I)V

    .line 600
    return-void
.end method

.method private j()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    iget-object v0,p0,Lcom/brochos/jstream/streamer/Streamer;->shomerLookup:Lcom/brochos/jstream/streamer/ShomerLookup;
    iput-object v2,p0,Lcom/brochos/jstream/streamer/Streamer;->shomerLookup:Lcom/brochos/jstream/streamer/ShomerLookup;
    if-eqz v0,:lookup_done
    iget-object v1,p0,Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    invoke-virtual {v1,v0},Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :lookup_done
    .line 656
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;

    if-eqz v0, :cond_0

    .line 657
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/a/b;->cancel(Z)Z

    .line 658
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;

    iput-object v2, v0, Lcom/brochos/jstream/a/b;->b:Lcom/brochos/jstream/a/c;

    .line 659
    iput-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;

    .line 661
    :cond_0
    return-void
.end method

.method private k()V
    .locals 3

    .prologue
    .line 835
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->d:Lcom/brochos/jstream/f/h;

    invoke-virtual {v0, p0, v1}, Lcom/brochos/jstream/e;->a(Landroid/content/Context;Lcom/brochos/jstream/f/h;)Landroid/support/v4/media/session/MediaSessionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v1

    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v2}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/brochos/jstream/streamer/Streamer;->a(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/brochos/jstream/Station;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    .line 836
    if-eqz v0, :cond_0

    .line 837
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->h:Landroid/app/NotificationManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 839
    :cond_0
    return-void
.end method

.method private l()V
    .locals 3

    .prologue
    .line 842
    new-instance v0, Landroid/support/v4/media/h;

    invoke-direct {v0}, Landroid/support/v4/media/h;-><init>()V

    .line 844
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v1

    .line 845
    if-nez v1, :cond_0

    .line 847
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/h;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Landroid/support/v4/media/MediaMetadataCompat;)V

    .line 864
    :goto_0
    return-void

    .line 852
    :cond_0
    invoke-virtual {v1}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v1

    .line 853
    const-string v2, "android.media.metadata.ALBUM"

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/media/h;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/h;

    .line 854
    const-string v2, "android.media.metadata.ARTIST"

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/media/h;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/h;

    .line 855
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v1

    .line 856
    if-eqz v1, :cond_1

    .line 857
    const-string v2, "android.media.metadata.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/media/h;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/h;

    .line 863
    :goto_1
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/h;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Landroid/support/v4/media/MediaMetadataCompat;)V

    goto :goto_0

    .line 860
    :cond_1
    const-string v1, "android.media.metadata.TITLE"

    const-string v2, "..."

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/h;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/h;

    goto :goto_1
.end method

.method private m()V
    .locals 1

    .prologue
    .line 907
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 908
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->d()V

    .line 909
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->a()Lcom/brochos/jstream/streamer/h;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    .line 911
    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 603
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->v:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-eqz v0, :cond_0

    .line 604
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0, v1, v1}, Lcom/brochos/jstream/streamer/h;->a(FF)V

    .line 605
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->v:Z

    .line 607
    :cond_0
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    if-eqz v0, :done
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerWifiAllowed()Z
    move-result v0
    if-eqz v0, :no_wifi
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;
    invoke-virtual {v0}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;
    move-result-object v0
    if-eqz v0, :done
    iget v1, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerEngine:I
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    return-void
    :no_wifi
    const/4 v0, 0x0
    const/4 v1, 0x0
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V
    :done
    return-void
.end method

.method public a(I)V
    .locals 1

    .prologue
    .line 533
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, p1}, Lcom/brochos/jstream/e;->b(I)V

    .line 534
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0}, Lcom/brochos/jstream/e;->b()V

    .line 535
    return-void
.end method

.method public a(II)V
    .locals 3
    const/4 v0, 0x0
    const-string v1, "err"
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V
    const/16 v0, 0x5348
    if-ne p1, v0, :tls
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Station HTTP error ("
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :built
    :tls
    const/16 v0, 0x534d
    if-ne p1, v0, :tls_actual
    const-string v0, "Station returned a non-audio document"
    goto :notify
    :tls_actual
    const/16 v0, 0x5354
    if-ne p1, v0, :protocol
    const-string v0, "Station secure connection failed"
    goto :notify
    :protocol
    const/16 v0, 0x5350
    if-ne p1, v0, :dns
    const-string v0, "Station redirect not supported"
    goto :notify
    :dns
    const/16 v0, 0x5355
    if-ne p1, v0, :source_permission
    const-string v0, "Previous playback engine could not stop"
    goto :notify
    :source_permission
    const/16 v0, 0x5353
    if-ne p1, v0, :dns_actual
    const-string v0, "Station source access denied"
    goto :notify
    :dns_actual
    const/16 v0, 0x5344
    if-ne p1, v0, :timeout
    const-string v0, "Station host could not be found"
    goto :notify
    :timeout
    const/16 v0, 0x534c
    if-ne p1,v0,:lookup_timeout
    const-string v0,"Station unavailable in the current catalog"
    goto :notify
    :lookup_timeout
    const/16 v0,0x5356
    if-ne p1,v0,:engine_timeout
    const-string v0,"Station selection timed out"
    goto :notify
    :engine_timeout
    const/16 v0, 0x5357
    if-eq p1, v0, :timed_out
    const/16 v0, -0x6e
    if-ne p2, v0, :offline
    :timed_out
    const-string v0, "Station playback timed out"
    goto :notify
    :offline
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->c()Z
    move-result v0
    if-nez v0, :native_error
    const-string v0, "No Internet Connection"
    goto :notify
    :native_error
    const/16 v0, -0x3ec
    if-ne p2, v0, :format
    const-string v0, "Station connection failed"
    goto :notify
    :format
    const/16 v0, -0x3ef
    if-eq p2, v0, :unsupported
    const/16 v0, -0x3f2
    if-eq p2, v0, :unsupported
    const/16 v0, 0x265
    if-ne p2, v0, :numeric
    :unsupported
    const-string v0, "Station audio format not supported"
    goto :notify
    :numeric
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Station playback error ("
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ", "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :built
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :notify
    const-string v1, "JStreamPlayback"
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->a(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public a(Landroid/os/Message;)V
    .locals 8

    .prologue
    const-wide/16 v6, -0x1

    .line 553
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 588
    :cond_0
    :goto_0
    return-void

    .line 556
    :pswitch_0
    iget-wide v0, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    cmp-long v0, v0, v6

    if-eqz v0, :cond_0

    .line 557
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/brochos/jstream/streamer/Streamer;->s:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    .line 558
    iget-wide v2, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 560
    iput-wide v6, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    .line 562
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    .line 567
    :goto_1
    iget-wide v2, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    cmp-long v2, v2, v6

    if-eqz v2, :cond_2

    .line 568
    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    iget-wide v4, p0, Lcom/brochos/jstream/streamer/Streamer;->t:J

    sub-long v0, v4, v0

    invoke-virtual {v2, v0, v1}, Lcom/brochos/jstream/e;->a(J)V

    goto :goto_0

    .line 565
    :cond_1
    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    const/4 v3, 0x3

    const-wide/16 v4, 0x3e8

    invoke-virtual {v2, v3, v4, v5}, Lcom/brochos/jstream/streamer/n;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_1

    .line 571
    :cond_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/brochos/jstream/e;->a(J)V

    goto :goto_0

    .line 579
    :pswitch_1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z

    move-result v0

    if-nez v0, :cond_0

    .line 580
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V

    goto :goto_0

    .line 553
    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public a(Lcom/brochos/jstream/Station;)V
    .locals 1

    .prologue
    .line 666
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 667
    invoke-direct {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->c(Lcom/brochos/jstream/Station;)V

    .line 672
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;

    .line 673
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 55
    check-cast p1, Lcom/brochos/jstream/Station;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->a(Lcom/brochos/jstream/Station;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 539
    invoke-static {p1}, Lcom/brochos/jstream/ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 540
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 541
    :cond_0
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v1, v0}, Lcom/brochos/jstream/e;->a(Ljava/lang/String;)V

    .line 542
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    .line 543
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->l()V

    .line 545
    :cond_1
    return-void
.end method

.method public a(Z)V
    .locals 2

    .prologue
    .line 520
    if-eqz p1, :cond_0

    .line 521
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002b

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 526
    :goto_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->d(Ljava/lang/String;)V

    .line 527
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    .line 528
    return-void

    .line 524
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002e

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    goto :goto_0
.end method

.method public a(ZZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const v1, 0x3dcccccd    # 0.1f

    const/4 v2, 0x1

    .line 618
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 619
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-eqz v0, :cond_0

    .line 620
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0, v1, v1}, Lcom/brochos/jstream/streamer/h;->a(FF)V

    .line 621
    iput-boolean v2, p0, Lcom/brochos/jstream/streamer/Streamer;->v:Z

    .line 641
    :cond_0
    :goto_0
    return-void

    .line 624
    :cond_1
    if-eqz p1, :cond_3

    .line 625
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;

    const-string v1, "resumeCall"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 626
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 627
    iput-boolean v2, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z

    .line 628
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z

    .line 630
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002c

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 631
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    goto :goto_0

    .line 635
    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v0, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    goto :goto_0

    .line 639
    :cond_3
    invoke-direct {p0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V

    goto :goto_0
.end method

.method public b()V
    .locals 2

    .prologue
    .line 397
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002e

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 398
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->d(Ljava/lang/String;)V

    .line 399
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    .line 400
    return-void
.end method

.method public b(II)V
    .locals 2

    .prologue
    .line 506
    packed-switch p1, :pswitch_data_0

    .line 516
    :goto_0
    return-void

    .line 508
    :pswitch_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002b

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 509
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    goto :goto_0

    .line 512
    :pswitch_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f07002e

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 513
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    goto :goto_0

    .line 506
    :pswitch_data_0
    .packed-switch 0x2bd
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public c()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 743
    :try_start_0
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->j:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 744
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 750
    :cond_0
    :goto_0
    return v0

    .line 746
    :catch_0
    move-exception v1

    .line 749
    const-string v1, "iO got UnsupportedOperationException! 9284"

    invoke-static {p0, v1}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public d()Z
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 892
    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->j:Landroid/net/ConnectivityManager;

    invoke-virtual {v2}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    .line 893
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-nez v3, :cond_1

    .line 896
    :cond_0
    :goto_0
    return v0

    .line 894
    :cond_1
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    .line 896
    if-eq v2, v1, :cond_2

    const/16 v3, 0x9

    if-ne v2, v3, :cond_0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 903
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 161
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 163
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;)V

    .line 165
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/JStreamApp;

    .line 166
    iget-object v1, v0, Lcom/brochos/jstream/JStreamApp;->b:Lcom/brochos/jstream/e;

    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    .line 168
    iget-object v0, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->q:Lcom/brochos/jstream/b;

    .line 170
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->h:Landroid/app/NotificationManager;

    .line 171
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->i:Landroid/media/AudioManager;

    .line 172
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->j:Landroid/net/ConnectivityManager;

    .line 174
    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const-string v1, "JStream"

    invoke-virtual {v0, v4, v1}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    .line 176
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;

    .line 181
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 182
    const-string v1, "com.shomer.jstream.ping"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 183
    const-string v1, "com.shomer.jstream.streamer"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->w:Landroid/content/BroadcastReceiver;
    const-string v2, "com.shomer.jstream.PRIVATE_PLAYBACK"
    const/4 v3, 0x0
    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V
    .line 184
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 185
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 186
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->w:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/brochos/jstream/streamer/Streamer;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 188
    invoke-virtual {p0, v4}, Lcom/brochos/jstream/streamer/Streamer;->stopForeground(Z)V

    .line 190
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 191
    new-instance v0, Lcom/brochos/jstream/a;

    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/brochos/jstream/a;-><init>(Landroid/content/Context;Lcom/brochos/jstream/d;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->m:Lcom/brochos/jstream/a;

    .line 194
    :cond_0
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->n:Landroid/telephony/TelephonyManager;

    .line 195
    new-instance v0, Lcom/brochos/jstream/streamer/m;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/streamer/m;-><init>(Lcom/brochos/jstream/streamer/Streamer;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->o:Landroid/telephony/PhoneStateListener;

    .line 209
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->n:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->o:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 215
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->d:Lcom/brochos/jstream/f/h;

    invoke-virtual {v0, p0, v1}, Lcom/brochos/jstream/e;->a(Landroid/content/Context;Lcom/brochos/jstream/f/h;)Landroid/support/v4/media/session/MediaSessionCompat;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 217
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 218
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 219
    const/16 v2, 0x63

    const/high16 v3, 0x8000000

    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 220
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Landroid/app/PendingIntent;)V

    .line 222
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 223
    invoke-static {v0, v4, v4, v4}, Lcom/brochos/jstream/f/f;->a(Landroid/os/Bundle;ZZZ)V

    .line 224
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Landroid/os/Bundle;)V

    .line 225
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 230
    iput-boolean v3, p0, Lcom/brochos/jstream/streamer/Streamer;->b:Z

    .line 232
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;

    if-eqz v0, :cond_0

    .line 233
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->j()V

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->w:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 238
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z

    .line 243
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, v2}, Lcom/brochos/jstream/e;->a(Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    invoke-virtual {v0, v3}, Lcom/brochos/jstream/e;->a(I)V

    .line 245
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    const v1, 0x7f070030

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/e;->c(I)V

    .line 248
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->l()V

    .line 249
    invoke-direct {p0, v2}, Lcom/brochos/jstream/streamer/Streamer;->d(Ljava/lang/String;)V

    .line 250
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V

    .line 252
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->k:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    .line 255
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_3

    .line 256
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->m:Lcom/brochos/jstream/a;

    invoke-virtual {v0}, Lcom/brochos/jstream/a;->c()V

    .line 259
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->r:Landroid/support/v4/media/session/MediaSessionCompat;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->d:Lcom/brochos/jstream/f/h;

    invoke-virtual {v0, v1, v2}, Lcom/brochos/jstream/e;->a(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/brochos/jstream/f/h;)V

    .line 261
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/streamer/n;->removeMessages(I)V

    .line 265
    invoke-virtual {p0, v3}, Lcom/brochos/jstream/streamer/Streamer;->stopForeground(Z)V

    .line 267
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->n:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->o:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 271
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 272
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .prologue
    .line 278
    if-eqz p1, :cond_0

    .line 279
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 280
    const-string v1, "com.shomer.jstream.streamer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 281
    invoke-direct {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->a(Landroid/content/Intent;)V

    .line 285
    :cond_0
    const/4 v0, 0x2

    return v0
.end method

.method private shomerWifiAllowed()Z
    .locals 3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;
    const-string v1, "onlyWifi"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :allowed
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->d()Z
    move-result v0
    return v0
    :allowed
    const/4 v0, 0x1
    return v0
.end method

.method private shomerReleaseAttempt()Z
    .locals 4
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    const/4 v1, 0x0
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    if-eqz v0, :engine
    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :engine
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    if-eqz v0, :done
    :try_start_release
    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->d()V
    :try_end_release
    .catch Ljava/lang/RuntimeException; {:try_start_release .. :try_end_release} :catch_release
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    :done
    const/4 v0, 0x1
    return v0
    :catch_release
    move-exception v0
    const-string v2, "JStreamPlayback"
    const-string v3, "Previous engine release failed"
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0x0
    return v0
.end method

.method public shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    .locals 3
    const/4 v0, 0x0
    if-eqz p1, :done
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    if-ne v1, p1, :done
    iget-boolean v1, p0, Lcom/brochos/jstream/streamer/Streamer;->b:Z
    if-nez v1, :done
    iget-boolean v1, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    if-nez v1, :done
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v1
    if-eqz v1, :done
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;
    invoke-virtual {v1}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;
    move-result-object v1
    iget-object v2, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->station:Lcom/brochos/jstream/Station;
    if-ne v1, v2, :done
    const/4 v0, 0x1
    :done
    return v0
.end method

.method public shomerReady(Lcom/brochos/jstream/streamer/ShomerAttempt;)V
    .locals 2
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v0
    if-eqz v0, :done
    iget-boolean v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->ready:Z
    if-nez v0, :done
    const/4 v0, 0x1
    iput-boolean v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->ready:Z
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    const-string v0, "JStreamPlayback"
    const-string v1, "Selected station engine ready"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :done
    return-void
.end method

.method private shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    .locals 4
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    move-result v0
    if-nez v0, :released_before_start
    const/16 v0, 0x5355
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    return-void
    :released_before_start
    if-eqz p1, :done
    iput p2, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerEngine:I
    new-instance v0, Lcom/brochos/jstream/streamer/ShomerAttempt;
    invoke-direct {v0, p0, p1, p2}, Lcom/brochos/jstream/streamer/ShomerAttempt;-><init>(Lcom/brochos/jstream/streamer/Streamer;Lcom/brochos/jstream/Station;I)V
    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    :try_start_engine
    invoke-static {p2, p0, v0}, Lcom/brochos/jstream/streamer/g;->a(ILandroid/content/Context;Lcom/brochos/jstream/streamer/i;)Lcom/brochos/jstream/streamer/h;
    move-result-object v1
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    if-eqz v1, :failed
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    const-wide/16 v2, 0x61a8
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    invoke-interface {v1, p1}, Lcom/brochos/jstream/streamer/h;->a(Lcom/brochos/jstream/Station;)V
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v2
    if-eqz v2, :try_end_engine
    iget-boolean v2, p0, Lcom/brochos/jstream/streamer/Streamer;->v:Z
    if-eqz v2, :try_end_engine
    const v2, 0x3dcccccd
    invoke-interface {v1, v2, v2}, Lcom/brochos/jstream/streamer/h;->a(FF)V
    :try_end_engine
    .catch Ljava/lang/RuntimeException; {:try_start_engine .. :try_end_engine} :catch_engine
    :done
    return-void
    :catch_engine
    move-exception v1
    :failed
    const/4 v1, 0x1
    const/16 v2, 0x265
    invoke-virtual {p0, v0, v1, v2}, Lcom/brochos/jstream/streamer/Streamer;->shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V
    return-void
.end method

.method public shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V
    .locals 4
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v0
    if-eqz v0, :done
    # Type1 direct is terminal; a rejection/TLS/unsafe redirect never retries.
    iget v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->engine:I
    const/4 v1, 0x1
    if-eq v0, v1, :terminal
    const/16 v0, 0x5348
    if-eq p2, v0, :terminal
    const/16 v0, 0x534d
    if-eq p2, v0, :terminal
    const/16 v0, 0x5354
    if-eq p2, v0, :terminal
    const/16 v0, 0x5350
    if-eq p2, v0, :terminal
    const/16 v0, 0x5344
    if-eq p2, v0, :terminal
    const/16 v0, 0x5353
    if-eq p2, v0, :terminal
    const/16 v0, 0x5357
    if-eq p2, v0, :terminal
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerWifiAllowed()Z
    move-result v0
    if-eqz v0, :terminal
    iget-object v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->station:Lcom/brochos/jstream/Station;
    invoke-virtual {v0}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v2
    const-string v3, "http"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :allowed
    const-string v3, "https"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :terminal
    :allowed
    invoke-virtual {v1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;
    move-result-object v2
    if-nez v2, :terminal
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :terminal
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;
    const v2, 0x7f07002f
    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->c(I)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->b(I)V
    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->a(Ljava/lang/String;)V
    const-string v1, "JStreamPlayback"
    const-string v2, "Fallback: direct native player for selected station"
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v1, 0x1
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V
    :done
    return-void
    :terminal
    invoke-virtual {p0, p2, p3}, Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    return-void
.end method

.method private shomerLookupActive(Lcom/brochos/jstream/streamer/ShomerLookup;)Z
    .locals 2
    const/4 v0,0x0
    if-eqz p1,:done
    iget-object v1,p0,Lcom/brochos/jstream/streamer/Streamer;->shomerLookup:Lcom/brochos/jstream/streamer/ShomerLookup;
    if-ne p1,v1,:done
    iget-boolean v1,p0,Lcom/brochos/jstream/streamer/Streamer;->b:Z
    if-nez v1,:done
    invoke-direct {p0},Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v0
    :done
    return v0
.end method

.method public shomerLookupResult(Lcom/brochos/jstream/streamer/ShomerLookup;Lcom/brochos/jstream/Station;)V
    .locals 2
    invoke-direct {p0,p1},Lcom/brochos/jstream/streamer/Streamer;->shomerLookupActive(Lcom/brochos/jstream/streamer/ShomerLookup;)Z
    move-result v0
    if-eqz v0,:done
    invoke-direct {p0},Lcom/brochos/jstream/streamer/Streamer;->j()V
    if-eqz p2,:missing
    invoke-direct {p0,p2},Lcom/brochos/jstream/streamer/Streamer;->c(Lcom/brochos/jstream/Station;)V
    return-void
    :missing
    const/16 v0,0x534c
    const/4 v1,0x0
    invoke-virtual {p0,v0,v1},Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    :done
    return-void
.end method

.method public shomerLookupTimedOut(Lcom/brochos/jstream/streamer/ShomerLookup;)V
    .locals 2
    invoke-direct {p0,p1},Lcom/brochos/jstream/streamer/Streamer;->shomerLookupActive(Lcom/brochos/jstream/streamer/ShomerLookup;)Z
    move-result v0
    if-eqz v0,:done
    invoke-direct {p0},Lcom/brochos/jstream/streamer/Streamer;->j()V
    const/16 v0,0x5356
    const/4 v1,0x0
    invoke-virtual {p0,v0,v1},Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    :done
    return-void
.end method
