.class Lcom/brochos/jstream/activity/c;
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
    .line 303
    iput-object p1, p0, Lcom/brochos/jstream/activity/c;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .prologue
    .line 306
    iget-object v0, p0, Lcom/brochos/jstream/activity/c;->a:Lcom/brochos/jstream/activity/HomeActivity;

    const-string v1, "UI Action"

    const-string v2, "Disclaimer Result"

    const-string v3, "No"

    invoke-static {v0, v1, v2, v3}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    iget-object v0, p0, Lcom/brochos/jstream/activity/c;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-virtual {v0}, Lcom/brochos/jstream/activity/HomeActivity;->finish()V

    .line 308
    return-void
.end method
