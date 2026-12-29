.class public Lcom/brochos/jstream/activity/m;
.super Landroid/support/v4/app/ah;
.source "SourceFile"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/support/v4/app/x;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 228
    invoke-direct {p0, p1}, Landroid/support/v4/app/ah;-><init>(Landroid/support/v4/app/x;)V

    .line 229
    iput-object p3, p0, Lcom/brochos/jstream/activity/m;->b:Ljava/lang/String;

    .line 230
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/m;->a:Landroid/content/Context;

    .line 231
    return-void
.end method


# virtual methods
.method public a(I)Landroid/support/v4/app/n;
    .locals 2

    .prologue
    .line 236
    packed-switch p1, :pswitch_data_0

    .line 244
    const/4 v0, 0x0

    .line 246
    :goto_0
    return-object v0

    .line 238
    :pswitch_0
    const/4 v0, 0x1

    .line 246
    :goto_1
    iget-object v1, p0, Lcom/brochos/jstream/activity/m;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/brochos/jstream/c/b;->a(ILjava/lang/String;)Lcom/brochos/jstream/c/b;

    move-result-object v0

    goto :goto_0

    .line 241
    :pswitch_1
    const/4 v0, 0x2

    .line 242
    goto :goto_1

    .line 236
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public b()I
    .locals 1

    .prologue
    .line 251
    const/4 v0, 0x2

    return v0
.end method

.method public c(I)Ljava/lang/CharSequence;
    .locals 2

    .prologue
    .line 256
    packed-switch p1, :pswitch_data_0

    .line 262
    invoke-super {p0, p1}, Landroid/support/v4/app/ah;->c(I)Ljava/lang/CharSequence;

    move-result-object v0

    :goto_0
    return-object v0

    .line 258
    :pswitch_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/m;->a:Landroid/content/Context;

    const v1, 0x7f07001c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 260
    :pswitch_1
    iget-object v0, p0, Lcom/brochos/jstream/activity/m;->a:Landroid/content/Context;

    const v1, 0x7f07001d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 256
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
