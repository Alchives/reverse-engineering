.class public Lcom/chipsea/mode/json/WeightTmpEntity;
.super Ljava/lang/Object;
.source "WeightTmpEntity.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private account_id:J

.field private id:I

.field private impedance:F

.field private scaleproperty:B

.field private scaleweight:Ljava/lang/String;

.field private weight:F

.field private weight_time:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 129
    new-instance v0, Lcom/chipsea/mode/json/WeightTmpEntity$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/WeightTmpEntity$1;-><init>()V

    sput-object v0, Lcom/chipsea/mode/json/WeightTmpEntity;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->id:I

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->account_id:J

    .line 122
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight:F

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight_time:Ljava/lang/String;

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->impedance:F

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleweight:Ljava/lang/String;

    .line 126
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    iput-byte p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleproperty:B

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getAccount_id()J
    .registers 3

    .line 68
    iget-wide v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->account_id:J

    return-wide v0
.end method

.method public getId()I
    .registers 2

    .line 60
    iget v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->id:I

    return v0
.end method

.method public getImpedance()F
    .registers 2

    .line 93
    iget v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->impedance:F

    return v0
.end method

.method public getScaleproperty()B
    .registers 2

    .line 52
    iget-byte v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleproperty:B

    return v0
.end method

.method public getScaleweight()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleweight:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight()F
    .registers 2

    .line 77
    iget v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight:F

    return v0
.end method

.method public getWeightEntity()Lcom/chipsea/mode/RoleDataInfo;
    .registers 4

    .line 142
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 143
    iget-wide v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->account_id:J

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 144
    iget v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight:F

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 145
    iget-object v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 146
    iget v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->impedance:F

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setR1(F)V

    .line 147
    iget-byte v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleproperty:B

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScaleProperty(B)V

    .line 148
    iget-object v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleweight:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScaleWeight(Ljava/lang/String;)V

    return-object v0
.end method

.method public getWeight_time()Ljava/lang/String;
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight_time:Ljava/lang/String;

    return-object v0
.end method

.method public setAccount_id(J)V
    .registers 3

    .line 72
    iput-wide p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->account_id:J

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 64
    iput p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->id:I

    return-void
.end method

.method public setImpedance(F)V
    .registers 2

    .line 97
    iput p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->impedance:F

    return-void
.end method

.method public setScaleproperty(B)V
    .registers 2

    .line 56
    iput-byte p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleproperty:B

    return-void
.end method

.method public setScaleweight(Ljava/lang/String;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleweight:Ljava/lang/String;

    return-void
.end method

.method public setWeight(F)V
    .registers 2

    .line 81
    iput p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight:F

    return-void
.end method

.method public setWeight_time(Ljava/lang/String;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight_time:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WeightTmpEntity{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", account_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->account_id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight_time=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", impedance="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->impedance:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", scaleweight=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleweight:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scaleproperty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleproperty:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 110
    iget p2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->id:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    iget-wide v0, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->account_id:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 112
    iget p2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 113
    iget-object p2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->weight_time:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 114
    iget p2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->impedance:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 115
    iget-object p2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleweight:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 116
    iget-byte p2, p0, Lcom/chipsea/mode/json/WeightTmpEntity;->scaleproperty:B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
