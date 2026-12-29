.class public Lcom/brochos/jstream/streamer/e;
.super Ljava/net/URLStreamHandler;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/net/URLStreamHandler;-><init>()V

    return-void
.end method


# virtual methods
.method protected getDefaultPort()I
    .locals 1

    .prologue
    .line 18
    const/16 v0, 0x50

    return v0
.end method

.method protected openConnection(Ljava/net/URL;)Ljava/net/URLConnection;
    .locals 1

    .prologue
    .line 23
    new-instance v0, Lcom/brochos/jstream/streamer/d;

    invoke-direct {v0, p1}, Lcom/brochos/jstream/streamer/d;-><init>(Ljava/net/URL;)V

    return-object v0
.end method
