.class Landroid/support/v4/media/session/an;
.super Landroid/support/v4/media/session/ak;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/support/v4/media/session/am;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1}, Landroid/support/v4/media/session/ak;-><init>(Landroid/support/v4/media/session/aj;)V

    .line 35
    return-void
.end method


# virtual methods
.method public onPlayFromUri(Landroid/net/Uri;Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Landroid/support/v4/media/session/an;->a:Landroid/support/v4/media/session/aj;

    check-cast v0, Landroid/support/v4/media/session/am;

    invoke-interface {v0, p1, p2}, Landroid/support/v4/media/session/am;->a(Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 40
    return-void
.end method
