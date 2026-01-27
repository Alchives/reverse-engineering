.class public Lcom/chipsea/mode/RemindeWeightTimeInfo;
.super Ljava/lang/Object;
.source "RemindeWeightTimeInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private account_id:I

.field private fri_open:I

.field private id:I

.field private is_open:I

.field private mon_open:I

.field private once_open:I

.field private remind_time:Ljava/lang/String;

.field private sat_open:I

.field private sun_open:I

.field private thu_open:I

.field private tue_open:I

.field private wed_open:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "00:00"

    .line 22
    iput-object v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->remind_time:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAccount_id()I
    .registers 2

    .line 114
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->account_id:I

    return v0
.end method

.method public getFri_open()I
    .registers 2

    .line 74
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->fri_open:I

    return v0
.end method

.method public getId()I
    .registers 2

    .line 26
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->id:I

    return v0
.end method

.method public getIs_open()I
    .registers 2

    .line 34
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->is_open:I

    return v0
.end method

.method public getMon_open()I
    .registers 2

    .line 42
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->mon_open:I

    return v0
.end method

.method public getOnce_open()I
    .registers 2

    .line 98
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->once_open:I

    return v0
.end method

.method public getRemind_time()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->remind_time:Ljava/lang/String;

    return-object v0
.end method

.method public getSat_open()I
    .registers 2

    .line 82
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->sat_open:I

    return v0
.end method

.method public getSun_open()I
    .registers 2

    .line 90
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->sun_open:I

    return v0
.end method

.method public getThu_open()I
    .registers 2

    .line 66
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->thu_open:I

    return v0
.end method

.method public getTue_open()I
    .registers 2

    .line 50
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->tue_open:I

    return v0
.end method

.method public getWed_open()I
    .registers 2

    .line 58
    iget v0, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->wed_open:I

    return v0
.end method

.method public setAccount_id(I)V
    .registers 2

    .line 118
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->account_id:I

    return-void
.end method

.method public setFri_open(I)V
    .registers 2

    .line 78
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->fri_open:I

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 30
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->id:I

    return-void
.end method

.method public setIs_open(I)V
    .registers 2

    .line 38
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->is_open:I

    return-void
.end method

.method public setMon_open(I)V
    .registers 2

    .line 46
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->mon_open:I

    return-void
.end method

.method public setOnce_open(I)V
    .registers 2

    .line 102
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->once_open:I

    return-void
.end method

.method public setRemind_time(Ljava/lang/String;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->remind_time:Ljava/lang/String;

    return-void
.end method

.method public setSat_open(I)V
    .registers 2

    .line 86
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->sat_open:I

    return-void
.end method

.method public setSun_open(I)V
    .registers 2

    .line 94
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->sun_open:I

    return-void
.end method

.method public setThu_open(I)V
    .registers 2

    .line 70
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->thu_open:I

    return-void
.end method

.method public setTue_open(I)V
    .registers 2

    .line 54
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->tue_open:I

    return-void
.end method

.method public setWed_open(I)V
    .registers 2

    .line 62
    iput p1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->wed_open:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RemindeWeightTimeInfo [id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", is_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->is_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mon_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->mon_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tue_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->tue_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wed_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->wed_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", thu_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->thu_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fri_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->fri_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sat_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->sat_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sun_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->sun_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", once_open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->once_open:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", remind_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->remind_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", account_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RemindeWeightTimeInfo;->account_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
