.class Lcom/brochos/jstream/streamer/m;
.super Landroid/telephony/PhoneStateListener;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/brochos/jstream/streamer/Streamer;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/streamer/Streamer;)V
    .locals 0

    .prologue
    .line 195
    iput-object p1, p0, Lcom/brochos/jstream/streamer/m;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 3

    .prologue
    .line 198
    packed-switch p1, :pswitch_data_0

    .line 207
    :goto_0
    return-void

    .line 201
    :pswitch_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/m;->a:Lcom/brochos/jstream/streamer/Streamer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/brochos/jstream/streamer/Streamer;->a(ZZ)V

    goto :goto_0

    .line 204
    :pswitch_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/m;->a:Lcom/brochos/jstream/streamer/Streamer;

    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/Streamer;->a()V

    goto :goto_0

    .line 198
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
