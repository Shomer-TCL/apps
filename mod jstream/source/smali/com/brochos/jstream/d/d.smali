.class public Lcom/brochos/jstream/d/d;
.super Lcom/brochos/jstream/d/a;
.source "SourceFile"


# instance fields
.field private o:Lcom/brochos/jstream/b;

.field private p:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/brochos/jstream/b;I)V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lcom/brochos/jstream/d/a;-><init>(Landroid/content/Context;)V

    .line 24
    iput-object p2, p0, Lcom/brochos/jstream/d/d;->o:Lcom/brochos/jstream/b;

    .line 25
    iput p3, p0, Lcom/brochos/jstream/d/d;->p:I

    .line 26
    return-void
.end method

.method public static a(Landroid/database/sqlite/SQLiteDatabase;I)Landroid/database/Cursor;
    .locals 8

    .prologue
    const/4 v3, 0x3

    const/4 v1, 0x2

    const/4 v6, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 44
    const/4 v0, 0x4

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "_id"

    aput-object v0, v2, v6

    const-string v0, "name"

    aput-object v0, v2, v4

    const-string v0, "kbps"

    aput-object v0, v2, v1

    const-string v0, "url"

    aput-object v0, v2, v3

    .line 46
    if-ne p1, v4, :cond_1

    .line 47
    const-string v1, "stations"

    const-string v3, "kbps>=?"

    new-array v4, v4, [Ljava/lang/String;

    const-string v0, "64"

    aput-object v0, v4, v6

    const-string v7, "name"

    move-object v0, p0

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 82
    :cond_0
    :goto_0
    return-object v5

    .line 55
    :cond_1
    if-ne p1, v1, :cond_2

    .line 56
    const-string v1, "stations"

    const-string v3, "kbps<?"

    new-array v4, v4, [Ljava/lang/String;

    const-string v0, "64"

    aput-object v0, v4, v6

    const-string v7, "name"

    move-object v0, p0

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    goto :goto_0

    .line 64
    :cond_2
    if-ne p1, v3, :cond_0

    .line 65
    const-string v0, "fsid"

    .line 66
    const-string v0, "Select favs._id as fsid, favs.station, stations._id, stations.name, stations.kbps, stations.url from favs, stations where favs.station = stations._id"

    .line 79
    const-string v0, "Select favs._id as fsid, favs.station, stations._id, stations.name, stations.kbps, stations.url from favs, stations where favs.station = stations._id"

    invoke-virtual {p0, v0, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    goto :goto_0
.end method


# virtual methods
.method public synthetic d()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 13
    invoke-virtual {p0}, Lcom/brochos/jstream/d/d;->v()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public v()Landroid/database/Cursor;
    .locals 2

    .prologue
    .line 31
    iget-object v0, p0, Lcom/brochos/jstream/d/d;->o:Lcom/brochos/jstream/b;

    invoke-virtual {v0}, Lcom/brochos/jstream/b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 33
    iget v1, p0, Lcom/brochos/jstream/d/d;->p:I

    invoke-static {v0, v1}, Lcom/brochos/jstream/d/d;->a(Landroid/database/sqlite/SQLiteDatabase;I)Landroid/database/Cursor;

    move-result-object v0

    .line 35
    if-eqz v0, :cond_0

    .line 36
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    .line 39
    :cond_0
    return-object v0
.end method
