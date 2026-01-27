.class public Lcom/chipsea/mode/SwipeDataItem;
.super Ljava/lang/Object;
.source "SwipeDataItem.java"


# instance fields
.field ImgeUrl:Ljava/lang/String;

.field axunge:F

.field date:Ljava/lang/String;

.field hasHeadable:Z

.field nickName:Ljava/lang/String;

.field scaleProperty:B

.field scaleWeight:Ljava/lang/String;

.field time:Ljava/lang/String;

.field weight:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAxunge()F
    .registers 2

    .line 73
    iget v0, p0, Lcom/chipsea/mode/SwipeDataItem;->axunge:F

    return v0
.end method

.method public getDate()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/chipsea/mode/SwipeDataItem;->date:Ljava/lang/String;

    return-object v0
.end method

.method public getImgeUrl()Ljava/lang/String;
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/chipsea/mode/SwipeDataItem;->ImgeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/chipsea/mode/SwipeDataItem;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getScaleProperty()B
    .registers 2

    .line 23
    iget-byte v0, p0, Lcom/chipsea/mode/SwipeDataItem;->scaleProperty:B

    return v0
.end method

.method public getScaleWeight()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/chipsea/mode/SwipeDataItem;->scaleWeight:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()Ljava/lang/String;
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/chipsea/mode/SwipeDataItem;->time:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight()F
    .registers 2

    .line 65
    iget v0, p0, Lcom/chipsea/mode/SwipeDataItem;->weight:F

    return v0
.end method

.method public isHasHeadable()Z
    .registers 2

    .line 81
    iget-boolean v0, p0, Lcom/chipsea/mode/SwipeDataItem;->hasHeadable:Z

    return v0
.end method

.method public setAxunge(F)V
    .registers 2

    .line 77
    iput p1, p0, Lcom/chipsea/mode/SwipeDataItem;->axunge:F

    return-void
.end method

.method public setDate(Ljava/lang/String;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/chipsea/mode/SwipeDataItem;->date:Ljava/lang/String;

    return-void
.end method

.method public setHasHeadable(Z)V
    .registers 2

    .line 85
    iput-boolean p1, p0, Lcom/chipsea/mode/SwipeDataItem;->hasHeadable:Z

    return-void
.end method

.method public setImgeUrl(Ljava/lang/String;)V
    .registers 2

    .line 37
    iput-object p1, p0, Lcom/chipsea/mode/SwipeDataItem;->ImgeUrl:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lcom/chipsea/mode/SwipeDataItem;->nickName:Ljava/lang/String;

    return-void
.end method

.method public setScaleProperty(B)V
    .registers 2

    .line 27
    iput-byte p1, p0, Lcom/chipsea/mode/SwipeDataItem;->scaleProperty:B

    return-void
.end method

.method public setScaleWeight(Ljava/lang/String;)V
    .registers 2

    .line 19
    iput-object p1, p0, Lcom/chipsea/mode/SwipeDataItem;->scaleWeight:Ljava/lang/String;

    return-void
.end method

.method public setTime(Ljava/lang/String;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/chipsea/mode/SwipeDataItem;->time:Ljava/lang/String;

    return-void
.end method

.method public setWeight(F)V
    .registers 2

    .line 69
    iput p1, p0, Lcom/chipsea/mode/SwipeDataItem;->weight:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SwipeDataItem{ImgeUrl=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/SwipeDataItem;->ImgeUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", nickName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/SwipeDataItem;->nickName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", date=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/SwipeDataItem;->date:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", time=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/SwipeDataItem;->time:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/SwipeDataItem;->weight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", axunge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/SwipeDataItem;->axunge:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasHeadable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/chipsea/mode/SwipeDataItem;->hasHeadable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
