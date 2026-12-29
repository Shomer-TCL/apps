.class Lcom/brochos/jstream/e/f;
.super Lorg/apache/http/impl/conn/DefaultClientConnection;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/brochos/jstream/e/b;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/e/b;)V
    .locals 0

    .prologue
    .line 439
    iput-object p1, p0, Lcom/brochos/jstream/e/f;->a:Lcom/brochos/jstream/e/b;

    invoke-direct {p0}, Lorg/apache/http/impl/conn/DefaultClientConnection;-><init>()V

    return-void
.end method


# virtual methods
.method protected createResponseParser(Lorg/apache/http/io/SessionInputBuffer;Lorg/apache/http/HttpResponseFactory;Lorg/apache/http/params/HttpParams;)Lorg/apache/http/io/HttpMessageParser;
    .locals 4

    .prologue
    .line 444
    new-instance v0, Lorg/apache/http/impl/conn/DefaultResponseParser;

    new-instance v1, Lcom/brochos/jstream/e/d;

    iget-object v2, p0, Lcom/brochos/jstream/e/f;->a:Lcom/brochos/jstream/e/b;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/brochos/jstream/e/d;-><init>(Lcom/brochos/jstream/e/b;Lcom/brochos/jstream/e/c;)V

    invoke-direct {v0, p1, v1, p2, p3}, Lorg/apache/http/impl/conn/DefaultResponseParser;-><init>(Lorg/apache/http/io/SessionInputBuffer;Lorg/apache/http/message/LineParser;Lorg/apache/http/HttpResponseFactory;Lorg/apache/http/params/HttpParams;)V

    return-object v0
.end method
