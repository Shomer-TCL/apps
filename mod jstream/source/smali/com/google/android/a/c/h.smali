.class public final Lcom/google/android/a/c/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/a/al;
.implements Lcom/google/android/a/am;
.implements Lcom/google/android/a/c/g;
.implements Lcom/google/android/a/e/m;


# static fields
.field private static final a:Ljava/util/List;


# instance fields
.field private A:Lcom/google/android/a/c/i;

.field private B:Ljava/io/IOException;

.field private C:I

.field private D:J

.field private E:Z

.field private F:I

.field private G:I

.field private final b:Lcom/google/android/a/c/j;

.field private final c:Lcom/google/android/a/e/b;

.field private final d:I

.field private final e:Landroid/util/SparseArray;

.field private final f:I

.field private final g:Landroid/net/Uri;

.field private final h:Lcom/google/android/a/e/c;

.field private volatile i:Z

.field private volatile j:Lcom/google/android/a/c/s;

.field private volatile k:Lcom/google/android/a/b/a;

.field private l:Z

.field private m:I

.field private n:[Lcom/google/android/a/ah;

.field private o:J

.field private p:[Z

.field private q:[Z

.field private r:[Z

.field private s:I

.field private t:J

.field private u:J

.field private v:J

.field private w:Z

.field private x:J

.field private y:J

.field private z:Lcom/google/android/a/e/l;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    .line 108
    :try_start_0
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.e.h"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_7

    .line 115
    :goto_0
    :try_start_1
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.c.i"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_6

    .line 122
    :goto_1
    :try_start_2
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.c.j"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_5

    .line 129
    :goto_2
    :try_start_3
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.b.c"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_4

    .line 136
    :goto_3
    :try_start_4
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.d.b"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_3

    .line 143
    :goto_4
    :try_start_5
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.d.s"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_5} :catch_2

    .line 150
    :goto_5
    :try_start_6
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.a.b"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_6} :catch_1

    .line 157
    :goto_6
    :try_start_7
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    const-string v1, "com.google.android.a.c.d.o"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/google/android/a/c/e;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catch Ljava/lang/ClassNotFoundException; {:try_start_7 .. :try_end_7} :catch_0

    .line 163
    :goto_7
    return-void

    .line 160
    :catch_0
    move-exception v0

    goto :goto_7

    .line 153
    :catch_1
    move-exception v0

    goto :goto_6

    .line 146
    :catch_2
    move-exception v0

    goto :goto_5

    .line 139
    :catch_3
    move-exception v0

    goto :goto_4

    .line 132
    :catch_4
    move-exception v0

    goto :goto_3

    .line 125
    :catch_5
    move-exception v0

    goto :goto_2

    .line 118
    :catch_6
    move-exception v0

    goto :goto_1

    .line 111
    :catch_7
    move-exception v0

    goto/16 :goto_0
.end method

.method public varargs constructor <init>(Landroid/net/Uri;Lcom/google/android/a/e/c;Lcom/google/android/a/e/b;II[Lcom/google/android/a/c/e;)V
    .locals 3

    .prologue
    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    iput-object p1, p0, Lcom/google/android/a/c/h;->g:Landroid/net/Uri;

    .line 234
    iput-object p2, p0, Lcom/google/android/a/c/h;->h:Lcom/google/android/a/e/c;

    .line 235
    iput-object p3, p0, Lcom/google/android/a/c/h;->c:Lcom/google/android/a/e/b;

    .line 236
    iput p4, p0, Lcom/google/android/a/c/h;->d:I

    .line 237
    iput p5, p0, Lcom/google/android/a/c/h;->f:I

    .line 238
    if-eqz p6, :cond_0

    array-length v0, p6

    if-nez v0, :cond_1

    .line 239
    :cond_0
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array p6, v0, [Lcom/google/android/a/c/e;

    .line 240
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, p6

    if-ge v1, v0, :cond_1

    .line 242
    :try_start_0
    sget-object v0, Lcom/google/android/a/c/h;->a:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/e;

    aput-object v0, p6, v1
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1

    .line 240
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 243
    :catch_0
    move-exception v0

    .line 244
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected error creating default extractor"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 245
    :catch_1
    move-exception v0

    .line 246
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected error creating default extractor"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 250
    :cond_1
    new-instance v0, Lcom/google/android/a/c/j;

    invoke-direct {v0, p6, p0}, Lcom/google/android/a/c/j;-><init>([Lcom/google/android/a/c/e;Lcom/google/android/a/c/g;)V

    iput-object v0, p0, Lcom/google/android/a/c/h;->b:Lcom/google/android/a/c/j;

    .line 251
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    .line 252
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/google/android/a/c/h;->v:J

    .line 253
    return-void
.end method

.method public varargs constructor <init>(Landroid/net/Uri;Lcom/google/android/a/e/c;Lcom/google/android/a/e/b;I[Lcom/google/android/a/c/e;)V
    .locals 7

    .prologue
    .line 216
    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/google/android/a/c/h;-><init>(Landroid/net/Uri;Lcom/google/android/a/e/c;Lcom/google/android/a/e/b;II[Lcom/google/android/a/c/e;)V

    .line 218
    return-void
.end method

.method static synthetic a(Lcom/google/android/a/c/h;)I
    .locals 2

    .prologue
    .line 69
    iget v0, p0, Lcom/google/android/a/c/h;->F:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/a/c/h;->F:I

    return v0
.end method

.method private c(J)V
    .locals 1

    .prologue
    .line 533
    iput-wide p1, p0, Lcom/google/android/a/c/h;->v:J

    .line 534
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/a/c/h;->E:Z

    .line 535
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    invoke-virtual {v0}, Lcom/google/android/a/e/l;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 536
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    invoke-virtual {v0}, Lcom/google/android/a/e/l;->b()V

    .line 541
    :goto_0
    return-void

    .line 538
    :cond_0
    invoke-direct {p0}, Lcom/google/android/a/c/h;->j()V

    .line 539
    invoke-direct {p0}, Lcom/google/android/a/c/h;->g()V

    goto :goto_0
.end method

.method private d(J)Lcom/google/android/a/c/i;
    .locals 9

    .prologue
    .line 615
    new-instance v0, Lcom/google/android/a/c/i;

    iget-object v1, p0, Lcom/google/android/a/c/h;->g:Landroid/net/Uri;

    iget-object v2, p0, Lcom/google/android/a/c/h;->h:Lcom/google/android/a/e/c;

    iget-object v3, p0, Lcom/google/android/a/c/h;->b:Lcom/google/android/a/c/j;

    iget-object v4, p0, Lcom/google/android/a/c/h;->c:Lcom/google/android/a/e/b;

    iget v5, p0, Lcom/google/android/a/c/h;->d:I

    iget-object v6, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    invoke-interface {v6, p1, p2}, Lcom/google/android/a/c/s;->b(J)J

    move-result-wide v6

    invoke-direct/range {v0 .. v7}, Lcom/google/android/a/c/i;-><init>(Landroid/net/Uri;Lcom/google/android/a/e/c;Lcom/google/android/a/c/j;Lcom/google/android/a/e/b;IJ)V

    return-object v0
.end method

.method private e(J)V
    .locals 3

    .prologue
    .line 629
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    array-length v0, v0

    if-ge v1, v0, :cond_1

    .line 630
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    aget-boolean v0, v0, v1

    if-nez v0, :cond_0

    .line 631
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/a/c/k;->a(J)V

    .line 629
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 634
    :cond_1
    return-void
.end method

.method private f(J)J
    .locals 5

    .prologue
    .line 654
    const-wide/16 v0, 0x1

    sub-long v0, p1, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private g()V
    .locals 10

    .prologue
    const-wide/16 v8, -0x1

    const-wide/high16 v6, -0x8000000000000000L

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 544
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->E:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    invoke-virtual {v0}, Lcom/google/android/a/e/l;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 607
    :cond_0
    :goto_0
    return-void

    .line 548
    :cond_1
    iget-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    if-eqz v0, :cond_7

    .line 549
    invoke-direct {p0}, Lcom/google/android/a/c/h;->l()Z

    move-result v0

    if-nez v0, :cond_0

    .line 552
    iget-object v0, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    if-eqz v0, :cond_2

    move v0, v1

    :goto_1
    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 553
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/google/android/a/c/h;->D:J

    sub-long/2addr v4, v6

    .line 554
    iget v0, p0, Lcom/google/android/a/c/h;->C:I

    int-to-long v6, v0

    invoke-direct {p0, v6, v7}, Lcom/google/android/a/c/h;->f(J)J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-ltz v0, :cond_0

    .line 555
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    .line 556
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    if-nez v0, :cond_5

    .line 560
    :goto_2
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 561
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->a()V

    .line 560
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    move v0, v2

    .line 552
    goto :goto_1

    .line 563
    :cond_3
    invoke-direct {p0}, Lcom/google/android/a/c/h;->h()Lcom/google/android/a/c/i;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    .line 581
    :cond_4
    :goto_3
    iget v0, p0, Lcom/google/android/a/c/h;->F:I

    iput v0, p0, Lcom/google/android/a/c/h;->G:I

    .line 582
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    iget-object v1, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    invoke-virtual {v0, v1, p0}, Lcom/google/android/a/e/l;->a(Lcom/google/android/a/e/o;Lcom/google/android/a/e/m;)V

    goto :goto_0

    .line 564
    :cond_5
    iget-object v0, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    invoke-interface {v0}, Lcom/google/android/a/c/s;->a()Z

    move-result v0

    if-nez v0, :cond_4

    iget-wide v4, p0, Lcom/google/android/a/c/h;->o:J

    cmp-long v0, v4, v8

    if-nez v0, :cond_4

    .line 569
    :goto_4
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v2, v0, :cond_6

    .line 570
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->a()V

    .line 569
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 572
    :cond_6
    invoke-direct {p0}, Lcom/google/android/a/c/h;->h()Lcom/google/android/a/c/i;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    .line 575
    iget-wide v2, p0, Lcom/google/android/a/c/h;->t:J

    iput-wide v2, p0, Lcom/google/android/a/c/h;->x:J

    .line 576
    iput-boolean v1, p0, Lcom/google/android/a/c/h;->w:Z

    goto :goto_3

    .line 590
    :cond_7
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/google/android/a/c/h;->y:J

    .line 591
    iput-boolean v2, p0, Lcom/google/android/a/c/h;->w:Z

    .line 593
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    if-nez v0, :cond_8

    .line 594
    invoke-direct {p0}, Lcom/google/android/a/c/h;->h()Lcom/google/android/a/c/i;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    .line 605
    :goto_5
    iget v0, p0, Lcom/google/android/a/c/h;->F:I

    iput v0, p0, Lcom/google/android/a/c/h;->G:I

    .line 606
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    iget-object v1, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    invoke-virtual {v0, v1, p0}, Lcom/google/android/a/e/l;->a(Lcom/google/android/a/e/o;Lcom/google/android/a/e/m;)V

    goto/16 :goto_0

    .line 596
    :cond_8
    invoke-direct {p0}, Lcom/google/android/a/c/h;->k()Z

    move-result v0

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 597
    iget-wide v2, p0, Lcom/google/android/a/c/h;->o:J

    cmp-long v0, v2, v8

    if-eqz v0, :cond_9

    iget-wide v2, p0, Lcom/google/android/a/c/h;->v:J

    iget-wide v4, p0, Lcom/google/android/a/c/h;->o:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_9

    .line 598
    iput-boolean v1, p0, Lcom/google/android/a/c/h;->E:Z

    .line 599
    iput-wide v6, p0, Lcom/google/android/a/c/h;->v:J

    goto/16 :goto_0

    .line 602
    :cond_9
    iget-wide v0, p0, Lcom/google/android/a/c/h;->v:J

    invoke-direct {p0, v0, v1}, Lcom/google/android/a/c/h;->d(J)Lcom/google/android/a/c/i;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    .line 603
    iput-wide v6, p0, Lcom/google/android/a/c/h;->v:J

    goto :goto_5
.end method

.method private h()Lcom/google/android/a/c/i;
    .locals 8

    .prologue
    .line 610
    new-instance v0, Lcom/google/android/a/c/i;

    iget-object v1, p0, Lcom/google/android/a/c/h;->g:Landroid/net/Uri;

    iget-object v2, p0, Lcom/google/android/a/c/h;->h:Lcom/google/android/a/e/c;

    iget-object v3, p0, Lcom/google/android/a/c/h;->b:Lcom/google/android/a/c/j;

    iget-object v4, p0, Lcom/google/android/a/c/h;->c:Lcom/google/android/a/e/b;

    iget v5, p0, Lcom/google/android/a/c/h;->d:I

    const-wide/16 v6, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/google/android/a/c/i;-><init>(Landroid/net/Uri;Lcom/google/android/a/e/c;Lcom/google/android/a/c/j;Lcom/google/android/a/e/b;IJ)V

    return-object v0
.end method

.method private i()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 620
    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 621
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->b()Z

    move-result v0

    if-nez v0, :cond_0

    .line 625
    :goto_1
    return v2

    .line 620
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 625
    :cond_1
    const/4 v2, 0x1

    goto :goto_1
.end method

.method private j()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 637
    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 638
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->a()V

    .line 637
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 640
    :cond_0
    iput-object v3, p0, Lcom/google/android/a/c/h;->A:Lcom/google/android/a/c/i;

    .line 641
    iput-object v3, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    .line 642
    iput v2, p0, Lcom/google/android/a/c/h;->C:I

    .line 643
    return-void
.end method

.method private k()Z
    .locals 4

    .prologue
    .line 646
    iget-wide v0, p0, Lcom/google/android/a/c/h;->v:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private l()Z
    .locals 2
    iget-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;
    instance-of v1, v0, Lcom/google/android/a/c/l;
    if-nez v1, :fatal
    invoke-static {v0}, Lcom/brochos/jstream/streamer/ShomerFailure;->blockRetry(Ljava/lang/Throwable;)Z
    move-result v1
    :fatal
    return v1
.end method


# virtual methods
.method public a(IJLcom/google/android/a/ai;Lcom/google/android/a/ak;)I
    .locals 6

    .prologue
    const/4 v2, -0x2

    const/4 v1, 0x0

    .line 366
    iput-wide p2, p0, Lcom/google/android/a/c/h;->t:J

    .line 368
    iget-object v0, p0, Lcom/google/android/a/c/h;->q:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/google/android/a/c/h;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move v0, v2

    .line 396
    :goto_0
    return v0

    .line 372
    :cond_1
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    .line 373
    iget-object v3, p0, Lcom/google/android/a/c/h;->p:[Z

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_2

    .line 374
    invoke-virtual {v0}, Lcom/google/android/a/c/k;->c()Lcom/google/android/a/ah;

    move-result-object v0

    iput-object v0, p4, Lcom/google/android/a/ai;->a:Lcom/google/android/a/ah;

    .line 375
    iget-object v0, p0, Lcom/google/android/a/c/h;->k:Lcom/google/android/a/b/a;

    iput-object v0, p4, Lcom/google/android/a/ai;->b:Lcom/google/android/a/b/a;

    .line 376
    iget-object v0, p0, Lcom/google/android/a/c/h;->p:[Z

    aput-boolean v1, v0, p1

    .line 377
    const/4 v0, -0x4

    goto :goto_0

    .line 380
    :cond_2
    invoke-virtual {v0, p5}, Lcom/google/android/a/c/k;->a(Lcom/google/android/a/ak;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 381
    iget-wide v2, p5, Lcom/google/android/a/ak;->e:J

    iget-wide v4, p0, Lcom/google/android/a/c/h;->u:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_4

    const/4 v0, 0x1

    .line 382
    :goto_1
    iget v2, p5, Lcom/google/android/a/ak;->d:I

    if-eqz v0, :cond_5

    const/high16 v0, 0x8000000

    :goto_2
    or-int/2addr v0, v2

    iput v0, p5, Lcom/google/android/a/ak;->d:I

    .line 383
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->w:Z

    if-eqz v0, :cond_3

    .line 385
    iget-wide v2, p0, Lcom/google/android/a/c/h;->x:J

    iget-wide v4, p5, Lcom/google/android/a/ak;->e:J

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/google/android/a/c/h;->y:J

    .line 386
    iput-boolean v1, p0, Lcom/google/android/a/c/h;->w:Z

    .line 388
    :cond_3
    iget-wide v0, p5, Lcom/google/android/a/ak;->e:J

    iget-wide v2, p0, Lcom/google/android/a/c/h;->y:J

    add-long/2addr v0, v2

    iput-wide v0, p5, Lcom/google/android/a/ak;->e:J

    .line 389
    const/4 v0, -0x3

    goto :goto_0

    :cond_4
    move v0, v1

    .line 381
    goto :goto_1

    :cond_5
    move v0, v1

    .line 382
    goto :goto_2

    .line 392
    :cond_6
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->E:Z

    if-eqz v0, :cond_7

    .line 393
    const/4 v0, -0x1

    goto :goto_0

    :cond_7
    move v0, v2

    .line 396
    goto :goto_0
.end method

.method public a(I)Lcom/google/android/a/ah;
    .locals 1

    .prologue
    .line 300
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 301
    iget-object v0, p0, Lcom/google/android/a/c/h;->n:[Lcom/google/android/a/ah;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public a()Lcom/google/android/a/am;
    .locals 1

    .prologue
    .line 257
    iget v0, p0, Lcom/google/android/a/c/h;->s:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/a/c/h;->s:I

    .line 258
    return-object p0
.end method

.method public a(IJ)V
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 306
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 307
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_2

    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 308
    iget v0, p0, Lcom/google/android/a/c/h;->m:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/a/c/h;->m:I

    .line 309
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    aput-boolean v1, v0, p1

    .line 310
    iget-object v0, p0, Lcom/google/android/a/c/h;->p:[Z

    aput-boolean v1, v0, p1

    .line 311
    iget-object v0, p0, Lcom/google/android/a/c/h;->q:[Z

    aput-boolean v2, v0, p1

    .line 312
    iget v0, p0, Lcom/google/android/a/c/h;->m:I

    if-ne v0, v1, :cond_1

    .line 314
    iget-object v0, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    invoke-interface {v0}, Lcom/google/android/a/c/s;->a()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p2, 0x0

    .line 315
    :cond_0
    iput-wide p2, p0, Lcom/google/android/a/c/h;->t:J

    .line 316
    iput-wide p2, p0, Lcom/google/android/a/c/h;->u:J

    .line 317
    invoke-direct {p0, p2, p3}, Lcom/google/android/a/c/h;->c(J)V

    .line 319
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 307
    goto :goto_0
.end method

.method public a(Lcom/google/android/a/b/a;)V
    .locals 0

    .prologue
    .line 527
    iput-object p1, p0, Lcom/google/android/a/c/h;->k:Lcom/google/android/a/b/a;

    .line 528
    return-void
.end method

.method public a(Lcom/google/android/a/c/s;)V
    .locals 0

    .prologue
    .line 522
    iput-object p1, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    .line 523
    return-void
.end method

.method public a(Lcom/google/android/a/e/o;)V
    .locals 1

    .prologue
    .line 481
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/a/c/h;->E:Z

    .line 482
    return-void
.end method

.method public a(Lcom/google/android/a/e/o;Ljava/io/IOException;)V
    .locals 2

    .prologue
    .line 496
    iput-object p2, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    .line 497
    iget v0, p0, Lcom/google/android/a/c/h;->F:I

    iget v1, p0, Lcom/google/android/a/c/h;->G:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Lcom/google/android/a/c/h;->C:I

    .line 499
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/a/c/h;->D:J

    .line 500
    invoke-direct {p0}, Lcom/google/android/a/c/h;->g()V

    .line 501
    return-void

    .line 497
    :cond_0
    iget v0, p0, Lcom/google/android/a/c/h;->C:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public a(J)Z
    .locals 10

    .prologue
    const-wide/16 v8, -0x1

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 263
    iget-boolean v2, p0, Lcom/google/android/a/c/h;->l:Z

    if-eqz v2, :cond_1

    move v0, v1

    .line 290
    :cond_0
    :goto_0
    return v0

    .line 266
    :cond_1
    iget-object v2, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    if-nez v2, :cond_2

    .line 267
    new-instance v2, Lcom/google/android/a/e/l;

    const-string v3, "Loader:ExtractorSampleSource"

    invoke-direct {v2, v3}, Lcom/google/android/a/e/l;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    .line 270
    :cond_2
    invoke-direct {p0}, Lcom/google/android/a/c/h;->g()V

    .line 272
    iget-object v2, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/google/android/a/c/h;->i:Z

    if-eqz v2, :cond_0

    invoke-direct {p0}, Lcom/google/android/a/c/h;->i()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 273
    iget-object v2, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 274
    new-array v2, v3, [Z

    iput-object v2, p0, Lcom/google/android/a/c/h;->r:[Z

    .line 275
    new-array v2, v3, [Z

    iput-object v2, p0, Lcom/google/android/a/c/h;->q:[Z

    .line 276
    new-array v2, v3, [Z

    iput-object v2, p0, Lcom/google/android/a/c/h;->p:[Z

    .line 277
    new-array v2, v3, [Lcom/google/android/a/ah;

    iput-object v2, p0, Lcom/google/android/a/c/h;->n:[Lcom/google/android/a/ah;

    .line 278
    iput-wide v8, p0, Lcom/google/android/a/c/h;->o:J

    move v2, v0

    .line 279
    :goto_1
    if-ge v2, v3, :cond_4

    .line 280
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->c()Lcom/google/android/a/ah;

    move-result-object v0

    .line 281
    iget-object v4, p0, Lcom/google/android/a/c/h;->n:[Lcom/google/android/a/ah;

    aput-object v0, v4, v2

    .line 282
    iget-wide v4, v0, Lcom/google/android/a/ah;->e:J

    cmp-long v4, v4, v8

    if-eqz v4, :cond_3

    iget-wide v4, v0, Lcom/google/android/a/ah;->e:J

    iget-wide v6, p0, Lcom/google/android/a/c/h;->o:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_3

    .line 283
    iget-wide v4, v0, Lcom/google/android/a/ah;->e:J

    iput-wide v4, p0, Lcom/google/android/a/c/h;->o:J

    .line 279
    :cond_3
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    .line 286
    :cond_4
    iput-boolean v1, p0, Lcom/google/android/a/c/h;->l:Z

    move v0, v1

    .line 287
    goto :goto_0
.end method

.method public b(I)J
    .locals 2

    .prologue
    .line 356
    iget-object v0, p0, Lcom/google/android/a/c/h;->q:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, Lcom/google/android/a/c/h;->q:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    .line 358
    iget-wide v0, p0, Lcom/google/android/a/c/h;->u:J

    .line 360
    :goto_0
    return-wide v0

    :cond_0
    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_0
.end method

.method public b()V
    .locals 2

    .prologue
    .line 401
    iget-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    if-nez v0, :cond_1

    .line 418
    :cond_0
    return-void

    .line 404
    :cond_1
    invoke-direct {p0}, Lcom/google/android/a/c/h;->l()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 405
    iget-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    throw v0

    .line 408
    :cond_2
    iget v0, p0, Lcom/google/android/a/c/h;->f:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 409
    iget v0, p0, Lcom/google/android/a/c/h;->f:I

    .line 415
    :goto_0
    iget v1, p0, Lcom/google/android/a/c/h;->C:I

    if-le v1, v0, :cond_0

    .line 416
    iget-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;

    throw v0

    .line 411
    :cond_3
    iget-object v0, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    invoke-interface {v0}, Lcom/google/android/a/c/s;->a()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x6

    goto :goto_0

    :cond_4
    const/4 v0, 0x3

    goto :goto_0
.end method

.method public b(J)V
    .locals 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 422
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 423
    iget v0, p0, Lcom/google/android/a/c/h;->m:I

    if-lez v0, :cond_2

    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 425
    iget-object v0, p0, Lcom/google/android/a/c/h;->j:Lcom/google/android/a/c/s;

    invoke-interface {v0}, Lcom/google/android/a/c/s;->a()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p1, 0x0

    .line 427
    :cond_0
    invoke-direct {p0}, Lcom/google/android/a/c/h;->k()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-wide v4, p0, Lcom/google/android/a/c/h;->v:J

    .line 428
    :goto_1
    iput-wide p1, p0, Lcom/google/android/a/c/h;->t:J

    .line 429
    iput-wide p1, p0, Lcom/google/android/a/c/h;->u:J

    .line 430
    cmp-long v0, v4, p1

    if-nez v0, :cond_4

    .line 449
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 423
    goto :goto_0

    .line 427
    :cond_3
    iget-wide v4, p0, Lcom/google/android/a/c/h;->t:J

    goto :goto_1

    .line 435
    :cond_4
    invoke-direct {p0}, Lcom/google/android/a/c/h;->k()Z

    move-result v0

    if-nez v0, :cond_5

    move v0, v1

    :goto_2
    move v3, v2

    move v4, v0

    .line 436
    :goto_3
    if-eqz v4, :cond_6

    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v3, v0, :cond_6

    .line 437
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/a/c/k;->b(J)Z

    move-result v0

    and-int/2addr v4, v0

    .line 436
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :cond_5
    move v0, v2

    .line 435
    goto :goto_2

    .line 441
    :cond_6
    if-nez v4, :cond_7

    .line 442
    invoke-direct {p0, p1, p2}, Lcom/google/android/a/c/h;->c(J)V

    .line 446
    :cond_7
    :goto_4
    iget-object v0, p0, Lcom/google/android/a/c/h;->q:[Z

    array-length v0, v0

    if-ge v2, v0, :cond_1

    .line 447
    iget-object v0, p0, Lcom/google/android/a/c/h;->q:[Z

    aput-boolean v1, v0, v2

    .line 446
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method

.method public b(Lcom/google/android/a/e/o;)V
    .locals 2

    .prologue
    .line 486
    iget v0, p0, Lcom/google/android/a/c/h;->m:I

    if-lez v0, :cond_0

    .line 487
    iget-wide v0, p0, Lcom/google/android/a/c/h;->v:J

    invoke-direct {p0, v0, v1}, Lcom/google/android/a/c/h;->c(J)V

    .line 492
    :goto_0
    return-void

    .line 489
    :cond_0
    invoke-direct {p0}, Lcom/google/android/a/c/h;->j()V

    .line 490
    iget-object v0, p0, Lcom/google/android/a/c/h;->c:Lcom/google/android/a/e/b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/google/android/a/e/b;->a(I)V

    goto :goto_0
.end method

.method public b(IJ)Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 340
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 341
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    aget-boolean v0, v0, p1

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 342
    iput-wide p2, p0, Lcom/google/android/a/c/h;->t:J

    .line 343
    iget-wide v4, p0, Lcom/google/android/a/c/h;->t:J

    invoke-direct {p0, v4, v5}, Lcom/google/android/a/c/h;->e(J)V

    .line 344
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->E:Z

    if-eqz v0, :cond_0

    .line 351
    :goto_0
    return v1

    .line 347
    :cond_0
    invoke-direct {p0}, Lcom/google/android/a/c/h;->g()V

    .line 348
    invoke-direct {p0}, Lcom/google/android/a/c/h;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    move v1, v2

    .line 349
    goto :goto_0

    .line 351
    :cond_1
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->e()Z

    move-result v0

    if-nez v0, :cond_2

    move v0, v1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1
.end method

.method public c()I
    .locals 1

    .prologue
    .line 295
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    return v0
.end method

.method public c(I)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 323
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->l:Z

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 324
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    aget-boolean v0, v0, p1

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 325
    iget v0, p0, Lcom/google/android/a/c/h;->m:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/google/android/a/c/h;->m:I

    .line 326
    iget-object v0, p0, Lcom/google/android/a/c/h;->r:[Z

    aput-boolean v2, v0, p1

    .line 327
    iget v0, p0, Lcom/google/android/a/c/h;->m:I

    if-nez v0, :cond_0

    .line 328
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/google/android/a/c/h;->t:J

    .line 329
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    invoke-virtual {v0}, Lcom/google/android/a/e/l;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    invoke-virtual {v0}, Lcom/google/android/a/e/l;->b()V

    .line 336
    :cond_0
    :goto_0
    return-void

    .line 332
    :cond_1
    invoke-direct {p0}, Lcom/google/android/a/c/h;->j()V

    .line 333
    iget-object v0, p0, Lcom/google/android/a/c/h;->c:Lcom/google/android/a/e/b;

    invoke-interface {v0, v2}, Lcom/google/android/a/e/b;->a(I)V

    goto :goto_0
.end method

.method public d()J
    .locals 8

    .prologue
    const-wide/high16 v4, -0x8000000000000000L

    .line 453
    iget-boolean v0, p0, Lcom/google/android/a/c/h;->E:Z

    if-eqz v0, :cond_1

    .line 454
    const-wide/16 v2, -0x3

    .line 463
    :cond_0
    :goto_0
    return-wide v2

    .line 455
    :cond_1
    invoke-direct {p0}, Lcom/google/android/a/c/h;->k()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 456
    iget-wide v2, p0, Lcom/google/android/a/c/h;->v:J

    goto :goto_0

    .line 459
    :cond_2
    const/4 v0, 0x0

    move v1, v0

    move-wide v2, v4

    :goto_1
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 460
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    invoke-virtual {v0}, Lcom/google/android/a/c/k;->d()J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 459
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 463
    :cond_3
    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    iget-wide v2, p0, Lcom/google/android/a/c/h;->t:J

    goto :goto_0
.end method

.method public d(I)Lcom/google/android/a/c/u;
    .locals 2

    .prologue
    .line 507
    iget-object v0, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/a/c/k;

    .line 508
    if-nez v0, :cond_0

    .line 509
    new-instance v0, Lcom/google/android/a/c/k;

    iget-object v1, p0, Lcom/google/android/a/c/h;->c:Lcom/google/android/a/e/b;

    invoke-direct {v0, p0, v1}, Lcom/google/android/a/c/k;-><init>(Lcom/google/android/a/c/h;Lcom/google/android/a/e/b;)V

    .line 510
    iget-object v1, p0, Lcom/google/android/a/c/h;->e:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 512
    :cond_0
    return-object v0
.end method

.method public e()V
    .locals 1

    .prologue
    .line 470
    iget v0, p0, Lcom/google/android/a/c/h;->s:I

    if-lez v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 471
    iget v0, p0, Lcom/google/android/a/c/h;->s:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/google/android/a/c/h;->s:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    if-eqz v0, :cond_0

    .line 472
    iget-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    invoke-virtual {v0}, Lcom/google/android/a/e/l;->c()V

    .line 473
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/a/c/h;->z:Lcom/google/android/a/e/l;

    .line 475
    :cond_0
    return-void

    .line 470
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public f()V
    .locals 1

    .prologue
    .line 517
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/a/c/h;->i:Z

    .line 518
    return-void
.end method
