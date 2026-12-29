.class Lcom/google/android/a/k;
.super Landroid/os/Handler;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/google/android/a/j;


# direct methods
.method constructor <init>(Lcom/google/android/a/j;)V
    .locals 0

    .prologue
    .line 63
    iput-object p1, p0, Lcom/google/android/a/k;->a:Lcom/google/android/a/j;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/google/android/a/k;->a:Lcom/google/android/a/j;

    invoke-virtual {v0, p1}, Lcom/google/android/a/j;->a(Landroid/os/Message;)V

    .line 67
    return-void
.end method
