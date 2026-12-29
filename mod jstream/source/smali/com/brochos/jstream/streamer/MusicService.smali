.class public Lcom/brochos/jstream/streamer/MusicService;
.super Landroid/service/media/MediaBrowserService;
.source "SourceFile"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation


# instance fields
.field private final a:Lcom/brochos/jstream/f/h;

.field private b:Lcom/brochos/jstream/e;

.field private c:Lcom/brochos/jstream/f/i;

.field private d:Landroid/support/v4/media/session/MediaSessionCompat;

.field private e:Lcom/brochos/jstream/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0}, Landroid/service/media/MediaBrowserService;-><init>()V

    .line 37
    new-instance v0, Lcom/brochos/jstream/f/h;

    invoke-direct {v0}, Lcom/brochos/jstream/f/h;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/MusicService;->a:Lcom/brochos/jstream/f/h;

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 3

    .prologue
    .line 48
    invoke-super {p0}, Landroid/service/media/MediaBrowserService;->onCreate()V

    .line 50
    new-instance v0, Lcom/brochos/jstream/f/i;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/f/i;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/MusicService;->c:Lcom/brochos/jstream/f/i;

    .line 52
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/MusicService;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/JStreamApp;

    .line 53
    iget-object v1, v0, Lcom/brochos/jstream/JStreamApp;->b:Lcom/brochos/jstream/e;

    iput-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->b:Lcom/brochos/jstream/e;

    .line 54
    iget-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->b:Lcom/brochos/jstream/e;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/MusicService;->a:Lcom/brochos/jstream/f/h;

    invoke-virtual {v1, p0, v2}, Lcom/brochos/jstream/e;->a(Landroid/content/Context;Lcom/brochos/jstream/f/h;)Landroid/support/v4/media/session/MediaSessionCompat;

    move-result-object v1

    iput-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->d:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 55
    iget-object v0, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    iput-object v0, p0, Lcom/brochos/jstream/streamer/MusicService;->e:Lcom/brochos/jstream/b;

    .line 57
    iget-object v0, p0, Lcom/brochos/jstream/streamer/MusicService;->d:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->c()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat$Token;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/MusicService;->setSessionToken(Landroid/media/session/MediaSession$Token;)V

    .line 59
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    .line 69
    iget-object v0, p0, Lcom/brochos/jstream/streamer/MusicService;->b:Lcom/brochos/jstream/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->d:Landroid/support/v4/media/session/MediaSessionCompat;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/MusicService;->a:Lcom/brochos/jstream/f/h;

    invoke-virtual {v0, v1, v2}, Lcom/brochos/jstream/e;->a(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/brochos/jstream/f/h;)V

    .line 70
    invoke-super {p0}, Landroid/service/media/MediaBrowserService;->onDestroy()V

    .line 71
    return-void
.end method

