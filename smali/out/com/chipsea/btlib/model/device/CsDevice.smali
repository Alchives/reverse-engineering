.class public Lcom/chipsea/btlib/model/device/CsDevice;
.super Ljava/lang/Object;
.source "CsDevice.java"


# instance fields
.field private btMac:Ljava/lang/String;

.field private btName:Ljava/lang/String;

.field private product_id:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBtMac()Ljava/lang/String;
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/chipsea/btlib/model/device/CsDevice;->btMac:Ljava/lang/String;

    return-object v0
.end method

.method public getBtName()Ljava/lang/String;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/chipsea/btlib/model/device/CsDevice;->btName:Ljava/lang/String;

    return-object v0
.end method

.method public getProduct_id()I
    .registers 2

    .line 13
    iget v0, p0, Lcom/chipsea/btlib/model/device/CsDevice;->product_id:I

    return v0
.end method

.method public setBtMac(Ljava/lang/String;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/chipsea/btlib/model/device/CsDevice;->btMac:Ljava/lang/String;

    return-void
.end method

.method public setBtName(Ljava/lang/String;)V
    .registers 2

    .line 21
    iput-object p1, p0, Lcom/chipsea/btlib/model/device/CsDevice;->btName:Ljava/lang/String;

    return-void
.end method

.method public setProduct_id(I)V
    .registers 2

    .line 17
    iput p1, p0, Lcom/chipsea/btlib/model/device/CsDevice;->product_id:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CsDevice [product_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/model/device/CsDevice;->product_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", btName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btlib/model/device/CsDevice;->btName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", btMac="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btlib/model/device/CsDevice;->btMac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
