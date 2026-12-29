.class public Lcom/brochos/jstream/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Landroid/support/v4/media/session/MediaSessionCompat;

.field private final b:Lcom/brochos/jstream/f/g;

.field private c:I

.field private d:Lcom/brochos/jstream/Station;

.field private e:I

.field private f:Ljava/lang/String;

.field private g:I

.field private h:J

.field private i:Lcom/brochos/jstream/g;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/brochos/jstream/f/g;

    invoke-direct {v0}, Lcom/brochos/jstream/f/g;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/e;->b:Lcom/brochos/jstream/f/g;

    .line 84
    const/4 v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/e;->c:I

    .line 86
    const v0, 0x7f070030

    iput v0, p0, Lcom/brochos/jstream/e;->e:I

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/brochos/jstream/f/h;)Landroid/support/v4/media/session/MediaSessionCompat;
    .locals 5

    .prologue
    .line 32
    iget-object v0, p0, Lcom/brochos/jstream/e;->b:Lcom/brochos/jstream/f/g;

    invoke-virtual {v0, p2}, Lcom/brochos/jstream/f/g;->a(Lcom/brochos/jstream/f/h;)V

    .line 33
    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/brochos/jstream/ButtonReceiver;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 35
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 36
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 37
    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {p1, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 39
    new-instance v2, Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "JStream"

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/ComponentName;Landroid/app/PendingIntent;)V

    iput-object v2, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 40
    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v1, Lcom/brochos/jstream/streamer/o;

    invoke-direct {v1, p1}, Lcom/brochos/jstream/streamer/o;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->a(Landroid/support/v4/media/session/n;)V

    .line 41
    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->a(I)V

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    return-object v0
.end method

.method public a()V
    .locals 1

    .prologue
    .line 98
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/e;->i:Lcom/brochos/jstream/g;

    .line 99
    return-void
.end method

.method public a(I)V
    .locals 0

    .prologue
    .line 111
    iput p1, p0, Lcom/brochos/jstream/e;->c:I

    .line 112
    return-void
.end method

.method public a(J)V
    .locals 1

    .prologue
    .line 149
    iput-wide p1, p0, Lcom/brochos/jstream/e;->h:J

    .line 150
    invoke-virtual {p0}, Lcom/brochos/jstream/e;->b()V

    .line 151
    return-void
.end method

.method public a(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/brochos/jstream/f/h;)V
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    if-ne v0, p1, :cond_1

    .line 49
    iget-object v0, p0, Lcom/brochos/jstream/e;->b:Lcom/brochos/jstream/f/g;

    invoke-virtual {v0, p2}, Lcom/brochos/jstream/f/g;->b(Lcom/brochos/jstream/f/h;)V

    .line 50
    iget-object v0, p0, Lcom/brochos/jstream/e;->b:Lcom/brochos/jstream/f/g;

    invoke-virtual {v0}, Lcom/brochos/jstream/f/g;->a()Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    iget-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->b()V

    .line 53
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/e;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 67
    :cond_0
    :goto_0
    return-void

    .line 59
    :cond_1
    if-eqz p1, :cond_0

    .line 61
    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaSessionCompat;->b()V

    goto :goto_0
.end method

.method public a(Lcom/brochos/jstream/Station;)V
    .locals 0

    .prologue
    .line 125
    iput-object p1, p0, Lcom/brochos/jstream/e;->d:Lcom/brochos/jstream/Station;

    .line 126
    return-void
.end method

.method public a(Lcom/brochos/jstream/g;)V
    .locals 0

    .prologue
    .line 95
    iput-object p1, p0, Lcom/brochos/jstream/e;->i:Lcom/brochos/jstream/g;

    .line 96
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 145
    iput-object p1, p0, Lcom/brochos/jstream/e;->f:Ljava/lang/String;

    .line 146
    return-void
.end method

.method public b()V
    .locals 1

    .prologue
    .line 101
    iget-object v0, p0, Lcom/brochos/jstream/e;->i:Lcom/brochos/jstream/g;

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/brochos/jstream/e;->i:Lcom/brochos/jstream/g;

    invoke-interface {v0}, Lcom/brochos/jstream/g;->b_()V

    .line 104
    :cond_0
    return-void
.end method

.method public b(I)V
    .locals 0

    .prologue
    .line 118
    iput p1, p0, Lcom/brochos/jstream/e;->g:I

    .line 119
    return-void
.end method

.method public c()I
    .locals 1

    .prologue
    .line 107
    iget v0, p0, Lcom/brochos/jstream/e;->c:I

    return v0
.end method

.method public c(I)V
    .locals 0

    .prologue
    .line 132
    iput p1, p0, Lcom/brochos/jstream/e;->e:I

    .line 133
    return-void
.end method

.method public d()I
    .locals 1

    .prologue
    .line 115
    iget v0, p0, Lcom/brochos/jstream/e;->g:I

    return v0
.end method

.method public e()Lcom/brochos/jstream/Station;
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/brochos/jstream/e;->d:Lcom/brochos/jstream/Station;

    return-object v0
.end method

.method public f()I
    .locals 1

    .prologue
    .line 129
    iget v0, p0, Lcom/brochos/jstream/e;->e:I

    return v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/brochos/jstream/e;->f:Ljava/lang/String;

    return-object v0
.end method

.method public h()J
    .locals 2

    .prologue
    .line 153
    iget-wide v0, p0, Lcom/brochos/jstream/e;->h:J

    return-wide v0
.end method
