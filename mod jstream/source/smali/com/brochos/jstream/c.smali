.class Lcom/brochos/jstream/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/net/URLStreamHandlerFactory;


# instance fields
.field final synthetic a:Lcom/brochos/jstream/JStreamApp;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/JStreamApp;)V
    .locals 0

    .prologue
    .line 21
    iput-object p1, p0, Lcom/brochos/jstream/c;->a:Lcom/brochos/jstream/JStreamApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createURLStreamHandler(Ljava/lang/String;)Ljava/net/URLStreamHandler;
    .locals 1

    .prologue
    .line 25
    const-string v0, "icy"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 26
    new-instance v0, Lcom/brochos/jstream/streamer/e;

    invoke-direct {v0}, Lcom/brochos/jstream/streamer/e;-><init>()V

    .line 28
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
