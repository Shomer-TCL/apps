.class Lcom/brochos/jstream/e/g;
.super Lorg/apache/http/impl/conn/DefaultClientConnectionOperator;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/brochos/jstream/e/b;


# direct methods
.method public constructor <init>(Lcom/brochos/jstream/e/b;Lorg/apache/http/conn/scheme/SchemeRegistry;)V
    .locals 0

    .prologue
    .line 450
    iput-object p1, p0, Lcom/brochos/jstream/e/g;->a:Lcom/brochos/jstream/e/b;

    .line 451
    invoke-direct {p0, p2}, Lorg/apache/http/impl/conn/DefaultClientConnectionOperator;-><init>(Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    .line 452
    return-void
.end method


# virtual methods
.method public createConnection()Lorg/apache/http/conn/OperatedClientConnection;
    .locals 2

    .prologue
    .line 456
    new-instance v0, Lcom/brochos/jstream/e/f;

    iget-object v1, p0, Lcom/brochos/jstream/e/g;->a:Lcom/brochos/jstream/e/b;

    invoke-direct {v0, v1}, Lcom/brochos/jstream/e/f;-><init>(Lcom/brochos/jstream/e/b;)V

    return-object v0
.end method
