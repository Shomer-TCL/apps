.class public Lcom/brochos/jstream/Widget1Provider;
.super Landroid/appwidget/AppWidgetProvider;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/widget/RemoteViews;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 62
    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f03002f

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 65
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 66
    invoke-static {p0, v5, v1, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 69
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/brochos/jstream/streamer/Streamer;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 70
    const-string v3, "com.shomer.jstream.streamer"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 71
    const-string v3, "command"

    const-string v4, "togglepause"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 72
    invoke-static {p0, v5, v2, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 76
    const v3, 0x7f0e0081

    invoke-virtual {v0, v3, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 78
    const v2, 0x7f0e0083

    invoke-virtual {v0, v2, v1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 80
    return-object v0
.end method

.method public static a(Landroid/content/Context;Lcom/brochos/jstream/e;)V
    .locals 7

    .prologue
    const v6, 0x7f0e0085

    const v5, 0x7f0e0081

    .line 18
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    .line 19
    new-instance v2, Landroid/content/ComponentName;

    const-class v0, Lcom/brochos/jstream/Widget1Provider;

    invoke-direct {v2, p0, v0}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 21
    invoke-virtual {v1, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_0

    .line 52
    :goto_0
    return-void

    .line 26
    :cond_0
    invoke-virtual {p1}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;

    move-result-object v0

    invoke-virtual {v0}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v0

    .line 28
    :goto_1
    invoke-static {p0}, Lcom/brochos/jstream/Widget1Provider;->a(Landroid/content/Context;)Landroid/widget/RemoteViews;

    move-result-object v3

    .line 30
    if-eqz v0, :cond_1

    .line 31
    const v4, 0x7f0e0084

    invoke-virtual {v3, v4, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 34
    :cond_1
    invoke-virtual {p1}, Lcom/brochos/jstream/e;->g()Ljava/lang/String;

    move-result-object v0

    .line 35
    if-nez v0, :cond_4

    .line 36
    const-string v0, ""

    invoke-virtual {v3, v6, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 42
    :goto_2
    invoke-virtual {p1}, Lcom/brochos/jstream/e;->c()I

    move-result v0

    .line 44
    const/4 v4, 0x1

    if-ne v0, v4, :cond_5

    .line 45
    const v0, 0x7f02005a

    invoke-virtual {v3, v5, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 51
    :cond_2
    :goto_3
    invoke-virtual {v1, v2, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    goto :goto_0

    .line 26
    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    .line 39
    :cond_4
    invoke-virtual {v3, v6, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    goto :goto_2

    .line 47
    :cond_5
    const/4 v4, 0x2

    if-ne v0, v4, :cond_2

    .line 48
    const v0, 0x7f02005e

    invoke-virtual {v3, v5, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    goto :goto_3
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 4

    .prologue
    .line 85
    array-length v1, p3

    .line 86
    invoke-static {p1}, Lcom/brochos/jstream/Widget1Provider;->a(Landroid/content/Context;)Landroid/widget/RemoteViews;

    move-result-object v2

    .line 89
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 90
    aget v3, p3, v0

    .line 93
    invoke-virtual {p2, v3, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    .line 89
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 97
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.shomer.jstream.ping"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.shomer.jstream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 98
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 99
    return-void
.end method
