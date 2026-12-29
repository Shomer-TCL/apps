.class Lcom/brochos/jstream/activity/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/brochos/jstream/activity/PrefActivity;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/activity/PrefActivity;)V
    .locals 0

    .prologue
    .line 185
    iput-object p1, p0, Lcom/brochos/jstream/activity/k;->a:Lcom/brochos/jstream/activity/PrefActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .prologue
    .line 188
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 189
    return-void
.end method
