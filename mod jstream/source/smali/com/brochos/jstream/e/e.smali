.class Lcom/brochos/jstream/e/e;
.super Lorg/apache/http/impl/conn/SingleClientConnManager;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/brochos/jstream/e/b;


# direct methods
.method private constructor <init>(Lcom/brochos/jstream/e/b;Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V
    .locals 0

    .prologue
    .line 461
    iput-object p1, p0, Lcom/brochos/jstream/e/e;->a:Lcom/brochos/jstream/e/b;

    .line 462
    invoke-direct {p0, p2, p3}, Lorg/apache/http/impl/conn/SingleClientConnManager;-><init>(Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    .line 463
    return-void
.end method

.method synthetic constructor <init>(Lcom/brochos/jstream/e/b;Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;Lcom/brochos/jstream/e/c;)V
    .locals 0

    .prologue
    .line 460
    invoke-direct {p0, p1, p2, p3}, Lcom/brochos/jstream/e/e;-><init>(Lcom/brochos/jstream/e/b;Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    return-void
.end method


# virtual methods
.method protected createConnectionOperator(Lorg/apache/http/conn/scheme/SchemeRegistry;)Lorg/apache/http/conn/ClientConnectionOperator;
    .locals 2

    .prologue
    .line 468
    new-instance v0, Lcom/brochos/jstream/e/g;

    iget-object v1, p0, Lcom/brochos/jstream/e/e;->a:Lcom/brochos/jstream/e/b;

    invoke-direct {v0, v1, p1}, Lcom/brochos/jstream/e/g;-><init>(Lcom/brochos/jstream/e/b;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    return-object v0
.end method
