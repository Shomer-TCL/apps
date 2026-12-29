.class public Landroid/support/v7/a/aw;
.super Landroid/support/v4/app/bg;
.source "SourceFile"


# direct methods
.method static synthetic a(Landroid/app/Notification;Landroid/support/v4/app/bl;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0, p1}, Landroid/support/v7/a/aw;->b(Landroid/app/Notification;Landroid/support/v4/app/bl;)V

    return-void
.end method

.method static synthetic a(Landroid/support/v4/app/bf;Landroid/support/v4/app/bl;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0, p1}, Landroid/support/v7/a/aw;->b(Landroid/support/v4/app/bf;Landroid/support/v4/app/bl;)V

    return-void
.end method

.method private static b(Landroid/app/Notification;Landroid/support/v4/app/bl;)V
    .locals 17

    .prologue
    .line 58
    move-object/from16 v0, p1

    iget-object v2, v0, Landroid/support/v4/app/bl;->m:Landroid/support/v4/app/bx;

    instance-of v2, v2, Landroid/support/v7/a/bc;

    if-eqz v2, :cond_0

    .line 59
    move-object/from16 v0, p1

    iget-object v2, v0, Landroid/support/v4/app/bl;->m:Landroid/support/v4/app/bx;

    check-cast v2, Landroid/support/v7/a/bc;

    .line 60
    move-object/from16 v0, p1

    iget-object v4, v0, Landroid/support/v4/app/bl;->a:Landroid/content/Context;

    move-object/from16 v0, p1

    iget-object v5, v0, Landroid/support/v4/app/bl;->b:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget-object v6, v0, Landroid/support/v4/app/bl;->c:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget-object v7, v0, Landroid/support/v4/app/bl;->h:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget v8, v0, Landroid/support/v4/app/bl;->i:I

    move-object/from16 v0, p1

    iget-object v9, v0, Landroid/support/v4/app/bl;->g:Landroid/graphics/Bitmap;

    move-object/from16 v0, p1

    iget-object v10, v0, Landroid/support/v4/app/bl;->n:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget-boolean v11, v0, Landroid/support/v4/app/bl;->l:Z

    move-object/from16 v0, p1

    iget-object v3, v0, Landroid/support/v4/app/bl;->B:Landroid/app/Notification;

    iget-wide v12, v3, Landroid/app/Notification;->when:J

    move-object/from16 v0, p1

    iget-object v14, v0, Landroid/support/v4/app/bl;->u:Ljava/util/ArrayList;

    iget-boolean v15, v2, Landroid/support/v7/a/bc;->c:Z

    iget-object v0, v2, Landroid/support/v7/a/bc;->h:Landroid/app/PendingIntent;

    move-object/from16 v16, v0

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v16}, Landroid/support/v7/a/be;->a(Landroid/app/Notification;Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILandroid/graphics/Bitmap;Ljava/lang/CharSequence;ZJLjava/util/List;ZLandroid/app/PendingIntent;)V

    .line 66
    :cond_0
    return-void
.end method

.method private static b(Landroid/support/v4/app/bf;Landroid/support/v4/app/bl;)V
    .locals 18

    .prologue
    .line 45
    move-object/from16 v0, p1

    iget-object v2, v0, Landroid/support/v4/app/bl;->m:Landroid/support/v4/app/bx;

    instance-of v2, v2, Landroid/support/v7/a/bc;

    if-eqz v2, :cond_0

    .line 46
    move-object/from16 v0, p1

    iget-object v2, v0, Landroid/support/v4/app/bl;->m:Landroid/support/v4/app/bx;

    check-cast v2, Landroid/support/v7/a/bc;

    .line 47
    move-object/from16 v0, p1

    iget-object v4, v0, Landroid/support/v4/app/bl;->a:Landroid/content/Context;

    move-object/from16 v0, p1

    iget-object v5, v0, Landroid/support/v4/app/bl;->b:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget-object v6, v0, Landroid/support/v4/app/bl;->c:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget-object v7, v0, Landroid/support/v4/app/bl;->h:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget v8, v0, Landroid/support/v4/app/bl;->i:I

    move-object/from16 v0, p1

    iget-object v9, v0, Landroid/support/v4/app/bl;->g:Landroid/graphics/Bitmap;

    move-object/from16 v0, p1

    iget-object v10, v0, Landroid/support/v4/app/bl;->n:Ljava/lang/CharSequence;

    move-object/from16 v0, p1

    iget-boolean v11, v0, Landroid/support/v4/app/bl;->l:Z

    move-object/from16 v0, p1

    iget-object v3, v0, Landroid/support/v4/app/bl;->B:Landroid/app/Notification;

    iget-wide v12, v3, Landroid/app/Notification;->when:J

    move-object/from16 v0, p1

    iget-object v14, v0, Landroid/support/v4/app/bl;->u:Ljava/util/ArrayList;

    iget-object v15, v2, Landroid/support/v7/a/bc;->a:[I

    iget-boolean v0, v2, Landroid/support/v7/a/bc;->c:Z

    move/from16 v16, v0

    iget-object v0, v2, Landroid/support/v7/a/bc;->h:Landroid/app/PendingIntent;

    move-object/from16 v17, v0

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v17}, Landroid/support/v7/a/be;->a(Landroid/support/v4/app/bf;Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILandroid/graphics/Bitmap;Ljava/lang/CharSequence;ZJLjava/util/List;[IZLandroid/app/PendingIntent;)V

    .line 54
    :cond_0
    return-void
.end method

.method static synthetic b(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0, p1}, Landroid/support/v7/a/aw;->c(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V

    return-void
.end method

.method private static c(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V
    .locals 2

    .prologue
    .line 35
    instance-of v0, p1, Landroid/support/v7/a/bc;

    if-eqz v0, :cond_0

    .line 36
    check-cast p1, Landroid/support/v7/a/bc;

    .line 37
    iget-object v1, p1, Landroid/support/v7/a/bc;->a:[I

    iget-object v0, p1, Landroid/support/v7/a/bc;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    if-eqz v0, :cond_1

    iget-object v0, p1, Landroid/support/v7/a/bc;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat$Token;->a()Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {p0, v1, v0}, Landroid/support/v7/a/bd;->a(Landroid/support/v4/app/bf;[ILjava/lang/Object;)V

    .line 41
    :cond_0
    return-void

    .line 37
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
