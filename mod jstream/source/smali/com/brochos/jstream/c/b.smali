.class public Lcom/brochos/jstream/c/b;
.super Landroid/support/v4/app/ar;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/app/av;
.implements Lcom/brochos/jstream/c/a;


# instance fields
.field protected ai:Lcom/brochos/jstream/b/a;

.field private aj:I

.field private ak:Ljava/lang/String;

.field private al:Lcom/brochos/jstream/b;

.field private am:Lcom/brochos/jstream/f/k;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 30
    invoke-direct {p0}, Landroid/support/v4/app/ar;-><init>()V

    .line 179
    return-void
.end method

.method public static a(ILjava/lang/String;)Lcom/brochos/jstream/c/b;
    .locals 3

    .prologue
    .line 40
    new-instance v0, Lcom/brochos/jstream/c/b;

    invoke-direct {v0}, Lcom/brochos/jstream/c/b;-><init>()V

    .line 42
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 43
    const-string v2, "fType"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 44
    const-string v2, "cs"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0, v1}, Lcom/brochos/jstream/c/b;->b(Landroid/os/Bundle;)V

    .line 47
    return-object v0
.end method


# virtual methods
.method public a(ILandroid/os/Bundle;)Landroid/support/v4/a/m;
    .locals 4

    .prologue
    .line 139
    new-instance v0, Lcom/brochos/jstream/d/d;

    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->c()Landroid/support/v4/app/q;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/q;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/brochos/jstream/c/b;->al:Lcom/brochos/jstream/b;

    iget v3, p0, Lcom/brochos/jstream/c/b;->aj:I

    invoke-direct {v0, v1, v2, v3}, Lcom/brochos/jstream/d/d;-><init>(Landroid/content/Context;Lcom/brochos/jstream/b;I)V

    return-object v0
.end method

.method public a(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 164
    invoke-super {p0, p1}, Landroid/support/v4/app/ar;->a(Landroid/app/Activity;)V

    .line 165
    check-cast p1, Lcom/brochos/jstream/b/a;

    iput-object p1, p0, Lcom/brochos/jstream/c/b;->ai:Lcom/brochos/jstream/b/a;

    .line 166
    return-void
.end method

.method public a(Landroid/support/v4/a/m;)V
    .locals 2

    .prologue
    .line 149
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/f/k;->b(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 150
    return-void
.end method

.method public a(Landroid/support/v4/a/m;Landroid/database/Cursor;)V
    .locals 1

    .prologue
    .line 144
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    invoke-virtual {v0, p2}, Lcom/brochos/jstream/f/k;->b(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 145
    return-void
.end method

.method public bridge synthetic a(Landroid/support/v4/a/m;Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 30
    check-cast p2, Landroid/database/Cursor;

    invoke-virtual {p0, p1, p2}, Lcom/brochos/jstream/c/b;->a(Landroid/support/v4/a/m;Landroid/database/Cursor;)V

    return-void
.end method

.method public a(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 2

    .prologue
    .line 154
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    invoke-virtual {v0, p3}, Lcom/brochos/jstream/f/k;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 156
    if-eqz v0, :cond_0

    .line 157
    new-instance v1, Lcom/brochos/jstream/Station;

    invoke-direct {v1, v0}, Lcom/brochos/jstream/Station;-><init>(Landroid/database/Cursor;)V

    .line 158
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->ai:Lcom/brochos/jstream/b/a;

    invoke-interface {v0, v1}, Lcom/brochos/jstream/b/a;->a(Lcom/brochos/jstream/Station;)V

    .line 160
    :cond_0
    return-void
.end method

.method public c_()V
    .locals 1

    .prologue
    .line 176
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    invoke-virtual {v0}, Lcom/brochos/jstream/f/k;->notifyDataSetChanged()V

    .line 177
    :cond_0
    return-void
.end method

.method public d(Landroid/os/Bundle;)V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v6, 0x0

    .line 52
    invoke-super {p0, p1}, Landroid/support/v4/app/ar;->d(Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->c()Landroid/support/v4/app/q;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/q;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/JStreamApp;

    .line 55
    iget-object v0, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    iput-object v0, p0, Lcom/brochos/jstream/c/b;->al:Lcom/brochos/jstream/b;

    .line 57
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->b()Landroid/os/Bundle;

    move-result-object v0

    .line 58
    const-string v1, "fType"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/brochos/jstream/c/b;->aj:I

    .line 59
    const-string v1, "cs"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/c/b;->ak:Ljava/lang/String;

    .line 61
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->c()Landroid/support/v4/app/q;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/q;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 63
    new-instance v0, Lcom/brochos/jstream/f/k;

    const v2, 0x7f03002d

    const/4 v3, 0x0

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "name"

    aput-object v5, v4, v6

    const/4 v5, 0x1

    const-string v7, "kbps"

    aput-object v7, v4, v5

    const/4 v5, 0x2

    const-string v7, "_id"

    aput-object v7, v4, v5

    const/4 v5, 0x3

    const-string v7, "_id"

    aput-object v7, v4, v5

    new-array v5, v8, [I

    fill-array-data v5, :array_0

    invoke-direct/range {v0 .. v6}, Lcom/brochos/jstream/f/k;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    iput-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    .line 74
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->c()Landroid/support/v4/app/q;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/c/d;

    invoke-interface {v0}, Lcom/brochos/jstream/c/d;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    .line 76
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->ak:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/c/b;->ak:Ljava/lang/String;

    .line 79
    :goto_0
    iget-object v3, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    new-instance v4, Lcom/brochos/jstream/c/c;

    invoke-direct {v4, p0, v1, v2, v0}, Lcom/brochos/jstream/c/c;-><init>(Lcom/brochos/jstream/c/b;Landroid/content/Context;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/brochos/jstream/f/k;->a(Landroid/support/v4/widget/ay;)V

    .line 126
    iget-object v0, p0, Lcom/brochos/jstream/c/b;->am:Lcom/brochos/jstream/f/k;

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/c/b;->a(Landroid/widget/ListAdapter;)V

    .line 127
    return-void

    .line 77
    :cond_0
    const-string v0, ""

    goto :goto_0

    .line 63
    nop

    :array_0
    .array-data 4
        0x7f0e007e
        0x7f0e007f
        0x7f0e0080
        0x7f0e0058
    .end array-data
.end method

.method public e(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 131
    invoke-super {p0, p1}, Landroid/support/v4/app/ar;->e(Landroid/os/Bundle;)V

    .line 133
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->h()Landroid/support/v4/app/au;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/support/v4/app/au;->a(ILandroid/os/Bundle;Landroid/support/v4/app/av;)Landroid/support/v4/a/m;

    .line 134
    return-void
.end method

.method public q()V
    .locals 1

    .prologue
    .line 170
    invoke-super {p0}, Landroid/support/v4/app/ar;->q()V

    .line 171
    sget-object v0, Lcom/brochos/jstream/b/a;->a_:Lcom/brochos/jstream/b/a;

    iput-object v0, p0, Lcom/brochos/jstream/c/b;->ai:Lcom/brochos/jstream/b/a;

    .line 172
    return-void
.end method
