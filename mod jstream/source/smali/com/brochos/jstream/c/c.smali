.class Lcom/brochos/jstream/c/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/widget/ay;


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/util/concurrent/ConcurrentHashMap;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/brochos/jstream/c/b;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/c/b;Landroid/content/Context;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 79
    iput-object p1, p0, Lcom/brochos/jstream/c/c;->d:Lcom/brochos/jstream/c/b;

    iput-object p2, p0, Lcom/brochos/jstream/c/c;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/brochos/jstream/c/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p4, p0, Lcom/brochos/jstream/c/c;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/database/Cursor;I)Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 82
    if-nez p1, :cond_0

    .line 83
    iget-object v1, p0, Lcom/brochos/jstream/c/c;->a:Landroid/content/Context;

    const-string v2, "Major error in svv 223940"

    invoke-static {v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    .line 122
    :goto_0
    return v0

    .line 86
    :cond_0
    if-nez p2, :cond_1

    .line 87
    iget-object v1, p0, Lcom/brochos/jstream/c/c;->a:Landroid/content/Context;

    const-string v2, "Major error in svv 223941"

    invoke-static {v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 91
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    .line 114
    :sswitch_0
    iget-object v2, p0, Lcom/brochos/jstream/c/c;->c:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/brochos/jstream/c/c;->c:Ljava/lang/String;

    invoke-interface {p2, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 115
    const v0, 0x7f0d0004

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_1
    move v0, v1

    .line 119
    goto :goto_0

    .line 93
    :sswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p2, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " kbps"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move v0, v1

    .line 95
    goto :goto_0

    .line 98
    :sswitch_2
    invoke-interface {p2, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 99
    if-nez v0, :cond_2

    const-string v0, "NONE"

    .line 100
    :cond_2
    const/4 v2, 0x0

    .line 102
    iget-object v3, p0, Lcom/brochos/jstream/c/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v3, :cond_3

    .line 103
    iget-object v0, p0, Lcom/brochos/jstream/c/c;->a:Landroid/content/Context;

    const-string v3, "Major error in svv 223942a"

    invoke-static {v0, v3}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    move-object v0, v2

    .line 109
    :goto_2
    if-eqz v0, :cond_4

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    move v0, v1

    .line 111
    goto :goto_0

    .line 106
    :cond_3
    iget-object v2, p0, Lcom/brochos/jstream/c/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_2

    .line 110
    :cond_4
    check-cast p1, Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 117
    :cond_5
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 91
    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0e0058 -> :sswitch_0
        0x7f0e007f -> :sswitch_1
        0x7f0e0080 -> :sswitch_2
    .end sparse-switch
.end method
