.class Landroid/support/v4/app/bs;
.super Landroid/support/v4/app/br;
.source "SourceFile"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 552
    invoke-direct {p0}, Landroid/support/v4/app/br;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v4/app/bl;Landroid/support/v4/app/bm;)Landroid/app/Notification;
    .locals 6

    .prologue
    .line 555
    iget-object v0, p1, Landroid/support/v4/app/bl;->B:Landroid/app/Notification;

    .line 556
    iget-object v1, p1, Landroid/support/v4/app/bl;->a:Landroid/content/Context;

    iget-object v2, p1, Landroid/support/v4/app/bl;->b:Ljava/lang/CharSequence;

    iget-object v3, p1, Landroid/support/v4/app/bl;->c:Ljava/lang/CharSequence;

    iget-object v4, p1, Landroid/support/v4/app/bl;->d:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 558
    iget-object v1, p1, Landroid/support/v4/app/bl;->a:Landroid/content/Context;

    iget-object v2, p1, Landroid/support/v4/app/bl;->b:Ljava/lang/CharSequence;

    iget-object v3, p1, Landroid/support/v4/app/bl;->c:Ljava/lang/CharSequence;

    iget-object v4, p1, Landroid/support/v4/app/bl;->d:Landroid/app/PendingIntent;

    iget-object v5, p1, Landroid/support/v4/app/bl;->e:Landroid/app/PendingIntent;

    invoke-static/range {v0 .. v5}, Landroid/support/v4/app/cf;->a(Landroid/app/Notification;Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroid/app/Notification;

    move-result-object v0

    .line 561
    iget v1, p1, Landroid/support/v4/app/bl;->j:I

    if-lez v1, :cond_0

    .line 562
    iget v1, v0, Landroid/app/Notification;->flags:I

    or-int/lit16 v1, v1, 0x80

    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 564
    :cond_0
    return-object v0
.end method
