.class Lcom/brochos/jstream/activity/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/brochos/jstream/activity/HomeActivity;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/activity/HomeActivity;)V
    .locals 0

    .prologue
    .line 336
    iput-object p1, p0, Lcom/brochos/jstream/activity/e;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .prologue
    .line 339
    iget-object v0, p0, Lcom/brochos/jstream/activity/e;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-virtual {v0}, Lcom/brochos/jstream/activity/HomeActivity;->finish()V

    .line 340
    return-void
.end method
