.class Lcom/google/android/a/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/google/android/a/a/h;

.field final synthetic b:Lcom/google/android/a/n;


# direct methods
.method constructor <init>(Lcom/google/android/a/n;Lcom/google/android/a/a/h;)V
    .locals 0

    .prologue
    .line 413
    iput-object p1, p0, Lcom/google/android/a/o;->b:Lcom/google/android/a/n;

    iput-object p2, p0, Lcom/google/android/a/o;->a:Lcom/google/android/a/a/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 416
    iget-object v0, p0, Lcom/google/android/a/o;->b:Lcom/google/android/a/n;

    invoke-static {v0}, Lcom/google/android/a/n;->a(Lcom/google/android/a/n;)Lcom/google/android/a/r;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/a/o;->a:Lcom/google/android/a/a/h;

    invoke-interface {v0, v1}, Lcom/google/android/a/r;->a(Lcom/google/android/a/a/h;)V

    .line 417
    return-void
.end method
