.class Landroid/support/v7/a/ba;
.super Landroid/support/v4/app/bm;
.source "SourceFile"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 105
    invoke-direct {p0}, Landroid/support/v4/app/bm;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v7/a/ax;)V
    .locals 0

    .prologue
    .line 105
    invoke-direct {p0}, Landroid/support/v7/a/ba;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v4/app/bl;Landroid/support/v4/app/bf;)Landroid/app/Notification;
    .locals 1

    .prologue
    .line 110
    invoke-static {p2, p1}, Landroid/support/v7/a/aw;->a(Landroid/support/v4/app/bf;Landroid/support/v4/app/bl;)V

    .line 111
    invoke-interface {p2}, Landroid/support/v4/app/bf;->b()Landroid/app/Notification;

    move-result-object v0

    .line 112
    invoke-static {v0, p1}, Landroid/support/v7/a/aw;->a(Landroid/app/Notification;Landroid/support/v4/app/bl;)V

    .line 113
    return-object v0
.end method
