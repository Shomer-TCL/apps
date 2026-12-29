.class public Lcom/brochos/jstream/f/k;
.super Landroid/support/v4/widget/aw;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V
    .locals 0

    .prologue
    .line 16
    invoke-direct/range {p0 .. p6}, Landroid/support/v4/widget/aw;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    .line 17
    return-void
.end method


# virtual methods
.method public getItemId(I)J
    .locals 2

    .prologue
    .line 24
    :try_start_0
    invoke-super {p0, p1}, Landroid/support/v4/widget/aw;->getItemId(I)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v0

    .line 27
    :goto_0
    return-wide v0

    .line 25
    :catch_0
    move-exception v0

    .line 27
    const-wide/16 v0, 0x0

    goto :goto_0
.end method
