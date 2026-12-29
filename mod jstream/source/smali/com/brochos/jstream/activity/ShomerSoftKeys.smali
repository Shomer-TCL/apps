.class public final Lcom/brochos/jstream/activity/ShomerSoftKeys;
.super Ljava/lang/Object;
.field private armed:I
.field private code:I
.field private device:I
.field private down:J

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public clear()V
    .locals 1
    const/4 v0, 0x0
    iput v0, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->armed:I
    return-void
.end method

.method public static kind(IZ)I
    .locals 1
    const/4 v0, 0x1
    if-eq p0, v0, :left
    const/16 v0, 0x52
    if-eq p0, v0, :left
    const/4 v0, 0x2
    if-eq p0, v0, :right
    if-eqz p1, :none
    const/16 v0, 0x17
    if-eq p0, v0, :ok
    const/16 v0, 0x42
    if-eq p0, v0, :ok
    const/16 v0, 0xa0
    if-eq p0, v0, :ok
    :none
    const/4 v0, 0x0
    return v0
    :left
    const/4 v0, 0x1
    return v0
    :right
    const/4 v0, 0x2
    return v0
    :ok
    const/4 v0, 0x3
    return v0
.end method

.method public track(Landroid/view/KeyEvent;I)I
    .locals 6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez p2, :handled
    if-nez v0, :pass
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :pass
    const/4 v0, -0x1
    return v0
    :handled
    if-nez v0, :up
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I
    move-result v1
    if-nez v1, :consume
    iput p2, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->armed:I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    iput v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->code:I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I
    move-result v1
    iput v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->device:I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->down:J
    goto :consume
    :up
    const/4 v1, 0x1
    if-ne v0, v1, :cancel
    iget v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->armed:I
    if-ne v1, p2, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z
    move-result v0
    if-nez v0, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    iget v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->code:I
    if-ne v0, v1, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I
    move-result v0
    iget v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->device:I
    if-ne v0, v1, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->down:J
    cmp-long v0, v2, v4
    if-nez v0, :cancel
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    return p2
    :cancel
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :consume
    const/4 v0, 0x0
    return v0
.end method
