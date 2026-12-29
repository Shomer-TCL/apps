.class Landroid/support/v4/media/session/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/media/session/q;


# instance fields
.field private final a:Ljava/lang/Object;

.field private final b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

.field private c:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 1957
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1958
    invoke-static {p1, p2}, Landroid/support/v4/media/session/ai;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    .line 1959
    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat$Token;

    iget-object v1, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v1}, Landroid/support/v4/media/session/ai;->c(Ljava/lang/Object;)Landroid/os/Parcelable;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat$Token;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/support/v4/media/session/r;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    .line 1960
    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 1

    .prologue
    .line 1975
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;I)V

    .line 1976
    return-void
.end method

.method public a(Landroid/app/PendingIntent;)V
    .locals 1

    .prologue
    .line 2028
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;Landroid/app/PendingIntent;)V

    .line 2029
    return-void
.end method

.method public a(Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 2065
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;Landroid/os/Bundle;)V

    .line 2066
    return-void
.end method

.method public a(Landroid/support/v4/media/MediaMetadataCompat;)V
    .locals 2

    .prologue
    .line 2022
    iget-object v1, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-static {v1, v0}, Landroid/support/v4/media/session/ai;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2024
    return-void

    .line 2022
    :cond_0
    invoke-virtual {p1}, Landroid/support/v4/media/MediaMetadataCompat;->c()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method public a(Landroid/support/v4/media/session/PlaybackStateCompat;)V
    .locals 2

    .prologue
    .line 2016
    iget-object v1, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-static {v1, v0}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2018
    return-void

    .line 2016
    :cond_0
    invoke-virtual {p1}, Landroid/support/v4/media/session/PlaybackStateCompat;->f()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method public a(Landroid/support/v4/media/session/n;Landroid/os/Handler;)V
    .locals 2

    .prologue
    .line 1969
    iget-object v1, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-static {v1, v0, p2}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;Ljava/lang/Object;Landroid/os/Handler;)V

    .line 1971
    return-void

    .line 1969
    :cond_0
    iget-object v0, p1, Landroid/support/v4/media/session/n;->a:Ljava/lang/Object;

    goto :goto_0
.end method

.method public a(Z)V
    .locals 1

    .prologue
    .line 1991
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;Z)V

    .line 1992
    return-void
.end method

.method public a()Z
    .locals 1

    .prologue
    .line 1996
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0}, Landroid/support/v4/media/session/ai;->a(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public b()V
    .locals 1

    .prologue
    .line 2006
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0}, Landroid/support/v4/media/session/ai;->b(Ljava/lang/Object;)V

    .line 2007
    return-void
.end method

.method public b(Landroid/app/PendingIntent;)V
    .locals 1

    .prologue
    .line 2033
    iput-object p1, p0, Landroid/support/v4/media/session/r;->c:Landroid/app/PendingIntent;

    .line 2034
    iget-object v0, p0, Landroid/support/v4/media/session/r;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroid/support/v4/media/session/ai;->b(Ljava/lang/Object;Landroid/app/PendingIntent;)V

    .line 2035
    return-void
.end method

.method public c()Landroid/support/v4/media/session/MediaSessionCompat$Token;
    .locals 1

    .prologue
    .line 2011
    iget-object v0, p0, Landroid/support/v4/media/session/r;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    return-object v0
.end method
