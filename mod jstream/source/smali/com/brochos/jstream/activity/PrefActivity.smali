.class public Lcom/brochos/jstream/activity/PrefActivity;
.super Landroid/preference/PreferenceActivity;
.source "SourceFile"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field private shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
.field private shomerTheme:I
.field private a:Landroid/content/SharedPreferences;

.field private b:Landroid/preference/Preference;

.field private c:Landroid/preference/Preference;

.field private d:Landroid/support/v7/a/x;

.field private e:Landroid/preference/Preference;

.field private f:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method private static a(Landroid/preference/Preference;I)V
    .locals 1

    .prologue
    .line 64
    packed-switch p1, :pswitch_data_0

    .line 75
    :goto_0
    :pswitch_0
    return-void

    .line 66
    :pswitch_1
    const-string v0, "No Lock"

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 69
    :pswitch_2
    const-string v0, "Portrait Lock"

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 72
    :pswitch_3
    const-string v0, "Landscape Lock"

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 64
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private a(Landroid/preference/Preference;J)V
    .locals 6

    .prologue
    .line 125
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p2

    .line 126
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 127
    const v0, 0x7f070027

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 155
    :goto_0
    return-void

    .line 131
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 132
    new-instance v2, Ljava/lang/StringBuilder;

    const v3, 0x7f070027

    invoke-virtual {p0, v3}, Lcom/brochos/jstream/activity/PrefActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    const-string v3, " ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    const-wide/16 v4, 0x0

    cmp-long v3, v0, v4

    if-nez v3, :cond_1

    .line 135
    const-string v0, "now"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :goto_1
    const/16 v0, 0x5d

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 137
    :cond_1
    const-wide/16 v4, 0x3c

    cmp-long v3, v0, v4

    if-gez v3, :cond_2

    .line 138
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " seconds ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 140
    :cond_2
    const-wide/16 v4, 0xe10

    cmp-long v3, v0, v4

    if-gez v3, :cond_3

    .line 141
    const-wide/16 v4, 0x3c

    div-long/2addr v0, v4

    .line 142
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " minutes ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 144
    :cond_3
    const-wide/32 v4, 0x15180

    cmp-long v3, v0, v4

    if-gez v3, :cond_4

    .line 145
    const-wide/16 v4, 0xe10

    div-long/2addr v0, v4

    .line 146
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hours ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 149
    :cond_4
    const-wide/32 v4, 0x15180

    div-long/2addr v0, v4

    .line 150
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " days ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method

.method private b()Landroid/support/v7/a/x;
    .locals 1

    .prologue
    .line 318
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->d:Landroid/support/v7/a/x;

    if-nez v0, :cond_0

    .line 319
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/support/v7/a/x;->a(Landroid/app/Activity;Landroid/support/v7/a/w;)Landroid/support/v7/a/x;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->d:Landroid/support/v7/a/x;

    .line 321
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->d:Landroid/support/v7/a/x;

    return-object v0
.end method


# virtual methods
.method public a()Landroid/support/v7/a/a;
    .locals 1

    .prologue
    .line 244
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->a()Landroid/support/v7/a/a;

    move-result-object v0

    return-object v0
.end method

