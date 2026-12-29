.class Landroid/support/v4/media/session/p;
.super Landroid/support/v4/media/session/o;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/media/session/am;


# instance fields
.field final synthetic b:Landroid/support/v4/media/session/n;


# direct methods
.method private constructor <init>(Landroid/support/v4/media/session/n;)V
    .locals 1

    .prologue
    .line 720
    iput-object p1, p0, Landroid/support/v4/media/session/p;->b:Landroid/support/v4/media/session/n;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/support/v4/media/session/o;-><init>(Landroid/support/v4/media/session/n;Landroid/support/v4/media/session/m;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v4/media/session/n;Landroid/support/v4/media/session/m;)V
    .locals 0

    .prologue
    .line 720
    invoke-direct {p0, p1}, Landroid/support/v4/media/session/p;-><init>(Landroid/support/v4/media/session/n;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/net/Uri;Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 724
    iget-object v0, p0, Landroid/support/v4/media/session/p;->b:Landroid/support/v4/media/session/n;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/media/session/n;->a(Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 725
    return-void
.end method
