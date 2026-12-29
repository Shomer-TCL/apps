.class Lcom/google/android/a/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Landroid/media/MediaCodec$CryptoException;

.field final synthetic b:Lcom/google/android/a/u;


# direct methods
.method constructor <init>(Lcom/google/android/a/u;Landroid/media/MediaCodec$CryptoException;)V
    .locals 0

    .prologue
    .line 953
    iput-object p1, p0, Lcom/google/android/a/w;->b:Lcom/google/android/a/u;

    iput-object p2, p0, Lcom/google/android/a/w;->a:Landroid/media/MediaCodec$CryptoException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 956
    iget-object v0, p0, Lcom/google/android/a/w;->b:Lcom/google/android/a/u;

    invoke-static {v0}, Lcom/google/android/a/u;->a(Lcom/google/android/a/u;)Lcom/google/android/a/z;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/a/w;->a:Landroid/media/MediaCodec$CryptoException;

    invoke-interface {v0, v1}, Lcom/google/android/a/z;->a(Landroid/media/MediaCodec$CryptoException;)V

    .line 957
    return-void
.end method
