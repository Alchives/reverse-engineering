.class public Lcom/chipsea/mode/ProductInfo;
.super Ljava/lang/Object;
.source "ProductInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final COMPANY_ID:I = 0x17

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private address:Ljava/lang/String;

.field private contact:Ljava/lang/String;

.field private count:I

.field private desc:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private phone:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 14
    iput v0, p0, Lcom/chipsea/mode/ProductInfo;->count:I

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/chipsea/mode/ProductInfo;->address:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/chipsea/mode/ProductInfo;->phone:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/chipsea/mode/ProductInfo;->name:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/chipsea/mode/ProductInfo;->desc:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcom/chipsea/mode/ProductInfo;->contact:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/chipsea/mode/ProductInfo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getContact()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/chipsea/mode/ProductInfo;->contact:Ljava/lang/String;

    return-object v0
.end method

.method public getCount()I
    .registers 2

    .line 39
    iget v0, p0, Lcom/chipsea/mode/ProductInfo;->count:I

    return v0
.end method

.method public getDesc()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/chipsea/mode/ProductInfo;->desc:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/chipsea/mode/ProductInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPhone()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/chipsea/mode/ProductInfo;->phone:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lcom/chipsea/mode/ProductInfo;->address:Ljava/lang/String;

    return-void
.end method

.method public setContact(Ljava/lang/String;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/mode/ProductInfo;->contact:Ljava/lang/String;

    return-void
.end method

.method public setDesc(Ljava/lang/String;)V
    .registers 2

    .line 27
    iput-object p1, p0, Lcom/chipsea/mode/ProductInfo;->desc:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcom/chipsea/mode/ProductInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setPhone(Ljava/lang/String;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lcom/chipsea/mode/ProductInfo;->phone:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProductInfo [address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ProductInfo;->address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ProductInfo;->phone:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ProductInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", desc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ProductInfo;->desc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", contact="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/ProductInfo;->contact:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
