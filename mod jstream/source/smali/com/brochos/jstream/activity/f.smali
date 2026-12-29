.class Lcom/brochos/jstream/activity/f;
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
    .line 326
    iput-object p1, p0, Lcom/brochos/jstream/activity/f;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 329
    iget-object v0, p0, Lcom/brochos/jstream/activity/f;->a:Lcom/brochos/jstream/activity/HomeActivity;

    iget-object v0, v0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 330
    const-string v1, "disclaimerV2"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 331
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 332
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 333
    return-void
.end method
