.class public Lcom/chipsea/mode/DetailDataItemInfo;
.super Ljava/lang/Object;
.source "DetailDataItemInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private bgId:I

.field private displayValue:Ljava/lang/String;

.field private imageId:I

.field private unit:Ljava/lang/String;

.field private value:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSerialVersionUID()J
    .registers 2

    const-wide/16 v0, 0x1

    return-wide v0
.end method


# virtual methods
.method public getBgId()I
    .registers 2

    .line 57
    iget v0, p0, Lcom/chipsea/mode/DetailDataItemInfo;->bgId:I

    return v0
.end method

.method public getDisplayValue()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/chipsea/mode/DetailDataItemInfo;->displayValue:Ljava/lang/String;

    return-object v0
.end method

.method public getImageId()I
    .registers 2

    .line 33
    iget v0, p0, Lcom/chipsea/mode/DetailDataItemInfo;->imageId:I

    return v0
.end method

.method public getUnit()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/chipsea/mode/DetailDataItemInfo;->unit:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()F
    .registers 2

    .line 41
    iget v0, p0, Lcom/chipsea/mode/DetailDataItemInfo;->value:F

    return v0
.end method

.method public setBgId(I)V
    .registers 2

    .line 61
    iput p1, p0, Lcom/chipsea/mode/DetailDataItemInfo;->bgId:I

    return-void
.end method

.method public setDisplayValue(Ljava/lang/String;)V
    .registers 2

    .line 22
    iput-object p1, p0, Lcom/chipsea/mode/DetailDataItemInfo;->displayValue:Ljava/lang/String;

    return-void
.end method

.method public setImageId(I)V
    .registers 2

    .line 37
    iput p1, p0, Lcom/chipsea/mode/DetailDataItemInfo;->imageId:I

    return-void
.end method

.method public setUnit(Ljava/lang/String;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/chipsea/mode/DetailDataItemInfo;->unit:Ljava/lang/String;

    return-void
.end method

.method public setValue(F)V
    .registers 2

    .line 45
    iput p1, p0, Lcom/chipsea/mode/DetailDataItemInfo;->value:F

    return-void
.end method
