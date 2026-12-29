.class public Lcom/brochos/jstream/activity/FavsActivity;
.super Lcom/brochos/jstream/activity/a;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/brochos/jstream/d/c;


# static fields
.field private static final k:[I


# instance fields
.field private shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
.field public j:Ljava/util/concurrent/ConcurrentHashMap;

.field private l:Lcom/brochos/jstream/activity/b;

.field private m:Lcom/brochos/jstream/b;

.field private n:I

.field private o:[Landroid/widget/TextView;

.field private p:[Landroid/widget/TextView;

.field private q:[Lcom/brochos/jstream/Station;

.field private r:Landroid/view/View;

.field private s:Lcom/brochos/jstream/d/b;

.field private t:Lcom/brochos/jstream/Station;

.field private u:I

.field private v:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 38
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/brochos/jstream/activity/FavsActivity;->k:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0e005b
        0x7f0e005c
        0x7f0e005d
        0x7f0e005e
        0x7f0e005f
        0x7f0e0060
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/brochos/jstream/activity/a;-><init>()V

    .line 39
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 50
    const/4 v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->v:I

    .line 341
    return-void
.end method

.method static synthetic a(Lcom/brochos/jstream/activity/FavsActivity;Lcom/brochos/jstream/activity/b;)Lcom/brochos/jstream/activity/b;
    .locals 0

    .prologue
    .line 33
    iput-object p1, p0, Lcom/brochos/jstream/activity/FavsActivity;->l:Lcom/brochos/jstream/activity/b;

    return-object p1
.end method

.method private o()V
    .locals 5

    .prologue
    const v4, 0x7f03001e

    const v3, 0x7f03001d

    .line 110
    const/4 v0, 0x0

    .line 111
    iget v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    if-ne v1, v3, :cond_1

    .line 112
    const-string v0, "UI Action"

    const-string v1, "Favorite Layout"

    const-string v2, "Switch 1"

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    iput v4, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    .line 114
    invoke-direct {p0}, Lcom/brochos/jstream/activity/FavsActivity;->p()V

    .line 115
    const/4 v0, 0x2

    .line 122
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "favView"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 123
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->invalidateOptionsMenu()V

    .line 124
    return-void

    .line 116
    :cond_1
    iget v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    if-ne v1, v4, :cond_0

    .line 117
    const-string v0, "UI Action"

    const-string v1, "Favorite Layout"

    const-string v2, "Switch 2"

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iput v3, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    .line 119
    invoke-direct {p0}, Lcom/brochos/jstream/activity/FavsActivity;->p()V

    .line 120
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private p()V
    .locals 4

    .prologue
    .line 127
    const/4 v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->v:I

    .line 129
    iget v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/FavsActivity;->setContentView(I)V

    invoke-static {p0}, Lcom/brochos/jstream/activity/FlipMenu;->bind(Landroid/app/Activity;)V
    const v0, 0x7f0e008f
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 131
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/brochos/jstream/activity/FavsActivity;->k:[I

    array-length v0, v0

    if-ge v1, v0, :cond_0

    .line 132
    sget-object v0, Lcom/brochos/jstream/activity/FavsActivity;->k:[I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 133
    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    const v0, 0x7f0e0055

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    add-int/lit8 v3, v1, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object v3, p0, Lcom/brochos/jstream/activity/FavsActivity;->o:[Landroid/widget/TextView;

    const v0, 0x7f0e0056

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    aput-object v0, v3, v1

    .line 136
    iget-object v3, p0, Lcom/brochos/jstream/activity/FavsActivity;->p:[Landroid/widget/TextView;

    const v0, 0x7f0e0057

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    aput-object v0, v3, v1

    .line 131
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 139
    :cond_0
    const v0, 0x7f0e005a

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->r:Landroid/view/View;

    .line 141
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_1

    .line 142
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->n()V

    .line 143
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->m()V

    .line 145
    :cond_1
    return-void
.end method

.method private q()V
    .locals 2

    .prologue
    .line 297
    const/4 v0, 0x2

    iput v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->v:I

    .line 298
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->r:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 299
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->invalidateOptionsMenu()V

    .line 300
    return-void
.end method

.method private r()V
    .locals 2

    .prologue
    .line 303
    const/4 v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->v:I

    .line 304
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->r:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 305
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->invalidateOptionsMenu()V

    .line 306
    return-void
.end method


# virtual methods
.method public a([Lcom/brochos/jstream/Station;)V
    .locals 3

    .prologue
    .line 170
    iput-object p1, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    .line 171
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->t:Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    iget v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->u:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->t:Lcom/brochos/jstream/Station;

    aput-object v2, v0, v1

    .line 174
    :cond_0
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->m()V

    .line 175
    return-void
.end method

.method public c()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 166
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public d(Z)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 100
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    .line 102
    if-eqz p1, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->m()V

    .line 105
    :cond_0
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->c(Z)V

    .line 106
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->b(Z)V

    .line 107
    return-void
.end method

.method public l()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 88
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    if-nez v0, :cond_0

    .line 89
    new-instance v0, Lcom/brochos/jstream/d/b;

    iget-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, p0, v1}, Lcom/brochos/jstream/d/b;-><init>(Lcom/brochos/jstream/d/c;Ljava/util/concurrent/ConcurrentHashMap;)V

    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    .line 90
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    invoke-static {v0}, Lcom/brochos/jstream/f/l;->a(Landroid/os/AsyncTask;)V

    .line 93
    :goto_0
    invoke-virtual {p0, v2}, Lcom/brochos/jstream/activity/FavsActivity;->b(Z)V

    .line 94
    invoke-virtual {p0, v2}, Lcom/brochos/jstream/activity/FavsActivity;->c(Z)V

    .line 96
    :cond_0
    return-void

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/d/b;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public m()V
    .locals 3

    .prologue
    .line 178
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    if-nez v0, :cond_1

    .line 191
    :cond_0
    return-void

    .line 179
    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v0, 0x6

    if-ge v1, v0, :cond_0

    .line 180
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    aget-object v0, v0, v1

    if-eqz v0, :cond_4

    .line 181
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->o:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/brochos/jstream/Station;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->p:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    .line 183
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 184
    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->p:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    :cond_2
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 185
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->p:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 188
    :cond_4
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->o:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    const-string v2, "[Empty]"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method

.method public n()V
    .locals 2

    .prologue
    .line 195
    const v0, 0x7f0e0059

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/brochos/jstream/activity/a;->restoreShomerFocus()V
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-nez v0, :flip_focus_done
    const v0, 0x7f0e005b
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :flip_focus_done
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :flip_focus_done
    .line 196
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .prologue
    .line 240
    invoke-super {p0, p1, p2, p3}, Lcom/brochos/jstream/activity/a;->onActivityResult(IILandroid/content/Intent;)V

    .line 243
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 244
    const-string v0, "station"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/Station;

    .line 245
    new-instance v1, Lcom/brochos/jstream/d/f;

    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->m:Lcom/brochos/jstream/b;

    invoke-direct {v1, v2}, Lcom/brochos/jstream/d/f;-><init>(Lcom/brochos/jstream/b;)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, v2}, Lcom/brochos/jstream/d/f;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 247
    iget-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    if-eqz v1, :cond_1

    .line 248
    iget-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    add-int/lit8 v2, p1, -0x1

    aput-object v0, v1, v2

    .line 249
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->m()V

    .line 256
    :cond_0
    :goto_0
    return-void

    .line 252
    :cond_1
    iput p1, p0, Lcom/brochos/jstream/activity/FavsActivity;->u:I

    .line 253
    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->t:Lcom/brochos/jstream/Station;

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v1, 0x2

    const/4 v0, 0x0

    .line 199
    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    if-nez v2, :cond_0

    .line 236
    :goto_0
    return-void

    .line 202
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 223
    :goto_1
    :pswitch_0
    iget-object v2, p0, Lcom/brochos/jstream/activity/FavsActivity;->q:[Lcom/brochos/jstream/Station;

    aget-object v2, v2, v0

    .line 224
    if-eqz v2, :cond_1

    iget v3, p0, Lcom/brochos/jstream/activity/FavsActivity;->v:I

    if-ne v3, v1, :cond_3

    .line 226
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/brochos/jstream/activity/StationActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 227
    if-eqz v2, :cond_2

    const-string v3, "NowP"

    invoke-virtual {v2}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 228
    :cond_2
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/brochos/jstream/activity/FavsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 207
    :pswitch_1
    const/4 v0, 0x1

    .line 208
    goto :goto_1

    :pswitch_2
    move v0, v1

    .line 211
    goto :goto_1

    .line 213
    :pswitch_3
    const/4 v0, 0x3

    .line 214
    goto :goto_1

    .line 216
    :pswitch_4
    const/4 v0, 0x4

    .line 217
    goto :goto_1

    .line 219
    :pswitch_5
    const/4 v0, 0x5

    goto :goto_1

    .line 231
    :cond_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 232
    const-string v1, "station"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 233
    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/brochos/jstream/activity/FavsActivity;->setResult(ILandroid/content/Intent;)V

    .line 234
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->finish()V

    goto :goto_0

    .line 202
    :pswitch_data_0
    .packed-switch 0x7f0e005b
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 54
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onCreate(Landroid/os/Bundle;)V

    .line 57
    sget-object v0, Lcom/brochos/jstream/activity/FavsActivity;->k:[I

    array-length v0, v0

    .line 59
    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->o:[Landroid/widget/TextView;

    .line 60
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->p:[Landroid/widget/TextView;

    .line 62
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "favView"

    const/4 v2, 0x2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 64
    if-ne v0, v4, :cond_0

    const v0, 0x7f03001d

    iput v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    .line 66
    :goto_0
    invoke-direct {p0}, Lcom/brochos/jstream/activity/FavsActivity;->p()V

    .line 70
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/JStreamApp;

    .line 71
    new-instance v1, Lcom/brochos/jstream/activity/b;

    iget-object v2, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    invoke-direct {v1, p0, v2}, Lcom/brochos/jstream/activity/b;-><init>(Lcom/brochos/jstream/activity/FavsActivity;Lcom/brochos/jstream/b;)V

    iput-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->l:Lcom/brochos/jstream/activity/b;

    .line 72
    iget-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->l:Lcom/brochos/jstream/activity/b;

    new-array v2, v3, [Ljava/lang/Void;

    invoke-virtual {v1, v2}, Lcom/brochos/jstream/activity/b;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 73
    iget-object v0, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->m:Lcom/brochos/jstream/b;

    .line 76
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 77
    if-nez v0, :cond_1

    .line 79
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->l()V

    .line 84
    :goto_1
    invoke-virtual {p0, v3}, Lcom/brochos/jstream/activity/FavsActivity;->setResult(I)V

    .line 85
    return-void

    .line 65
    :cond_0
    const v0, 0x7f03001e

    iput v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    goto :goto_0

    .line 81
    :cond_1
    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->j:Ljava/util/concurrent/ConcurrentHashMap;

    goto :goto_1
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 310
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 311
    const/high16 v1, 0x7f0f0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 312
    const/4 v0, 0x1

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 149
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onDestroy()V

    .line 153
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->l:Lcom/brochos/jstream/activity/b;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->l:Lcom/brochos/jstream/activity/b;

    iput-object v1, v0, Lcom/brochos/jstream/activity/b;->a:Lcom/brochos/jstream/activity/FavsActivity;

    .line 155
    iput-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->l:Lcom/brochos/jstream/activity/b;

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    if-eqz v0, :cond_1

    .line 159
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    iput-object v1, v0, Lcom/brochos/jstream/d/b;->a:Lcom/brochos/jstream/d/c;

    .line 160
    iput-object v1, p0, Lcom/brochos/jstream/activity/FavsActivity;->s:Lcom/brochos/jstream/d/b;

    .line 162
    :cond_1
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 318
    packed-switch p1, :pswitch_data_0

    .line 338
    invoke-super {p0, p1, p2}, Lcom/brochos/jstream/activity/a;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    :goto_0
    return v0

    .line 320
    :pswitch_0
    const v1, 0x7f0e005b

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 323
    :pswitch_1
    const v1, 0x7f0e005c

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 326
    :pswitch_2
    const v1, 0x7f0e005d

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 329
    :pswitch_3
    const v1, 0x7f0e005e

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 332
    :pswitch_4
    const v1, 0x7f0e005f

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 335
    :pswitch_5
    const v1, 0x7f0e0060

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 318
    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 260
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    .line 274
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_0
    return v0

    .line 262
    :sswitch_0
    invoke-direct {p0}, Lcom/brochos/jstream/activity/FavsActivity;->o()V

    goto :goto_0

    .line 265
    :sswitch_1
    invoke-direct {p0}, Lcom/brochos/jstream/activity/FavsActivity;->q()V

    goto :goto_0

    .line 268
    :sswitch_2
    invoke-direct {p0}, Lcom/brochos/jstream/activity/FavsActivity;->r()V

    goto :goto_0

    .line 271
    :sswitch_3
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->finish()V

    goto :goto_0

    .line 260
    nop

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_3
        0x7f0e0086 -> :sswitch_0
        0x7f0e0087 -> :sswitch_1
        0x7f0e0088 -> :sswitch_2
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 7

    .prologue
    const v6, 0x7f0e0088

    const v5, 0x7f0e0087

    const v4, 0x7f0e0086

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 280
    iget v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->v:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 281
    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 282
    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 288
    :goto_0
    iget v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    const v1, 0x7f03001d

    if-ne v0, v1, :cond_2

    .line 289
    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x7f070028

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 293
    :cond_0
    :goto_1
    return v2

    .line 284
    :cond_1
    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 285
    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 290
    :cond_2
    iget v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->n:I

    const v1, 0x7f03001e

    if-ne v0, v1, :cond_0

    .line 291
    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x7f070026

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    goto :goto_1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-nez v0, :ready
    new-instance v0, Lcom/brochos/jstream/activity/ShomerSoftKeys;
    invoke-direct {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;-><init>()V
    iput-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    :ready
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, 0
    invoke-static {v1, v2}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->kind(IZ)I
    move-result v1
    invoke-virtual {v0, p1, v1}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->track(Landroid/view/KeyEvent;I)I
    move-result v1
    if-ltz v1, :pass
    if-eqz v1, :consume
    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->shomerSoftAction(I)V
    :consume
    const/4 v0, 0x1
    return v0
    :pass
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onWindowFocusChanged(Z)V
    if-nez p1, :done
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method

.method protected onPause()V
    .locals 1
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onPause()V
    iget-object v0, p0, Lcom/brochos/jstream/activity/FavsActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method

.method public shomerSoftAction(I)V
    .locals 2
    const/4 v0, 0x1
    if-ne p1, v0, :back
    const v0, 0x7f0e008f
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z
    return-void
    :back
    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V
    :done
    return-void
.end method
