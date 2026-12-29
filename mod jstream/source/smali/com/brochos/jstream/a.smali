.class public Lcom/brochos/jstream/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation


# instance fields
.field a:Landroid/media/AudioManager;

.field b:Lcom/brochos/jstream/d;

.field private c:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/brochos/jstream/d;)V
    .locals 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/brochos/jstream/a;->a:Landroid/media/AudioManager;

    .line 17
    iput-object p2, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    .line 18
    return-void
.end method


# virtual methods
.method public a()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 22
    iget-object v1, p0, Lcom/brochos/jstream/a;->a:Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {v1, p0, v2, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v1

    if-ne v0, v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 28
    iget-object v1, p0, Lcom/brochos/jstream/a;->a:Landroid/media/AudioManager;

    invoke-virtual {v1, p0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    move-result v1

    if-ne v0, v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c()V
    .locals 1

    .prologue
    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    .line 34
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/brochos/jstream/a;->c:Z

    .line 35
    return-void
.end method

.method public onAudioFocusChange(I)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 42
    iget-object v0, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    if-nez v0, :cond_2

    .line 43
    iget-boolean v0, p0, Lcom/brochos/jstream/a;->c:Z

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 v0, -0x2

    if-ne p1, v0, :cond_1

    .line 45
    :cond_0
    invoke-virtual {p0}, Lcom/brochos/jstream/a;->b()Z

    .line 64
    :cond_1
    :goto_0
    return-void

    .line 49
    :cond_2
    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 60
    :pswitch_1
    iget-object v0, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    invoke-interface {v0, v2, v2}, Lcom/brochos/jstream/d;->a(ZZ)V

    goto :goto_0

    .line 51
    :pswitch_2
    iget-object v0, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    invoke-interface {v0}, Lcom/brochos/jstream/d;->a()V

    goto :goto_0

    .line 54
    :pswitch_3
    iget-object v0, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    invoke-interface {v0, v1, v1}, Lcom/brochos/jstream/d;->a(ZZ)V

    goto :goto_0

    .line 57
    :pswitch_4
    iget-object v0, p0, Lcom/brochos/jstream/a;->b:Lcom/brochos/jstream/d;

    invoke-interface {v0, v2, v1}, Lcom/brochos/jstream/d;->a(ZZ)V

    goto :goto_0

    .line 49
    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
