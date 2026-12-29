.class Lcom/brochos/jstream/activity/l;
.super Landroid/support/v4/view/do;
.source "SourceFile"


# instance fields
.field final synthetic a:Landroid/support/v7/a/a;

.field final synthetic b:Lcom/brochos/jstream/activity/StationActivity;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/activity/StationActivity;Landroid/support/v7/a/a;)V
    .locals 0

    .prologue
    .line 70
    iput-object p1, p0, Lcom/brochos/jstream/activity/l;->b:Lcom/brochos/jstream/activity/StationActivity;

    iput-object p2, p0, Lcom/brochos/jstream/activity/l;->a:Landroid/support/v7/a/a;

    invoke-direct {p0}, Landroid/support/v4/view/do;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lcom/brochos/jstream/activity/l;->b:Lcom/brochos/jstream/activity/StationActivity;
    invoke-static {v0, p1}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V

    .line 74
    return-void
.end method
