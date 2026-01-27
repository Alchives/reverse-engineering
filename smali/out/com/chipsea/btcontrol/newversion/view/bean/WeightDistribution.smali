.class public Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;
.super Ljava/lang/Object;
.source "WeightDistribution.java"


# instance fields
.field private count:F

.field private weight:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()F
    .registers 2

    .line 13
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->count:F

    return v0
.end method

.method public getWeight()F
    .registers 2

    .line 21
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->weight:F

    return v0
.end method

.method public setCount(F)V
    .registers 2

    .line 17
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->count:F

    return-void
.end method

.method public setWeight(F)V
    .registers 2

    .line 25
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->weight:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WeightInfo{count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->count:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->weight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
