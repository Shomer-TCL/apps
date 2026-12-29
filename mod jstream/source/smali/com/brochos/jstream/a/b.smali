.class public Lcom/brochos/jstream/a/b;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# instance fields
.field public a:Lcom/brochos/jstream/b;

.field public b:Lcom/brochos/jstream/a/c;


# direct methods
.method public constructor <init>(Lcom/brochos/jstream/a/c;Lcom/brochos/jstream/b;)V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/brochos/jstream/a/b;->b:Lcom/brochos/jstream/a/c;

    .line 19
    iput-object p2, p0, Lcom/brochos/jstream/a/b;->a:Lcom/brochos/jstream/b;

    .line 20
    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Lcom/brochos/jstream/Station;
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v5, 0x0

    .line 24
    aget-object v6, p1, v7

    .line 28
    iget-object v0, p0, Lcom/brochos/jstream/a/b;->a:Lcom/brochos/jstream/b;

    invoke-virtual {v0}, Lcom/brochos/jstream/b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 29
    const-string v1, "stations"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "_id"

    aput-object v3, v2, v7

    const-string v3, "name"

    aput-object v3, v2, v8

    const/4 v3, 0x2

    const-string v4, "kbps"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "url"

    aput-object v4, v2, v3

    const-string v3, "_id=?"

    new-array v4, v8, [Ljava/lang/String;

    aput-object v6, v4, v7

    move-object v6, v5

    move-object v7, v5

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 39
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 41
    new-instance v5, Lcom/brochos/jstream/Station;

    invoke-direct {v5, v0}, Lcom/brochos/jstream/Station;-><init>(Landroid/database/Cursor;)V

    .line 44
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 46
    return-object v5
.end method

.method protected a(Lcom/brochos/jstream/Station;)V
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/brochos/jstream/a/b;->b:Lcom/brochos/jstream/a/c;

    if-eqz v0, :cond_0

    # Null means no matching current station; ownership handles delivery.
    .line 53
    iget-object v0, p0, Lcom/brochos/jstream/a/b;->b:Lcom/brochos/jstream/a/c;

    invoke-interface {v0, p1}, Lcom/brochos/jstream/a/c;->a(Ljava/lang/Object;)V

    .line 55
    :cond_0
    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 12
    check-cast p1, [Ljava/lang/String;

    :try_lookup
    invoke-virtual {p0,p1},Lcom/brochos/jstream/a/b;->a([Ljava/lang/String;)Lcom/brochos/jstream/Station;
    move-result-object v0
    :try_lookup_end
    .catch Landroid/database/SQLException; {:try_lookup .. :try_lookup_end} :db_failure
    return-object v0
    :db_failure
    move-exception v0
    const/4 v0,0x0
    return-object v0
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 12
    check-cast p1, Lcom/brochos/jstream/Station;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/a/b;->a(Lcom/brochos/jstream/Station;)V

    return-void
.end method
