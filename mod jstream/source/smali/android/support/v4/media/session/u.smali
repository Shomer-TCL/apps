.class Landroid/support/v4/media/session/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/media/session/ad;


# instance fields
.field final synthetic a:Landroid/support/v4/media/session/n;

.field final synthetic b:Landroid/support/v4/media/session/s;


# direct methods
.method constructor <init>(Landroid/support/v4/media/session/s;Landroid/support/v4/media/session/n;)V
    .locals 0

    .prologue
    .line 1095
    iput-object p1, p0, Landroid/support/v4/media/session/u;->b:Landroid/support/v4/media/session/s;

    iput-object p2, p0, Landroid/support/v4/media/session/u;->a:Landroid/support/v4/media/session/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)V
    .locals 1

    .prologue
    .line 1118
    iget-object v0, p0, Landroid/support/v4/media/session/u;->a:Landroid/support/v4/media/session/n;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/media/session/n;->b(J)V

    .line 1119
    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .locals 2

    .prologue
    .line 1113
    iget-object v0, p0, Landroid/support/v4/media/session/u;->a:Landroid/support/v4/media/session/n;

    invoke-static {p1}, Landroid/support/v4/media/RatingCompat;->a(Ljava/lang/Object;)Landroid/support/v4/media/RatingCompat;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/n;->a(Landroid/support/v4/media/RatingCompat;)V

    .line 1114
    return-void
.end method
