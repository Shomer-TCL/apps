.class Lcom/brochos/jstream/streamer/l;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/brochos/jstream/streamer/Streamer;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/streamer/Streamer;)V
    .locals 0

    .prologue
    .line 117
    iput-object p1, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 122
    if-nez p2, :cond_1

    .line 154
    :cond_0
    :goto_0
    return-void

    .line 123
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 124
    if-eqz v0, :cond_0

    .line 125
    const-string v1, "com.shomer.jstream.ping"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 126
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-static {v0}, Lcom/brochos/jstream/streamer/Streamer;->a(Lcom/brochos/jstream/streamer/Streamer;)V

    goto :goto_0

    .line 128
    :cond_2
    const-string v1, "com.shomer.jstream.streamer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    # Station selection is accepted only by explicit non-exported service;
    # custom broadcasts can toggle/stop the current selection, never replace it.
    const-string v0, "station"
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_0
    const-string v0, "stationId"
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_0
    .line 129
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-static {v0, p2}, Lcom/brochos/jstream/streamer/Streamer;->a(Lcom/brochos/jstream/streamer/Streamer;Landroid/content/Intent;)V

    goto :goto_0

    .line 131
    :cond_3
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 136
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-static {v0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(Lcom/brochos/jstream/streamer/Streamer;ZLjava/lang/String;)V

    goto :goto_0

    .line 138
    :cond_4
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-static {v0}, Lcom/brochos/jstream/streamer/Streamer;->b(Lcom/brochos/jstream/streamer/Streamer;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "onlyWifi"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 142
    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/Streamer;->d()Z

    move-result v0

    .line 144
    if-nez v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-static {v0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->a(Lcom/brochos/jstream/streamer/Streamer;ZLjava/lang/String;)V

    .line 150
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/Streamer;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f070032

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
