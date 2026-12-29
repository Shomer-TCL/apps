.class public Lcom/google/android/gms/analytics/n;
.super Lcom/google/android/gms/analytics/p;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/analytics/p;-><init>()V

    const-string v0, "&t"

    const-string v1, "event"

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/analytics/n;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/analytics/p;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/google/android/gms/analytics/n;
    .locals 1

    const-string v0, "&ec"

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/analytics/n;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/analytics/p;

    return-object p0
.end method

.method public bridge synthetic a()Ljava/util/Map;
    .locals 1

    invoke-super {p0}, Lcom/google/android/gms/analytics/p;->a()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lcom/google/android/gms/analytics/n;
    .locals 1

    const-string v0, "&ea"

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/analytics/n;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/analytics/p;

    return-object p0
.end method

.method public c(Ljava/lang/String;)Lcom/google/android/gms/analytics/n;
    .locals 1

    const-string v0, "&el"

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/analytics/n;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/analytics/p;

    return-object p0
.end method
