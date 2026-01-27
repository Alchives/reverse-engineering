.class public Lcom/chipsea/mode/RoleDataInfo;
.super Ljava/lang/Object;
.source "RoleDataInfo.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lcom/chipsea/mode/BaseInfo;


# static fields
.field public static final ROLEDATA_INTENT_FLAG:Ljava/lang/String; = "RoleData"

.field public static final ROLEDATA_NAME_INTENT_FLAG:Ljava/lang/String; = "name"

.field public static final TITLE_BMI:Ljava/lang/String; = "BMI"

.field public static final TITLE_WEIGHT:Ljava/lang/String; = "\u4f53\u91cd"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private account_id:I

.field private age:I

.field private axunge:F

.field private bmi:F

.field private body_age:F

.field private bone:F

.field private bw:F

.field private height:I

.field private id:J

.field private isExpanded:Z

.field private isdelete:I

.field private metabolism:F

.field private muscle:F

.field private productid:J

.field private r1:F

.field private role_id:I

.field private scaleproperty:B

.field private scaleweight:Ljava/lang/String;

.field private score:I

.field private sex:I

.field private sync_time:Ljava/lang/String;

.field private viscera:F

.field private water:F

.field private weight:F

.field private weight_time:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getOneFloat(F)F
    .registers 4

    .line 280
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, p0

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p0, 0x1

    const/4 v1, 0x4

    .line 281
    invoke-virtual {v0, p0, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->floatValue()F

    move-result p0

    return p0
.end method


# virtual methods
.method public getAccount_id()I
    .registers 2

    .line 249
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->account_id:I

    return v0
.end method

.method public getAge()I
    .registers 2

    .line 66
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->age:I

    return v0
.end method

.method public getAxunge()F
    .registers 2

    .line 193
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->axunge:F

    return v0
.end method

.method public getBmi()F
    .registers 2

    .line 185
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->bmi:F

    return v0
.end method

.method public getBody_age()F
    .registers 2

    .line 233
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->body_age:F

    return v0
.end method

.method public getBone()F
    .registers 2

    .line 201
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->bone:F

    return v0
.end method

.method public getBw()F
    .registers 2

    .line 90
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->bw:F

    return v0
.end method

.method public getHeight()I
    .registers 2

    .line 50
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->height:I

    return v0
.end method

.method public getId()J
    .registers 3

    .line 169
    iget-wide v0, p0, Lcom/chipsea/mode/RoleDataInfo;->id:J

    return-wide v0
.end method

.method public getIsdelete()I
    .registers 2

    .line 145
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->isdelete:I

    return v0
.end method

.method public getMetabolism()F
    .registers 2

    .line 225
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->metabolism:F

    return v0
.end method

.method public getMuscle()F
    .registers 2

    .line 209
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->muscle:F

    return v0
.end method

.method public getProductid()J
    .registers 3

    .line 114
    iget-wide v0, p0, Lcom/chipsea/mode/RoleDataInfo;->productid:J

    return-wide v0
.end method

.method public getR1()F
    .registers 2

    .line 74
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->r1:F

    return v0
.end method

.method public getRole_id()I
    .registers 2

    .line 257
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->role_id:I

    return v0
.end method

.method public getScaleProperty()B
    .registers 2

    .line 98
    iget-byte v0, p0, Lcom/chipsea/mode/RoleDataInfo;->scaleproperty:B

    return v0
.end method

.method public getScaleWeight()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/chipsea/mode/RoleDataInfo;->scaleweight:Ljava/lang/String;

    return-object v0
.end method

.method public getScore()I
    .registers 2

    .line 82
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->score:I

    return v0
.end method

.method public getSex()I
    .registers 2

    .line 58
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->sex:I

    return v0
.end method

.method public getSync_time()Ljava/lang/String;
    .registers 2

    .line 161
    iget-object v0, p0, Lcom/chipsea/mode/RoleDataInfo;->sync_time:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()Ljava/lang/String;
    .registers 2

    .line 266
    iget-object v0, p0, Lcom/chipsea/mode/RoleDataInfo;->weight_time:Ljava/lang/String;

    return-object v0
.end method

.method public getViscera()F
    .registers 2

    .line 241
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->viscera:F

    return v0
.end method

.method public getWater()F
    .registers 2

    .line 217
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->water:F

    return v0
.end method

.method public getWeight()F
    .registers 2

    .line 177
    iget v0, p0, Lcom/chipsea/mode/RoleDataInfo;->weight:F

    return v0
.end method

.method public getWeight_time()Ljava/lang/String;
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/chipsea/mode/RoleDataInfo;->weight_time:Ljava/lang/String;

    return-object v0
.end method

.method public isExpanded()Z
    .registers 2

    .line 272
    iget-boolean v0, p0, Lcom/chipsea/mode/RoleDataInfo;->isExpanded:Z

    return v0
.end method

.method public setAccount_id(I)V
    .registers 2

    .line 253
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->account_id:I

    return-void
.end method

.method public setAge(I)V
    .registers 2

    .line 70
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->age:I

    return-void
.end method

.method public setAxunge(F)V
    .registers 2

    .line 197
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->axunge:F

    return-void
.end method

.method public setBmi(F)V
    .registers 4

    const/high16 v0, 0x42200000    # 40.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_8

    const/high16 p1, 0x42200000    # 40.0f

    .line 189
    :cond_8
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->bmi:F

    return-void
.end method

.method public setBody_age(F)V
    .registers 2

    .line 237
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->body_age:F

    return-void
.end method

.method public setBone(F)V
    .registers 2

    .line 205
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->bone:F

    return-void
.end method

.method public setBw(F)V
    .registers 2

    .line 94
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->bw:F

    return-void
.end method

.method public setExpanded(Z)V
    .registers 2

    .line 276
    iput-boolean p1, p0, Lcom/chipsea/mode/RoleDataInfo;->isExpanded:Z

    return-void
.end method

.method public setHeight(I)V
    .registers 2

    .line 54
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->height:I

    return-void
.end method

.method public setId(J)V
    .registers 3

    .line 173
    iput-wide p1, p0, Lcom/chipsea/mode/RoleDataInfo;->id:J

    return-void
.end method

.method public setIsdelete(I)V
    .registers 2

    .line 149
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->isdelete:I

    return-void
.end method

.method public setMetabolism(F)V
    .registers 2

    .line 229
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->metabolism:F

    return-void
.end method

.method public setMuscle(F)V
    .registers 2

    .line 213
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->muscle:F

    return-void
.end method

.method public setProductid(J)V
    .registers 3

    .line 118
    iput-wide p1, p0, Lcom/chipsea/mode/RoleDataInfo;->productid:J

    return-void
.end method

.method public setR1(F)V
    .registers 2

    .line 78
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->r1:F

    return-void
.end method

.method public setRole_id(I)V
    .registers 2

    .line 261
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->role_id:I

    return-void
.end method

.method public setScaleProperty(B)V
    .registers 2

    .line 102
    iput-byte p1, p0, Lcom/chipsea/mode/RoleDataInfo;->scaleproperty:B

    return-void
.end method

.method public setScaleWeight(Ljava/lang/String;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/chipsea/mode/RoleDataInfo;->scaleweight:Ljava/lang/String;

    return-void
.end method

.method public setScore(I)V
    .registers 2

    .line 86
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->score:I

    return-void
.end method

.method public setSex(I)V
    .registers 2

    .line 62
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->sex:I

    return-void
.end method

.method public setSync_time(Ljava/lang/String;)V
    .registers 2

    .line 165
    iput-object p1, p0, Lcom/chipsea/mode/RoleDataInfo;->sync_time:Ljava/lang/String;

    return-void
.end method

.method public setViscera(F)V
    .registers 2

    .line 245
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->viscera:F

    return-void
.end method

.method public setWater(F)V
    .registers 2

    .line 221
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->water:F

    return-void
.end method

.method public setWeight(F)V
    .registers 2

    .line 181
    iput p1, p0, Lcom/chipsea/mode/RoleDataInfo;->weight:F

    return-void
.end method

.method public setWeight_time(Ljava/lang/String;)V
    .registers 2

    .line 157
    iput-object p1, p0, Lcom/chipsea/mode/RoleDataInfo;->weight_time:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RoleDataInfo{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/RoleDataInfo;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RoleDataInfo;->weight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight_time=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleDataInfo;->weight_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", bmi="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->bmi:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", axunge="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->axunge:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", bone="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->bone:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", muscle="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->muscle:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", water="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->water:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", metabolism="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->metabolism:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", body_age="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->body_age:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", viscera="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->viscera:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", account_id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->account_id:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", role_id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->role_id:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isdelete="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/mode/RoleDataInfo;->isdelete:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", sync_time=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/RoleDataInfo;->sync_time:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