.method public onGetRoot(Ljava/lang/String;ILandroid/os/Bundle;)Landroid/service/media/MediaBrowserService$BrowserRoot;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 78
    iget-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->c:Lcom/brochos/jstream/f/i;

    invoke-virtual {v1, p0, p1, p2}, Lcom/brochos/jstream/f/i;->a(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 87
    :goto_0
    return-object v0

    :cond_0
    new-instance v1, Landroid/service/media/MediaBrowserService$BrowserRoot;

    const-string v2, "__ROOT__"

    invoke-direct {v1, v2, v0}, Landroid/service/media/MediaBrowserService$BrowserRoot;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    move-object v0, v1

    goto :goto_0
.end method

.method public onLoadChildren(Ljava/lang/String;Landroid/service/media/MediaBrowserService$Result;)V
    .locals 5

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 94
    const-string v1, "__ROOT__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 95
    new-instance v1, Landroid/media/browse/MediaBrowser$MediaItem;

    new-instance v2, Landroid/media/MediaDescription$Builder;

    invoke-direct {v2}, Landroid/media/MediaDescription$Builder;-><init>()V

    const-string v3, "__FAV__"

    invoke-virtual {v2, v3}, Landroid/media/MediaDescription$Builder;->setMediaId(Ljava/lang/String;)Landroid/media/MediaDescription$Builder;

    move-result-object v2

    const v3, 0x7f07001b

    invoke-virtual {p0, v3}, Lcom/brochos/jstream/streamer/MusicService;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaDescription$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaDescription$Builder;->build()Landroid/media/MediaDescription;

    move-result-object v2

    invoke-direct {v1, v2, v4}, Landroid/media/browse/MediaBrowser$MediaItem;-><init>(Landroid/media/MediaDescription;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    new-instance v1, Landroid/media/browse/MediaBrowser$MediaItem;

    new-instance v2, Landroid/media/MediaDescription$Builder;

    invoke-direct {v2}, Landroid/media/MediaDescription$Builder;-><init>()V

    const-string v3, "__HQ__"

    invoke-virtual {v2, v3}, Landroid/media/MediaDescription$Builder;->setMediaId(Ljava/lang/String;)Landroid/media/MediaDescription$Builder;

    move-result-object v2

    const v3, 0x7f07001c

    invoke-virtual {p0, v3}, Lcom/brochos/jstream/streamer/MusicService;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaDescription$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaDescription$Builder;->build()Landroid/media/MediaDescription;

    move-result-object v2

    invoke-direct {v1, v2, v4}, Landroid/media/browse/MediaBrowser$MediaItem;-><init>(Landroid/media/MediaDescription;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    new-instance v1, Landroid/media/browse/MediaBrowser$MediaItem;

    new-instance v2, Landroid/media/MediaDescription$Builder;

    invoke-direct {v2}, Landroid/media/MediaDescription$Builder;-><init>()V

    const-string v3, "__RQ__"

    invoke-virtual {v2, v3}, Landroid/media/MediaDescription$Builder;->setMediaId(Ljava/lang/String;)Landroid/media/MediaDescription$Builder;

    move-result-object v2

    const v3, 0x7f07001d

    invoke-virtual {p0, v3}, Lcom/brochos/jstream/streamer/MusicService;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaDescription$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaDescription$Builder;->build()Landroid/media/MediaDescription;

    move-result-object v2

    invoke-direct {v1, v2, v4}, Landroid/media/browse/MediaBrowser$MediaItem;-><init>(Landroid/media/MediaDescription;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    invoke-virtual {p2, v0}, Landroid/service/media/MediaBrowserService$Result;->sendResult(Ljava/lang/Object;)V

    .line 144
    :goto_0
    return-void

    .line 123
    :cond_0
    const-string v1, "__FAV__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 124
    invoke-virtual {p2}, Landroid/service/media/MediaBrowserService$Result;->detach()V

    .line 125
    new-instance v0, Lcom/brochos/jstream/d/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->e:Lcom/brochos/jstream/b;

    invoke-direct {v0, v1, p2}, Lcom/brochos/jstream/d/e;-><init>(Lcom/brochos/jstream/b;Landroid/service/media/MediaBrowserService$Result;)V

    new-array v1, v4, [Ljava/lang/Integer;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/d/e;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 127
    :cond_1
    const-string v1, "__HQ__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 128
    invoke-virtual {p2}, Landroid/service/media/MediaBrowserService$Result;->detach()V

    .line 129
    new-instance v0, Lcom/brochos/jstream/d/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->e:Lcom/brochos/jstream/b;

    invoke-direct {v0, v1, p2}, Lcom/brochos/jstream/d/e;-><init>(Lcom/brochos/jstream/b;Landroid/service/media/MediaBrowserService$Result;)V

    new-array v1, v4, [Ljava/lang/Integer;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/d/e;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 131
    :cond_2
    const-string v1, "__RQ__"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 132
    invoke-virtual {p2}, Landroid/service/media/MediaBrowserService$Result;->detach()V

    .line 133
    new-instance v0, Lcom/brochos/jstream/d/e;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/MusicService;->e:Lcom/brochos/jstream/b;

    invoke-direct {v0, v1, p2}, Lcom/brochos/jstream/d/e;-><init>(Lcom/brochos/jstream/b;Landroid/service/media/MediaBrowserService$Result;)V

    new-array v1, v4, [Ljava/lang/Integer;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/d/e;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 137
    :cond_3
    invoke-virtual {p2, v0}, Landroid/service/media/MediaBrowserService$Result;->sendResult(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .prologue
    .line 63
    const/4 v0, 0x1

    return v0
.end method
