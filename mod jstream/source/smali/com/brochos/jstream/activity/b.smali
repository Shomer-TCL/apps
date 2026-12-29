.class Lcom/brochos/jstream/activity/b;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# instance fields
.field public a:Lcom/brochos/jstream/activity/FavsActivity;

.field private b:Lcom/brochos/jstream/b;


# direct methods
.method public constructor <init>(Lcom/brochos/jstream/activity/FavsActivity;Lcom/brochos/jstream/b;)V
    .locals 0

    .prologue
    .line 346
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 347
    iput-object p1, p0, Lcom/brochos/jstream/activity/b;->a:Lcom/brochos/jstream/activity/FavsActivity;

    .line 348
    iput-object p2, p0, Lcom/brochos/jstream/activity/b;->b:Lcom/brochos/jstream/b;

    .line 349
    return-void
.end method


# virtual methods
.method protected a([Lcom/brochos/jstream/Station;)V
    .locals 2

    .prologue
    .line 389
    iget-object v0, p0, Lcom/brochos/jstream/activity/b;->a:Lcom/brochos/jstream/activity/FavsActivity;

    if-eqz v0, :cond_0

    if-nez p1, :cond_1

    .line 396
    :cond_0
    :goto_0
    return-void

    .line 390
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/activity/b;->a:Lcom/brochos/jstream/activity/FavsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->a(Lcom/brochos/jstream/activity/FavsActivity;Lcom/brochos/jstream/activity/b;)Lcom/brochos/jstream/activity/b;

    .line 392
    if-eqz p1, :cond_0

    .line 393
    iget-object v0, p0, Lcom/brochos/jstream/activity/b;->a:Lcom/brochos/jstream/activity/FavsActivity;

    invoke-virtual {v0}, Lcom/brochos/jstream/activity/FavsActivity;->n()V

    .line 394
    iget-object v0, p0, Lcom/brochos/jstream/activity/b;->a:Lcom/brochos/jstream/activity/FavsActivity;

    invoke-virtual {v0, p1}, Lcom/brochos/jstream/activity/FavsActivity;->a([Lcom/brochos/jstream/Station;)V

    goto :goto_0
.end method

.method protected varargs a([Ljava/lang/Void;)[Lcom/brochos/jstream/Station;
    .locals 5

    .prologue
    const/4 v4, 0x6

    .line 356
    const-string v0, "fsid"

    .line 357
    const-string v0, "Select favs._id as fsid, favs.station, stations._id, stations.name, stations.kbps, stations.url from favs, stations where favs.station = stations._id"

    .line 370
    iget-object v0, p0, Lcom/brochos/jstream/activity/b;->b:Lcom/brochos/jstream/b;

    invoke-virtual {v0}, Lcom/brochos/jstream/b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 372
    const-string v1, "Select favs._id as fsid, favs.station, stations._id, stations.name, stations.kbps, stations.url from favs, stations where favs.station = stations._id"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 374
    new-array v1, v4, [Lcom/brochos/jstream/Station;

    .line 375
    :cond_0
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 376
    const-string v2, "fsid"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 377
    if-lez v2, :cond_0

    if-gt v2, v4, :cond_0

    .line 378
    new-instance v3, Lcom/brochos/jstream/Station;

    invoke-direct {v3, v0}, Lcom/brochos/jstream/Station;-><init>(Landroid/database/Cursor;)V

    .line 379
    add-int/lit8 v2, v2, -0x1

    aput-object v3, v1, v2

    goto :goto_0

    .line 382
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 384
    return-object v1
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 341
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/activity/b;->a([Ljava/lang/Void;)[Lcom/brochos/jstream/Station;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 341
    check-cast p1, [Lcom/brochos/jstream/Station;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/activity/b;->a([Lcom/brochos/jstream/Station;)V

    return-void
.end method
