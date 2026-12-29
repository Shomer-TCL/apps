.class public interface abstract Lcom/brochos/jstream/b/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a_:Lcom/brochos/jstream/b/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 10
    new-instance v0, Lcom/brochos/jstream/b/b;

    invoke-direct {v0}, Lcom/brochos/jstream/b/b;-><init>()V

    sput-object v0, Lcom/brochos/jstream/b/a;->a_:Lcom/brochos/jstream/b/a;

    return-void
.end method


# virtual methods
.method public abstract a(Lcom/brochos/jstream/Station;)V
.end method
