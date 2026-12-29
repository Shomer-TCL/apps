.class Landroid/support/v4/media/session/af;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/media/RemoteControlClient$OnPlaybackPositionUpdateListener;


# instance fields
.field protected final a:Landroid/support/v4/media/session/ad;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/session/ad;)V
    .locals 0

    .prologue
    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Landroid/support/v4/media/session/af;->a:Landroid/support/v4/media/session/ad;

    .line 114
    return-void
.end method


# virtual methods
.method public onPlaybackPositionUpdate(J)V
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Landroid/support/v4/media/session/af;->a:Landroid/support/v4/media/session/ad;

    invoke-interface {v0, p1, p2}, Landroid/support/v4/media/session/ad;->a(J)V

    .line 119
    return-void
.end method
