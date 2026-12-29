.class Landroid/support/v7/a/bb;
.super Landroid/support/v4/app/bm;
.source "SourceFile"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 117
    invoke-direct {p0}, Landroid/support/v4/app/bm;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v7/a/ax;)V
    .locals 0

    .prologue
    .line 117
    invoke-direct {p0}, Landroid/support/v7/a/bb;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v4/app/bl;Landroid/support/v4/app/bf;)Landroid/app/Notification;
    .locals 1

    .prologue
    .line 122
    iget-object v0, p1, Landroid/support/v4/app/bl;->m:Landroid/support/v4/app/bx;

    invoke-static {p2, v0}, Landroid/support/v7/a/aw;->b(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V

    .line 123
    invoke-interface {p2}, Landroid/support/v4/app/bf;->b()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method
