.class public Lcom/brochos/jstream/activity/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Landroid/graphics/Bitmap;

.field public e:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 676
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 677
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/brochos/jstream/activity/h;->a:Z

    .line 678
    iput-object p1, p0, Lcom/brochos/jstream/activity/h;->b:Ljava/lang/String;

    .line 679
    iput-object p2, p0, Lcom/brochos/jstream/activity/h;->c:Ljava/lang/String;

    .line 680
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/brochos/jstream/activity/h;->e:J

    .line 681
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2

    .prologue
    .line 671
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 672
    iput-boolean p1, p0, Lcom/brochos/jstream/activity/h;->a:Z

    .line 673
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/brochos/jstream/activity/h;->e:J

    .line 674
    return-void
.end method


# virtual methods
.method public a()Z
    .locals 4

    .prologue
    .line 684
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/brochos/jstream/activity/h;->e:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x1b7740

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
