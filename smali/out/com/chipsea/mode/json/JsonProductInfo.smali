.class public Lcom/chipsea/mode/json/JsonProductInfo;
.super Ljava/lang/Object;
.source "JsonProductInfo.java"


# instance fields
.field private company_id:I

.field private en:Lcom/chipsea/mode/ProductInfo;

.field private logo_path:Ljava/lang/String;

.field private product_desc:Ljava/lang/String;

.field private product_model:Ljava/lang/String;

.field private zh:Lcom/chipsea/mode/ProductInfo;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x17

    .line 16
    iput v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->company_id:I

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 18
    new-instance v0, Lcom/chipsea/mode/json/JsonProductInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonProductInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonProductInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getCompany_id()I
    .registers 2

    .line 61
    iget v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->company_id:I

    if-nez v0, :cond_6

    const/16 v0, 0x17

    :cond_6
    return v0
.end method

.method public getEn()Lcom/chipsea/mode/ProductInfo;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->en:Lcom/chipsea/mode/ProductInfo;

    return-object v0
.end method

.method public getLogo_path()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->logo_path:Ljava/lang/String;

    return-object v0
.end method

.method public getProduct_desc()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->product_desc:Ljava/lang/String;

    return-object v0
.end method

.method public getProduct_model()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->product_model:Ljava/lang/String;

    return-object v0
.end method

.method public getZh()Lcom/chipsea/mode/ProductInfo;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonProductInfo;->zh:Lcom/chipsea/mode/ProductInfo;

    return-object v0
.end method

.method public setCompany_id(I)V
    .registers 2

    .line 65
    iput p1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->company_id:I

    return-void
.end method

.method public setEn(Lcom/chipsea/mode/ProductInfo;)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->en:Lcom/chipsea/mode/ProductInfo;

    return-void
.end method

.method public setLogo_path(Ljava/lang/String;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->logo_path:Ljava/lang/String;

    return-void
.end method

.method public setProduct_desc(Ljava/lang/String;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->product_desc:Ljava/lang/String;

    return-void
.end method

.method public setProduct_model(Ljava/lang/String;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->product_model:Ljava/lang/String;

    return-void
.end method

.method public setZh(Lcom/chipsea/mode/ProductInfo;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->zh:Lcom/chipsea/mode/ProductInfo;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonProductInfo{zh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->zh:Lcom/chipsea/mode/ProductInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", en="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->en:Lcom/chipsea/mode/ProductInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", product_desc=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->product_desc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", product_model=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonProductInfo;->product_model:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", logo_path=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonProductInfo;->logo_path:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", company_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/JsonProductInfo;->company_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
