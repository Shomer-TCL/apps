.class public abstract Landroid/support/v4/app/w;
.super Landroid/support/v4/app/u;
.source "SourceFile"


# instance fields
.field private final a:Landroid/app/Activity;

.field final b:Landroid/content/Context;

.field final c:I

.field final d:Landroid/support/v4/app/z;

.field private final e:Landroid/os/Handler;

.field private f:Landroid/support/v4/f/m;

.field private g:Z

.field private h:Landroid/support/v4/app/aw;

.field private i:Z

.field private j:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/Context;Landroid/os/Handler;I)V
    .locals 1

    .prologue
    .line 64
    invoke-direct {p0}, Landroid/support/v4/app/u;-><init>()V

    .line 44
    new-instance v0, Landroid/support/v4/app/z;

    invoke-direct {v0}, Landroid/support/v4/app/z;-><init>()V

    iput-object v0, p0, Landroid/support/v4/app/w;->d:Landroid/support/v4/app/z;

    .line 65
    iput-object p1, p0, Landroid/support/v4/app/w;->a:Landroid/app/Activity;

    .line 66
    iput-object p2, p0, Landroid/support/v4/app/w;->b:Landroid/content/Context;

    .line 67
    iput-object p3, p0, Landroid/support/v4/app/w;->e:Landroid/os/Handler;

    .line 68
    iput p4, p0, Landroid/support/v4/app/w;->c:I

    .line 69
    return-void
.end method

.method constructor <init>(Landroid/support/v4/app/q;)V
    .locals 2

    .prologue
    .line 60
    iget-object v0, p1, Landroid/support/v4/app/q;->a:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-direct {p0, p1, p1, v0, v1}, Landroid/support/v4/app/w;-><init>(Landroid/app/Activity;Landroid/content/Context;Landroid/os/Handler;I)V

    .line 61
    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;ZZ)Landroid/support/v4/app/aw;
    .locals 2

    .prologue
    .line 277
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    if-nez v0, :cond_0

    .line 278
    new-instance v0, Landroid/support/v4/f/m;

    invoke-direct {v0}, Landroid/support/v4/f/m;-><init>()V

    iput-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    .line 280
    :cond_0
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0, p1}, Landroid/support/v4/f/m;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v4/app/aw;

    .line 281
    if-nez v0, :cond_2

    .line 282
    if-eqz p3, :cond_1

    .line 283
    new-instance v0, Landroid/support/v4/app/aw;

    invoke-direct {v0, p1, p0, p2}, Landroid/support/v4/app/aw;-><init>(Ljava/lang/String;Landroid/support/v4/app/w;Z)V

    .line 284
    iget-object v1, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v1, p1, v0}, Landroid/support/v4/f/m;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    :cond_1
    :goto_0
    return-object v0

    .line 287
    :cond_2
    invoke-virtual {v0, p0}, Landroid/support/v4/app/aw;->a(Landroid/support/v4/app/w;)V

    goto :goto_0
.end method

.method public a(I)Landroid/view/View;
    .locals 1

    .prologue
    .line 158
    const/4 v0, 0x0

    return-object v0
.end method

.method a(Landroid/support/v4/f/m;)V
    .locals 0

    .prologue
    .line 320
    iput-object p1, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    .line 321
    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 193
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0, p1}, Landroid/support/v4/f/m;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v4/app/aw;

    .line 195
    if-eqz v0, :cond_0

    iget-boolean v1, v0, Landroid/support/v4/app/aw;->f:Z

    if-nez v1, :cond_0

    .line 196
    invoke-virtual {v0}, Landroid/support/v4/app/aw;->h()V

    .line 197
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0, p1}, Landroid/support/v4/f/m;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 81
    return-void
.end method

.method a(Z)V
    .locals 1

    .prologue
    .line 229
    iput-boolean p1, p0, Landroid/support/v4/app/w;->g:Z

    .line 231
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    if-nez v0, :cond_1

    .line 245
    :cond_0
    :goto_0
    return-void

    .line 235
    :cond_1
    iget-boolean v0, p0, Landroid/support/v4/app/w;->j:Z

    if-eqz v0, :cond_0

    .line 238
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/support/v4/app/w;->j:Z

    .line 240
    if-eqz p1, :cond_2

    .line 241
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    invoke-virtual {v0}, Landroid/support/v4/app/aw;->d()V

    goto :goto_0

    .line 243
    :cond_2
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    invoke-virtual {v0}, Landroid/support/v4/app/aw;->c()V

    goto :goto_0
.end method

.method public a()Z
    .locals 1

    .prologue
    .line 163
    const/4 v0, 0x1

    return v0
.end method

.method public a(Landroid/support/v4/app/n;)Z
    .locals 1

    .prologue
    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public b()Landroid/view/LayoutInflater;
    .locals 2

    .prologue
    .line 95
    iget-object v0, p0, Landroid/support/v4/app/w;->b:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    return-object v0
.end method

.method b(Landroid/support/v4/app/n;)V
    .locals 0

    .prologue
    .line 203
    return-void
.end method

.method b(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 324
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mLoadersStarted="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 325
    iget-boolean v0, p0, Landroid/support/v4/app/w;->j:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 326
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    if-eqz v0, :cond_0

    .line 327
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "Loader Manager "

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 328
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 329
    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 330
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2, p3, p4}, Landroid/support/v4/app/aw;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 332
    :cond_0
    return-void
.end method

.method public c()V
    .locals 0

    .prologue
    .line 111
    return-void
