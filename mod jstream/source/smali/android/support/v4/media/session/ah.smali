.class Landroid/support/v4/media/session/ah;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/media/RemoteControlClient$OnMetadataUpdateListener;


# instance fields
.field protected final a:Landroid/support/v4/media/session/ad;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/session/ad;)V
    .locals 0

    .prologue
    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Landroid/support/v4/media/session/ah;->a:Landroid/support/v4/media/session/ad;

    .line 91
    return-void
.end method


# virtual methods
.method public onMetadataUpdate(ILjava/lang/Object;)V
    .locals 1

    .prologue
    .line 95
    const v0, 0x10000001

    if-ne p1, v0, :cond_0

    instance-of v0, p2, Landroid/media/Rating;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Landroid/support/v4/media/session/ah;->a:Landroid/support/v4/media/session/ad;

    invoke-interface {v0, p2}, Landroid/support/v4/media/session/ad;->a(Ljava/lang/Object;)V

    .line 98
    :cond_0
    return-void
.end method
