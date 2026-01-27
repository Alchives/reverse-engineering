.class public Lcom/chipsea/mode/ScaleInfo;
.super Ljava/lang/Object;
.source "ScaleInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final MAC:Ljava/lang/String; = "MAC_ADDRESS"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private account_id:I

.field private id:I

.field private last_time:Ljava/lang/String;

.field private mac:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private procotalType:Ljava/lang/String;

.field private product_id:I

.field private type_id:I

.field private version:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lcom/chipsea/mode/ScaleInfo;->type_id:I

    return-void
.end method


# virtual methods
.method public getAccount_id()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/chipsea/mode/ScaleInfo;->account_id:I

    return v0
.end method

.method public getId()I
    .registers 2

    .line 44
    iget v0, p0, Lcom/chipsea/mode/ScaleInfo;->id:I

    return v0
.end method

.method public getLast_time()Ljava/lang/String;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/chipsea/mode/ScaleInfo;->last_time:Ljava/lang/String;

    return-object v0
.end method

.method public getMac()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/chipsea/mode/ScaleInfo;->mac:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/chipsea/mode/ScaleInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getProcotalType()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/chipsea/mode/ScaleInfo;->procotalType:Ljava/lang/String;

    return-object v0
.end method

.method public getProduct_id()I
    .registers 2

    .line 92
    iget v0, p0, Lcom/chipsea/mode/ScaleInfo;->product_id:I

    return v0
.end method

.method public getType_id()I
    .registers 2

    .line 76
    iget v0, p0, Lcom/chipsea/mode/ScaleInfo;->type_id:I

    return v0
.end method

.method public getVersion()I
    .registers 2

    .line 36
    iget v0, p0, Lcom/chipsea/mode/ScaleInfo;->version:I

    return v0
.end method

.method public setAccount_id(I)V
    .registers 2

    .line 56
    iput p1, p0, Lcom/chipsea/mode/ScaleInfo;->account_id:I

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 48
    iput p1, p0, Lcom/chipsea/mode/ScaleInfo;->id:I

    return-void
.end method

.method public setLast_time(Ljava/lang/String;)V
    .registers 2

    .line 88
    iput-object p1, p0, Lcom/chipsea/mode/ScaleInfo;->last_time:Ljava/lang/String;

    return-void
.end method

.method public setMac(Ljava/lang/String;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/chipsea/mode/ScaleInfo;->mac:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/chipsea/mode/ScaleInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setProcotalType(Ljava/lang/String;)V
    .registers 2

    .line 32
    iput-object p1, p0, Lcom/chipsea/mode/ScaleInfo;->procotalType:Ljava/lang/String;

    return-void
.end method

.method public setProduct_id(I)V
    .registers 2

    .line 96
    iput p1, p0, Lcom/chipsea/mode/ScaleInfo;->product_id:I

    return-void
.end method

.method public setType_id(I)V
    .registers 2

    .line 80
    iput p1, p0, Lcom/chipsea/mode/ScaleInfo;->type_id:I

    return-void
.end method

.method public setVersion(I)V
    .registers 2

    .line 40
    iput p1, p0, Lcom/chipsea/mode/ScaleInfo;->version:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScaleInfo [id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ScaleInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", account_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ScaleInfo;->account_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ScaleInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mac="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ScaleInfo;->mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ScaleInfo;->type_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", last_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ScaleInfo;->last_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", product_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ScaleInfo;->product_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/ScaleInfo;->version:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", procotalType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ScaleInfo;->procotalType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
