.class public Lcom/chipsea/btlib/model/device/CsFatScale;
.super Lcom/chipsea/btlib/model/device/CsDevice;
.source "CsFatScale.java"


# instance fields
.field private age:D

.field private axunge:D

.field private bmr:D

.field private bone:D

.field private deviceType:I

.field private impedance:F

.field private isHistoryData:Z

.field private lockFlag:B

.field private muscle:D

.field public ori_visceral_fat:D

.field private roleId:I

.field private scaleproperty:B

.field private scaleweight:Ljava/lang/String;

.field private visceral_fat:D

.field private water:D

.field private weighingDate:Ljava/util/Date;

.field private weight:D


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Lcom/chipsea/btlib/model/device/CsDevice;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanFatInfo()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 228
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->axunge:D

    .line 229
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->water:D

    .line 230
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->muscle:D

    .line 231
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bmr:D

    .line 232
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->visceral_fat:D

    .line 233
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bone:D

    return-void
.end method

.method public getAge()D
    .registers 3

    .line 147
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->age:D

    return-wide v0
.end method

.method public getAxunge()D
    .registers 3

    .line 124
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->axunge:D

    return-wide v0
.end method

.method public getBmr()D
    .registers 3

    .line 136
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bmr:D

    return-wide v0
.end method

.method public getBone()D
    .registers 3

    .line 144
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bone:D

    return-wide v0
.end method

.method public getDeviceType()I
    .registers 2

    .line 103
    iget v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->deviceType:I

    return v0
.end method

.method public getImpedance()F
    .registers 2

    .line 92
    iget v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->impedance:F

    return v0
.end method

.method public getLockFlag()B
    .registers 2

    .line 83
    iget-byte v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->lockFlag:B

    return v0
.end method

.method public getMuscle()D
    .registers 3

    .line 132
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->muscle:D

    return-wide v0
.end method

.method public getRoleId()I
    .registers 2

    .line 64
    iget v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->roleId:I

    return v0
.end method

.method public getScaleProperty()B
    .registers 2

    .line 47
    iget-byte v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->scaleproperty:B

    return v0
.end method

.method public getScaleWeight()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->scaleweight:Ljava/lang/String;

    return-object v0
.end method

.method public getVisceral_fat()D
    .registers 3

    .line 140
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->visceral_fat:D

    return-wide v0
.end method

.method public getWater()D
    .registers 3

    .line 128
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->water:D

    return-wide v0
.end method

.method public getWeighingDate()Ljava/util/Date;
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->weighingDate:Ljava/util/Date;

    return-object v0
.end method

.method public getWeight()D
    .registers 3

    .line 121
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->weight:D

    return-wide v0
.end method

.method public isHistoryData()Z
    .registers 2

    .line 73
    iget-boolean v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->isHistoryData:Z

    return v0
.end method

.method public setAge(D)V
    .registers 3

    .line 224
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->age:D

    return-void
.end method

.method public setAxunge(D)V
    .registers 8

    const-wide/16 v0, 0x0

    const-wide v2, 0x40efffe000000000L    # 65535.0

    cmpl-double v4, p1, v2

    if-ltz v4, :cond_e

    .line 155
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->axunge:D

    goto :goto_25

    :cond_e
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v2

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    cmpg-double v4, p1, v2

    if-gez v4, :cond_18

    goto :goto_23

    :cond_18
    const-wide v2, 0x4046800000000000L    # 45.0

    cmpl-double v4, p1, v2

    if-lez v4, :cond_22

    goto :goto_23

    :cond_22
    move-wide v0, p1

    .line 163
    :goto_23
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->axunge:D

    :goto_25
    return-void
.end method

.method public setBmr(D)V
    .registers 6

    const-wide v0, 0x40efffe000000000L    # 65535.0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_e

    const-wide/16 p1, 0x0

    .line 189
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bmr:D

    goto :goto_1c

    :cond_e
    const-wide v0, 0x40b3880000000000L    # 5000.0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_1a

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    .line 195
    :cond_1a
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bmr:D

    :goto_1c
    return-void
