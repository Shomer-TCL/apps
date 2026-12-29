.class Lcom/brochos/jstream/activity/j;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# instance fields
.field public a:Lcom/brochos/jstream/activity/HomeActivity;

.field private b:Lcom/brochos/jstream/b;


# direct methods
.method public constructor <init>(Lcom/brochos/jstream/activity/HomeActivity;Lcom/brochos/jstream/b;)V
    .locals 0

    .prologue
    .line 612
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 613
    iput-object p1, p0, Lcom/brochos/jstream/activity/j;->a:Lcom/brochos/jstream/activity/HomeActivity;

    .line 614
    iput-object p2, p0, Lcom/brochos/jstream/activity/j;->b:Lcom/brochos/jstream/b;

    .line 615
    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Lcom/brochos/jstream/Station;
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v5, 0x0

    .line 621
    aget-object v6, p1, v7

    .line 622
    iget-object v0, p0, Lcom/brochos/jstream/activity/j;->b:Lcom/brochos/jstream/b;

    invoke-virtual {v0}, Lcom/brochos/jstream/b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 623
    const-string v1, "stations"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "name"

    aput-object v3, v2, v7

    const-string v3, "kbps"

    aput-object v3, v2, v8

    const/4 v3, 0x2

    const-string v4, "_id"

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

    .line 631
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 633
    new-instance v5, Lcom/brochos/jstream/Station;

    invoke-direct {v5, v0}, Lcom/brochos/jstream/Station;-><init>(Landroid/database/Cursor;)V

    .line 636
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 637
    return-object v5
.end method

.method protected a(Lcom/brochos/jstream/Station;)V
    .locals 2

    .prologue
    .line 642
    iget-object v0, p0, Lcom/brochos/jstream/activity/j;->a:Lcom/brochos/jstream/activity/HomeActivity;

    if-nez v0, :cond_0

    .line 649
    :goto_0
    return-void

    .line 643
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/j;->a:Lcom/brochos/jstream/activity/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/activity/HomeActivity;Lcom/brochos/jstream/activity/j;)Lcom/brochos/jstream/activity/j;

    .line 645
    if-eqz p1, :cond_1

    .line 646
    iget-object v0, p0, Lcom/brochos/jstream/activity/j;->a:Lcom/brochos/jstream/activity/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/activity/HomeActivity;Lcom/brochos/jstream/Station;Z)V

    .line 648
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/activity/j;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-static {v0}, Lcom/brochos/jstream/activity/HomeActivity;->a(Lcom/brochos/jstream/activity/HomeActivity;)V

    goto :goto_0
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 607
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/activity/j;->a([Ljava/lang/String;)Lcom/brochos/jstream/Station;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 607
    check-cast p1, Lcom/brochos/jstream/Station;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/activity/j;->a(Lcom/brochos/jstream/Station;)V

    return-void
.end method