.method public addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .prologue
    .line 273
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/support/v7/a/x;->b(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    return-void
.end method

.method public getMenuInflater()Landroid/view/MenuInflater;
    .locals 1

    .prologue
    .line 253
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->b()Landroid/view/MenuInflater;

    move-result-object v0

    return-object v0
.end method

.method public invalidateOptionsMenu()V
    .locals 1

    .prologue
    .line 314
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->e()V

    .line 315
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .prologue
    .line 290
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 291
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/a/x;->a(Landroid/content/res/Configuration;)V

    .line 292
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->apply(Landroid/app/Activity;)I
    move-result v0
    iput v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->shomerTheme:I

    .line 79
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->g()V

    .line 80
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/a/x;->a(Landroid/os/Bundle;)V

    .line 82
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 83
    const v0, 0x7f050003

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->addPreferencesFromResource(I)V

    .line 85
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;)V

    .line 87
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    .line 89
    const-string v0, "orientLock"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 90
    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 91
    iget-object v1, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v2, "orientLock"

    const-string v3, "0"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 92
    invoke-static {v0, v1}, Lcom/brochos/jstream/activity/PrefActivity;->a(Landroid/preference/Preference;I)V

    .line 94
    const-string v0, "lastUpdate"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->b:Landroid/preference/Preference;

    .line 95
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->b:Landroid/preference/Preference;

    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 96
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->b:Landroid/preference/Preference;

    iget-object v1, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v2, "lastUpdate"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-direct {p0, v0, v2, v3}, Lcom/brochos/jstream/activity/PrefActivity;->a(Landroid/preference/Preference;J)V

    .line 98
    const-string v0, "disclaimer"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->c:Landroid/preference/Preference;

    .line 99
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->c:Landroid/preference/Preference;

    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 101
    const-string v0, "version"

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->e:Landroid/preference/Preference;

    .line 102
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->e:Landroid/preference/Preference;

    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 103
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->e:Landroid/preference/Preference;

    const-string v1, "2.1.7"

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 106
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 4

    .prologue
    .line 179
    packed-switch p1, :pswitch_data_0

    .line 194
    const/4 v0, 0x0

    .line 196
    :goto_0
    return-object v0

    .line 181
    :pswitch_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 182
    const v1, 0x7f070015

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/PrefActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Okay"

    new-instance v3, Lcom/brochos/jstream/activity/k;

    invoke-direct {v3, p0}, Lcom/brochos/jstream/activity/k;-><init>(Lcom/brochos/jstream/activity/PrefActivity;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 191
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    goto :goto_0

    .line 179
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 309
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    .line 310
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->f()V

    .line 311
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .prologue
    .line 109
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 114
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_0
    return v0

    .line 111
    :pswitch_0
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/PrefActivity;->finish()V

    .line 112
    const/4 v0, 0x1

    goto :goto_0

    .line 109
    nop

    :pswitch_data_0
    .packed-switch 0x102002c
        :pswitch_0
    .end packed-switch
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 232
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onPause()V
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :shomer_no_pending_key
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :shomer_no_pending_key


    .line 233
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 234
    return-void
.end method

.method protected onPostCreate(Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 239
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onPostCreate(Landroid/os/Bundle;)V

    .line 240
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/a/x;->b(Landroid/os/Bundle;)V

    .line 241
    return-void
.end method

.method protected onPostResume()V
    .locals 1

    .prologue
    .line 278
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onPostResume()V

    .line 279
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->d()V

    .line 280
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .prologue
    .line 119
    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 120
    invoke-static {p1, v0}, Lcom/brochos/jstream/activity/PrefActivity;->a(Landroid/preference/Preference;I)V

    .line 121
    const/4 v0, 0x1

    return v0
.end method

.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 158
    invoke-virtual {p1}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    .line 159
    const-string v1, "lastUpdate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 160
    const-string v0, "UI Action"

    const-string v1, "Button Press"

    const-string v2, "Force Update"

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/brochos/jstream/UpdateService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 162
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/PrefActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 174
    :cond_0
    :goto_0
    return v3

    .line 164
    :cond_1
    const-string v1, "disclaimer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 165
    const-string v0, "UI Action"

    const-string v1, "Button Press"

    const-string v2, "Show Disclaimer"

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-virtual {p0, v3}, Lcom/brochos/jstream/activity/PrefActivity;->showDialog(I)V

    goto :goto_0

    .line 168
    :cond_2
    const-string v1, "version"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    iget v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->f:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    .line 170
    const/4 v0, 0x0

    iput v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->f:I

    goto :goto_0
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 226
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    iget v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->shomerTheme:I
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/ShomerTheme;->refresh(Landroid/app/Activity;I)V


    .line 227
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 228
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 200
    if-nez p2, :cond_1

    .line 222
    :cond_0
    :goto_0
    return-void

    .line 204
    :cond_1
    const-string v0, "shomerTheme"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :shomer_not_theme
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getListView()Landroid/widget/ListView;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V
    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    return-void
    :shomer_not_theme
    const-string v0, "lastUpdate"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 205
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->b:Landroid/preference/Preference;

    iget-object v1, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v2, "lastUpdate"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-direct {p0, v0, v2, v3}, Lcom/brochos/jstream/activity/PrefActivity;->a(Landroid/preference/Preference;J)V

    goto :goto_0

    .line 207
    :cond_2
    const-string v0, "useNative"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 208
    const-string v0, "Settings"

    const-string v1, "Native Method"

    iget-object v2, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v3, "useNative"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 210
    :cond_3
    const-string v0, "useOld"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 211
    const-string v0, "Settings"

    const-string v1, "Low-level Method"

    iget-object v2, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v3, "useOld"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 213
    :cond_4
    const-string v0, "orientLock"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 214
    const-string v0, "Settings"

    const-string v1, "Orientation Lock"

    iget-object v2, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v3, "orientLock"

    const-string v4, "0"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 216
    :cond_5
    const-string v0, "resumeCall"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 217
    const-string v0, "Settings"

    const-string v1, "Resume Call"

    iget-object v2, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v3, "resumeCall"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 219
    :cond_6
    const-string v0, "onlyWifi"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 220
    const-string v0, "Settings"

    const-string v1, "Wifi Lock"

    iget-object v2, p0, Lcom/brochos/jstream/activity/PrefActivity;->a:Landroid/content/SharedPreferences;

    const-string v3, "onlyWifi"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method protected onStart()V
    .locals 0

    .prologue
    .line 296
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onStart()V

    .line 297
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->a(Landroid/app/Activity;)V

    .line 298
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 302
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onStop()V

    .line 303
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/a/x;->c()V

    .line 304
    invoke-static {p0}, Lcom/brochos/jstream/f/a;->b(Landroid/app/Activity;)V

    .line 305
    return-void
.end method

.method protected onTitleChanged(Ljava/lang/CharSequence;I)V
    .locals 1

    .prologue
    .line 284
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceActivity;->onTitleChanged(Ljava/lang/CharSequence;I)V

    .line 285
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/a/x;->a(Ljava/lang/CharSequence;)V

    .line 286
    return-void
.end method

.method public setContentView(I)V
    .locals 1

    .prologue
    .line 258
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/a/x;->a(I)V

    .line 259
    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 263
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/a/x;->a(Landroid/view/View;)V

    .line 264
    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .prologue
    .line 268
    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/support/v7/a/x;->a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-nez v0, :ready
    new-instance v0, Lcom/brochos/jstream/activity/ShomerSoftKeys;
    invoke-direct {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;-><init>()V
    iput-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    :ready
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, 0
    invoke-static {v1, v2}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->kind(IZ)I
    move-result v1
    const/4 v2, 0x2
    if-eq v1, v2, :class_done
    const/4 v1, 0x0
    :class_done
    invoke-virtual {v0, p1, v1}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->track(Landroid/view/KeyEvent;I)I
    move-result v1
    if-ltz v1, :pass
    if-eqz v1, :consume
    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V
    :consume
    const/4 v0, 0x1
    return v0
    :pass
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onWindowFocusChanged(Z)V
    if-nez p1, :done
    iget-object v0, p0, Lcom/brochos/jstream/activity/PrefActivity;->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method
