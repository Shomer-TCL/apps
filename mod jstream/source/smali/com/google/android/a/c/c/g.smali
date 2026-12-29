.class final Lcom/google/android/a/c/c/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:I

.field private final b:J

.field private final c:I


# direct methods
.method public constructor <init>(IJI)V
    .locals 0

    .prologue
    .line 1004
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1005
    iput p1, p0, Lcom/google/android/a/c/c/g;->a:I

    .line 1006
    iput-wide p2, p0, Lcom/google/android/a/c/c/g;->b:J

    .line 1007
    iput p4, p0, Lcom/google/android/a/c/c/g;->c:I

    .line 1008
    return-void
.end method

.method static synthetic a(Lcom/google/android/a/c/c/g;)J
    .locals 2

    .prologue
    .line 998
    iget-wide v0, p0, Lcom/google/android/a/c/c/g;->b:J

    return-wide v0
.end method

.method static synthetic b(Lcom/google/android/a/c/c/g;)I
    .locals 1

    .prologue
    .line 998
    iget v0, p0, Lcom/google/android/a/c/c/g;->a:I

    return v0
.end method

.method static synthetic c(Lcom/google/android/a/c/c/g;)I
    .locals 1

    .prologue
    .line 998
    iget v0, p0, Lcom/google/android/a/c/c/g;->c:I

    return v0
.end method
