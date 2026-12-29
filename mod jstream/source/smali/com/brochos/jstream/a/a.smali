.class public Lcom/brochos/jstream/a/a;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# instance fields
.field public a:Lcom/brochos/jstream/activity/HomeActivity;


# direct methods
.method public constructor <init>(Lcom/brochos/jstream/activity/HomeActivity;)V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/brochos/jstream/a/a;->a:Lcom/brochos/jstream/activity/HomeActivity;

    .line 40
    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Lcom/brochos/jstream/activity/h;
    .locals 6

    .prologue
    const/16 v3, 0x1388

    const/16 v5, 0xc8

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 46
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 47
    invoke-static {v0, v3}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 48
    invoke-static {v0, v3}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 49
    invoke-static {v0, v1}, Lorg/apache/http/client/params/HttpClientParams;->setRedirecting(Lorg/apache/http/params/HttpParams;Z)V

    .line 50
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 53
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "http://jstream.brochos.com/adver?app=jstream&sdk="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "&v="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v4, p1, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    array-length v3, p1

    const/4 v4, 0x2

    if-lt v3, v4, :cond_0

    const/4 v3, 0x1

    aget-object v3, p1, v3

    if-eqz v3, :cond_0

    const-string v3, "&c="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v4, p1, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    :cond_0
    new-instance v3, Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 57
    const-string v0, "X-ANDROID-CPU"

    sget-object v4, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "X-ANDROID-FINGERPRINT"

    sget-object v4, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-interface {v1, v3}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 60
    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v1

    if-ne v1, v5, :cond_3

    .line 62
    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    move-result-object v0

    .line 64
    :try_start_1
    new-instance v1, Lorg/json/JSONTokener;

    invoke-direct {v1, v0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 65
    const-string v1, "status"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v5, :cond_2

    .line 66
    const-string v1, "text"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 68
    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 69
    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    .line 71
    :goto_0
    new-instance v1, Lcom/brochos/jstream/activity/h;

    invoke-direct {v1, v3, v4}, Lcom/brochos/jstream/activity/h;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v3, "pic"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 74
    const-string v3, "pic"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/brochos/jstream/f/b;->a(Ljava/lang/String;I)[B

    move-result-object v0

    .line 75
    const/4 v3, 0x0

    array-length v4, v0

    invoke-static {v0, v3, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 76
    if-eqz v0, :cond_1

    iput-object v0, v1, Lcom/brochos/jstream/activity/h;->d:Landroid/graphics/Bitmap;

    :cond_1
    move-object v0, v1

    .line 95
    :goto_1
    return-object v0

    .line 81
    :cond_2
    new-instance v0, Lcom/brochos/jstream/activity/h;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/brochos/jstream/activity/h;-><init>(Z)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    .line 82
    :catch_0
    move-exception v0

    move-object v0, v2

    .line 84
    goto :goto_1

    .line 85
    :catch_1
    move-exception v0

    move-object v0, v2

    .line 87
    goto :goto_1

    .line 91
    :catch_2
    move-exception v0

    move-object v0, v2

    .line 93
    goto :goto_1

    :cond_3
    move-object v0, v2

    .line 95
    goto :goto_1

    :cond_4
    move-object v3, v2

    goto :goto_0
.end method

.method protected a(Lcom/brochos/jstream/activity/h;)V
    .locals 2

    .prologue
    .line 100
    iget-object v0, p0, Lcom/brochos/jstream/a/a;->a:Lcom/brochos/jstream/activity/HomeActivity;

    if-eqz v0, :cond_0

    if-nez p1, :cond_1

    .line 107
    :cond_0
    :goto_0
    return-void

    .line 101
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/a/a;->a:Lcom/brochos/jstream/activity/HomeActivity;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/brochos/jstream/activity/HomeActivity;->j:Lcom/brochos/jstream/a/a;

    .line 103
    if-eqz p1, :cond_0

    .line 105
    iget-object v0, p0, Lcom/brochos/jstream/a/a;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-virtual {v0, p1}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/activity/h;)V

    goto :goto_0
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 31
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/a/a;->a([Ljava/lang/String;)Lcom/brochos/jstream/activity/h;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 31
    check-cast p1, Lcom/brochos/jstream/activity/h;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/a/a;->a(Lcom/brochos/jstream/activity/h;)V

    return-void
.end method
