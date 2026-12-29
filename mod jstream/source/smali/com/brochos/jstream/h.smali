.class final Lcom/brochos/jstream/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Parcel;)Lcom/brochos/jstream/Station;
    .locals 2

    .prologue
    .line 15
    new-instance v0, Lcom/brochos/jstream/Station;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/brochos/jstream/Station;-><init>(Landroid/os/Parcel;Lcom/brochos/jstream/h;)V

    return-object v0
.end method

.method public a(I)[Lcom/brochos/jstream/Station;
    .locals 1

    .prologue
    .line 19
    new-array v0, p1, [Lcom/brochos/jstream/Station;

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 13
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/h;->a(Landroid/os/Parcel;)Lcom/brochos/jstream/Station;

    move-result-object v0

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 1

    .prologue
    .line 13
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/h;->a(I)[Lcom/brochos/jstream/Station;

    move-result-object v0

    return-object v0
.end method
