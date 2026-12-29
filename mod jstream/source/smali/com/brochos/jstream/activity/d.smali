.class Lcom/brochos/jstream/activity/d;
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
    .line 292
    iput-object p1, p0, Lcom/brochos/jstream/activity/d;->a:Lcom/brochos/jstream/activity/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .prologue
    .line 295
    iget-object v0, p0, Lcom/brochos/jstream/activity/d;->a:Lcom/brochos/jstream/activity/HomeActivity;

    const-string v1, "UI Action"

    const-string v2, "Disclaimer Result"

    const-string v3, "Yes"

    invoke-static {v0, v1, v2, v3}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    iget-object v0, p0, Lcom/brochos/jstream/activity/d;->a:Lcom/brochos/jstream/activity/HomeActivity;

    iget-object v0, v0, Lcom/brochos/jstream/activity/HomeActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 297
    const-string v1, "disclaimerV2"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 298
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 299
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 300
    return-void
.end method
