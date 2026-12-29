.class public Lcom/brochos/jstream/e/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:I

.field private b:Ljava/lang/String;

.field private c:I

.field private d:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-static {p1}, Lcom/brochos/jstream/e/a;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/brochos/jstream/e/a;->a:I

    .line 22
    iput-object p2, p0, Lcom/brochos/jstream/e/a;->b:Ljava/lang/String;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/e/a;->d:Ljava/util/HashMap;

    .line 24
    invoke-static {p3}, Lcom/brochos/jstream/e/a;->a(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/brochos/jstream/e/a;->c:I

    .line 25
    return-void
.end method

.method public static a(Ljava/lang/String;)I
    .locals 1

    .prologue
    .line 162
    const-string v0, "RTSP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    const/4 v0, 0x2

    .line 165
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private static b(Ljava/lang/String;)I
    .locals 1

    .prologue
    .line 78
    const-string v0, "GET"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    const/4 v0, 0x1

    .line 111
    :goto_0
    return v0

    .line 80
    :cond_0
    const-string v0, "POST"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 81
    const/4 v0, 0x2

    goto :goto_0

    .line 82
    :cond_1
    const-string v0, "PUT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 83
    const/4 v0, 0x3

    goto :goto_0

    .line 84
    :cond_2
    const-string v0, "HEAD"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 85
    const/4 v0, 0x4

    goto :goto_0

    .line 86
    :cond_3
    const-string v0, "DELETE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 87
    const/4 v0, 0x5

    goto :goto_0

    .line 88
    :cond_4
    const-string v0, "TRACE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 89
    const/4 v0, 0x6

    goto :goto_0

    .line 90
    :cond_5
    const-string v0, "OPTIONS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 91
    const/4 v0, 0x7

    goto :goto_0

    .line 92
    :cond_6
    const-string v0, "ANNOUNCE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 93
    const/16 v0, 0xb

    goto :goto_0

    .line 94
    :cond_7
    const-string v0, "SETUP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 95
    const/16 v0, 0xc

    goto :goto_0

    .line 96
    :cond_8
    const-string v0, "RECORD"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 97
    const/16 v0, 0xd

    goto :goto_0

    .line 98
    :cond_9
    const-string v0, "GET_PARAMETER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 99
    const/16 v0, 0xe

    goto :goto_0

    .line 100
    :cond_a
    const-string v0, "SET_PARAMETER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 101
    const/16 v0, 0xf

    goto :goto_0

    .line 102
    :cond_b
    const-string v0, "TEARDOWN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 103
    const/16 v0, 0x10

    goto :goto_0

    .line 104
    :cond_c
    const-string v0, "FLUSH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 105
    const/16 v0, 0x12

    goto/16 :goto_0

    .line 106
    :cond_d
    const-string v0, "CONNECT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 107
    const/16 v0, 0x8

    goto/16 :goto_0

    .line 108
    :cond_e
    const-string v0, "PATCH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 109
    const/16 v0, 0x9

    goto/16 :goto_0

    .line 111
    :cond_f
    const/4 v0, 0x0

    goto/16 :goto_0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/brochos/jstream/e/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/brochos/jstream/e/a;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    return-void
.end method

.method public b()Ljava/util/HashMap;
    .locals 1

    .prologue
    .line 49
    iget-object v0, p0, Lcom/brochos/jstream/e/a;->d:Ljava/util/HashMap;

    return-object v0
.end method