.end method

.method public d()Z
    .locals 1

    .prologue
    .line 145
    const/4 v0, 0x1

    return v0
.end method

.method public e()I
    .locals 1

    .prologue
    .line 152
    iget v0, p0, Landroid/support/v4/app/w;->c:I

    return v0
.end method

.method f()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 167
    iget-object v0, p0, Landroid/support/v4/app/w;->a:Landroid/app/Activity;

    return-object v0
.end method

.method g()Landroid/content/Context;
    .locals 1

    .prologue
    .line 171
    iget-object v0, p0, Landroid/support/v4/app/w;->b:Landroid/content/Context;

    return-object v0
.end method

.method h()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 175
    iget-object v0, p0, Landroid/support/v4/app/w;->e:Landroid/os/Handler;

    return-object v0
.end method

.method i()Landroid/support/v4/app/z;
    .locals 1

    .prologue
    .line 179
    iget-object v0, p0, Landroid/support/v4/app/w;->d:Landroid/support/v4/app/z;

    return-object v0
.end method

.method j()Z
    .locals 1

    .prologue
    .line 206
    iget-boolean v0, p0, Landroid/support/v4/app/w;->g:Z

    return v0
.end method

.method k()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 210
    iget-boolean v0, p0, Landroid/support/v4/app/w;->j:Z

    if-eqz v0, :cond_0

    .line 225
    :goto_0
    return-void

    .line 213
    :cond_0
    iput-boolean v3, p0, Landroid/support/v4/app/w;->j:Z

    .line 215
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    if-eqz v0, :cond_2

    .line 216
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    invoke-virtual {v0}, Landroid/support/v4/app/aw;->b()V

    .line 224
    :cond_1
    :goto_1
    iput-boolean v3, p0, Landroid/support/v4/app/w;->i:Z

    goto :goto_0

    .line 217
    :cond_2
    iget-boolean v0, p0, Landroid/support/v4/app/w;->i:Z

    if-nez v0, :cond_1

    .line 218
    const-string v0, "(root)"

    iget-boolean v1, p0, Landroid/support/v4/app/w;->j:Z

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/support/v4/app/w;->a(Ljava/lang/String;ZZ)Landroid/support/v4/app/aw;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    .line 220
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    iget-boolean v0, v0, Landroid/support/v4/app/aw;->e:Z

    if-nez v0, :cond_1

    .line 221
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    invoke-virtual {v0}, Landroid/support/v4/app/aw;->b()V

    goto :goto_1
.end method

.method l()V
    .locals 1

    .prologue
    .line 255
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    if-nez v0, :cond_0

    .line 259
    :goto_0
    return-void

    .line 258
    :cond_0
    iget-object v0, p0, Landroid/support/v4/app/w;->h:Landroid/support/v4/app/aw;

    invoke-virtual {v0}, Landroid/support/v4/app/aw;->h()V

    goto :goto_0
.end method

.method m()V
    .locals 4

    .prologue
    .line 262
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    if-eqz v0, :cond_1

    .line 263
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0}, Landroid/support/v4/f/m;->size()I

    move-result v2

    .line 264
    new-array v3, v2, [Landroid/support/v4/app/aw;

    .line 265
    add-int/lit8 v0, v2, -0x1

    move v1, v0

    :goto_0
    if-ltz v1, :cond_0

    .line 266
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0, v1}, Landroid/support/v4/f/m;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v4/app/aw;

    aput-object v0, v3, v1

    .line 265
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_0

    .line 268
    :cond_0
    const/4 v0, 0x0

    :goto_1
    if-ge v0, v2, :cond_1

    .line 269
    aget-object v1, v3, v0

    .line 270
    invoke-virtual {v1}, Landroid/support/v4/app/aw;->e()V

    .line 271
    invoke-virtual {v1}, Landroid/support/v4/app/aw;->g()V

    .line 268
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 274
    :cond_1
    return-void
.end method

.method n()Landroid/support/v4/f/m;
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 293
    .line 294
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    if-eqz v0, :cond_2

    .line 297
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0}, Landroid/support/v4/f/m;->size()I

    move-result v3

    .line 298
    new-array v4, v3, [Landroid/support/v4/app/aw;

    .line 299
    add-int/lit8 v0, v3, -0x1

    move v2, v0

    :goto_0
    if-ltz v2, :cond_0

    .line 300
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    invoke-virtual {v0, v2}, Landroid/support/v4/f/m;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v4/app/aw;

    aput-object v0, v4, v2

    .line 299
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 302
    :goto_1
    if-ge v1, v3, :cond_3

    .line 303
    aget-object v2, v4, v1

    .line 304
    iget-boolean v5, v2, Landroid/support/v4/app/aw;->f:Z

    if-eqz v5, :cond_1

    .line 305
    const/4 v0, 0x1

    .line 302
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 307
    :cond_1
    invoke-virtual {v2}, Landroid/support/v4/app/aw;->h()V

    .line 308
    iget-object v5, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    iget-object v2, v2, Landroid/support/v4/app/aw;->d:Ljava/lang/String;

    invoke-virtual {v5, v2}, Landroid/support/v4/f/m;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_2
    move v0, v1

    .line 313
    :cond_3
    if-eqz v0, :cond_4

    .line 314
    iget-object v0, p0, Landroid/support/v4/app/w;->f:Landroid/support/v4/f/m;

    .line 316
    :goto_3
    return-object v0

    :cond_4
    const/4 v0, 0x0

    goto :goto_3
.end method
