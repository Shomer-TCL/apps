.class final Lcom/google/android/a/c/e/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:I

.field private final b:J


# direct methods
.method private constructor <init>(IJ)V
    .locals 0

    .prologue
    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    iput p1, p0, Lcom/google/android/a/c/e/c;->a:I

    .line 236
    iput-wide p2, p0, Lcom/google/android/a/c/e/c;->b:J

    .line 237
    return-void
.end method

.method synthetic constructor <init>(IJLcom/google/android/a/c/e/b;)V
    .locals 0

    .prologue
    .line 229
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/a/c/e/c;-><init>(IJ)V

    return-void
.end method

.method static synthetic a(Lcom/google/android/a/c/e/c;)J
    .locals 2

    .prologue
    .line 229
    iget-wide v0, p0, Lcom/google/android/a/c/e/c;->b:J

    return-wide v0
.end method

.method static synthetic b(Lcom/google/android/a/c/e/c;)I
    .locals 1

    .prologue
    .line 229
    iget v0, p0, Lcom/google/android/a/c/e/c;->a:I

    return v0
.end method
