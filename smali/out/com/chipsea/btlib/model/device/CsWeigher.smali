.class public Lcom/chipsea/btlib/model/device/CsWeigher;
.super Lcom/chipsea/btlib/model/device/CsDevice;
.source "CsWeigher.java"


# instance fields
.field private weight:D

.field private weightUnit:D


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/chipsea/btlib/model/device/CsDevice;-><init>()V

    return-void
.end method


# virtual methods
.method public getWeight()D
    .registers 3

    .line 19
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsWeigher;->weight:D

    return-wide v0
.end method

.method public getWeightUnit()D
    .registers 3

    .line 33
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsWeigher;->weightUnit:D

    return-wide v0
.end method

.method public setWeight(D)V
    .registers 5

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    .line 23
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsWeigher;->weight:D

    return-void
.end method

.method public setWeightUnit(D)V
    .registers 3

    .line 37
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsWeigher;->weightUnit:D

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CsWeigher [weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsWeigher;->weight:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weightUnit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsWeigher;->weightUnit:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
