.class Landroid/support/v4/media/session/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/media/session/h;


# instance fields
.field private a:Landroid/support/v4/media/session/MediaSessionCompat$Token;

.field private b:Landroid/support/v4/media/session/d;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V
    .locals 1

    .prologue
    .line 806
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 807
    iput-object p1, p0, Landroid/support/v4/media/session/k;->a:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    .line 808
    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaSessionCompat$Token;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    invoke-static {v0}, Landroid/support/v4/media/session/e;->a(Landroid/os/IBinder;)Landroid/support/v4/media/session/d;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v4/media/session/k;->b:Landroid/support/v4/media/session/d;

    .line 809
    return-void
.end method
