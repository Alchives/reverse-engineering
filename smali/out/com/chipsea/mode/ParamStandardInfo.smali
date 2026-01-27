.class public Lcom/chipsea/mode/ParamStandardInfo;
.super Ljava/lang/Object;
.source "ParamStandardInfo.java"


# instance fields
.field code:F

.field level:I

.field name:Ljava/lang/String;

.field value:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()F
    .registers 2

    .line 21
    iget v0, p0, Lcom/chipsea/mode/ParamStandardInfo;->code:F

    return v0
.end method

.method public getLevel()I
    .registers 2

    .line 45
    iget v0, p0, Lcom/chipsea/mode/ParamStandardInfo;->level:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/chipsea/mode/ParamStandardInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()F
    .registers 2

    .line 37
    iget v0, p0, Lcom/chipsea/mode/ParamStandardInfo;->value:F

    return v0
.end method

.method public setCode(F)V
    .registers 2

    .line 25
    iput p1, p0, Lcom/chipsea/mode/ParamStandardInfo;->code:F

    return-void
.end method

.method public setLevel(I)V
    .registers 2

    .line 49
    iput p1, p0, Lcom/chipsea/mode/ParamStandardInfo;->level:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/chipsea/mode/ParamStandardInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setValue(F)V
    .registers 2

    .line 41
    iput p1, p0, Lcom/chipsea/mode/ParamStandardInfo;->value:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ParamStandardInfo [name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ParamStandardInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ParamStandardInfo;->value:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ParamStandardInfo;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ParamStandardInfo;->code:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