.end method

.method public setBone(D)V
    .registers 10

    const-wide/16 v0, 0x0

    const-wide v2, 0x40efffe000000000L    # 65535.0

    cmpl-double v4, p1, v2

    if-ltz v4, :cond_e

    .line 211
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bone:D

    goto :goto_23

    :cond_e
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    cmpg-double v6, p1, v2

    if-gez v6, :cond_1a

    goto :goto_21

    :cond_1a
    cmpl-double v0, p1, v4

    if-lez v0, :cond_20

    move-wide v0, v4

    goto :goto_21

    :cond_20
    move-wide v0, p1

    .line 219
    :goto_21
    iput-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bone:D

    :goto_23
    return-void
.end method

.method public setDeviceType(I)V
    .registers 2

    .line 107
    iput p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->deviceType:I

    return-void
.end method

.method public setHistoryData(Z)V
    .registers 2

    .line 76
    iput-boolean p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->isHistoryData:Z

    return-void
.end method

.method public setImpedance(F)V
    .registers 2

    .line 96
    iput p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->impedance:F

    return-void
.end method

.method public setLockFlag(B)V
    .registers 2

    .line 86
    iput-byte p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->lockFlag:B

    return-void
.end method

.method public setMuscle(D)V
    .registers 6

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_b

    const-wide/16 p1, 0x0

    .line 184
    :cond_b
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->muscle:D

    return-void
.end method

.method public setRoleId(I)V
    .registers 2

    .line 67
    iput p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->roleId:I

    return-void
.end method

.method public setScaleProperty(B)V
    .registers 2

    .line 51
    iput-byte p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->scaleproperty:B

    return-void
.end method

.method public setScaleWeight(Ljava/lang/String;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->scaleweight:Ljava/lang/String;

    return-void
.end method

.method public setVisceral_fat(D)V
    .registers 8

    .line 200
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->ori_visceral_fat:D

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    const-wide/16 v0, 0x0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    cmpl-double v4, p1, v2

    if-ltz v4, :cond_f

    :goto_d
    move-wide p1, v0

    goto :goto_19

    :cond_f
    const-wide v2, 0x404d800000000000L    # 59.0

    cmpl-double v4, p1, v2

    if-lez v4, :cond_19

    goto :goto_d

    .line 207
    :cond_19
    :goto_19
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->visceral_fat:D

    return-void
.end method

.method public setWater(D)V
    .registers 8

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    const-wide/16 v0, 0x0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    cmpl-double v4, p1, v2

    if-ltz v4, :cond_d

    :goto_b
    move-wide p1, v0

    goto :goto_1e

    :cond_d
    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    cmpg-double v4, p1, v2

    if-gez v4, :cond_14

    goto :goto_b

    :cond_14
    const-wide v2, 0x4055400000000000L    # 85.0

    cmpl-double v4, p1, v2

    if-lez v4, :cond_1e

    goto :goto_b

    .line 177
    :cond_1e
    :goto_1e
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->water:D

    return-void
.end method

.method public setWeighingDate(Ljava/util/Date;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->weighingDate:Ljava/util/Date;

    return-void
.end method

.method public setWeight(D)V
    .registers 5

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    .line 151
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->weight:D

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CsFatScale{weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->weight:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", axunge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->axunge:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", water="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->water:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", muscle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->muscle:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bmr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bmr:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", visceral_fat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->visceral_fat:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->bone:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", roleId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->roleId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weighingDate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->weighingDate:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scaleweight=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->scaleweight:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scaleproperty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->scaleproperty:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ori_visceral_fat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->ori_visceral_fat:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isHistoryData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->isHistoryData:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lockFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->lockFlag:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", impedance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->impedance:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", age="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/model/device/CsFatScale;->age:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 255
    invoke-super {p0}, Lcom/chipsea/btlib/model/device/CsDevice;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
