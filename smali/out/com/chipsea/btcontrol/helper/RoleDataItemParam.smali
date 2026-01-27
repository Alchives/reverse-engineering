.class public Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
.super Ljava/lang/Object;
.source "RoleDataItemParam.java"


# instance fields
.field dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field icon:I

.field name:Ljava/lang/String;

.field position:I

.field standardColor:I

.field standardLever:I

.field standardName:I

.field value:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataInfo()Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-object v0
.end method

.method public getIcon()I
    .registers 2

    .line 44
    iget v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->icon:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .registers 2

    .line 28
    iget v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->position:I

    return v0
.end method

.method public getStandardColor()I
    .registers 2

    .line 77
    iget v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardColor:I

    return v0
.end method

.method public getStandardLever()I
    .registers 2

    .line 36
    iget v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardLever:I

    return v0
.end method

.method public getStandardName()I
    .registers 2

    .line 69
    iget v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardName:I

    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 2

    .line 24
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-void
.end method

.method public setIcon(I)V
    .registers 2

    .line 48
    iput p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->icon:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->name:Ljava/lang/String;

    return-void
.end method

.method public setPosition(I)V
    .registers 2

    .line 32
    iput p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->position:I

    return-void
.end method

.method public setStandardColor(I)V
    .registers 2

    .line 81
    iput p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardColor:I

    return-void
.end method

.method public setStandardLever(I)V
    .registers 2

    .line 40
    iput p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardLever:I

    return-void
.end method

.method public setStandardName(I)V
    .registers 2

    .line 73
    iput p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardName:I

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->value:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RoleDataItemParam{icon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->icon:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->value:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", standardName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardName:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", standardColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", standardLever="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->standardLever:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
