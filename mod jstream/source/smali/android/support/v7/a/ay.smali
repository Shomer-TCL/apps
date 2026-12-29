.class public Landroid/support/v7/a/ay;
.super Landroid/support/v4/app/bl;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 78
    invoke-direct {p0, p1}, Landroid/support/v4/app/bl;-><init>(Landroid/content/Context;)V

    .line 79
    return-void
.end method


# virtual methods
.method protected b()Landroid/support/v4/app/bm;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 83
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 84
    new-instance v0, Landroid/support/v7/a/bb;

    invoke-direct {v0, v2}, Landroid/support/v7/a/bb;-><init>(Landroid/support/v7/a/ax;)V

    .line 90
    :goto_0
    return-object v0

    .line 85
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1

    .line 86
    new-instance v0, Landroid/support/v7/a/ba;

    invoke-direct {v0, v2}, Landroid/support/v7/a/ba;-><init>(Landroid/support/v7/a/ax;)V

    goto :goto_0

    .line 87
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_2

    .line 88
    new-instance v0, Landroid/support/v7/a/az;

    invoke-direct {v0, v2}, Landroid/support/v7/a/az;-><init>(Landroid/support/v7/a/ax;)V

    goto :goto_0

    .line 90
    :cond_2
    invoke-super {p0}, Landroid/support/v4/app/bl;->b()Landroid/support/v4/app/bm;

    move-result-object v0

    goto :goto_0
.end method
