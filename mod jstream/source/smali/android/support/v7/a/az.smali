.class Landroid/support/v7/a/az;
.super Landroid/support/v4/app/bm;
.source "SourceFile"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 95
    invoke-direct {p0}, Landroid/support/v4/app/bm;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v7/a/ax;)V
    .locals 0

    .prologue
    .line 95
    invoke-direct {p0}, Landroid/support/v7/a/az;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v4/app/bl;Landroid/support/v4/app/bf;)Landroid/app/Notification;
    .locals 1

    .prologue
    .line 100
    invoke-static {p2, p1}, Landroid/support/v7/a/aw;->a(Landroid/support/v4/app/bf;Landroid/support/v4/app/bl;)V

    .line 101
    invoke-interface {p2}, Landroid/support/v4/app/bf;->b()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method
