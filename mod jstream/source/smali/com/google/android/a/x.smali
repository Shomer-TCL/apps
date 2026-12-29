.class Lcom/google/android/a/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:J

.field final synthetic c:J

.field final synthetic d:Lcom/google/android/a/u;


# direct methods
.method constructor <init>(Lcom/google/android/a/u;Ljava/lang/String;JJ)V
    .locals 1

    .prologue
    .line 965
    iput-object p1, p0, Lcom/google/android/a/x;->d:Lcom/google/android/a/u;

    iput-object p2, p0, Lcom/google/android/a/x;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/google/android/a/x;->b:J

    iput-wide p5, p0, Lcom/google/android/a/x;->c:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 968
    iget-object v0, p0, Lcom/google/android/a/x;->d:Lcom/google/android/a/u;

    invoke-static {v0}, Lcom/google/android/a/u;->a(Lcom/google/android/a/u;)Lcom/google/android/a/z;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/a/x;->a:Ljava/lang/String;

    iget-wide v2, p0, Lcom/google/android/a/x;->b:J

    iget-wide v4, p0, Lcom/google/android/a/x;->c:J

    invoke-interface/range {v0 .. v5}, Lcom/google/android/a/z;->a(Ljava/lang/String;JJ)V

    .line 970
    return-void
.end method
