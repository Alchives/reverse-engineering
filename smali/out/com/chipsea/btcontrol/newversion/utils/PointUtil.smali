.class public Lcom/chipsea/btcontrol/newversion/utils/PointUtil;
.super Ljava/lang/Object;
.source "PointUtil.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/chipsea/btcontrol/newversion/utils/PointUtil;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field public static DURATION:J = 0x320L


# instance fields
.field private percent:F

.field private positon:I

.field private value:F

.field private valueStr:Ljava/lang/String;

.field private xText:Ljava/lang/String;

.field private xy:Landroid/graphics/PointF;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(F)V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 56
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->percent:F

    .line 59
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    return-void
.end method

.method public constructor <init>(FI)V
    .registers 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 56
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->percent:F

    .line 62
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    .line 63
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->positon:I

    return-void
.end method

.method public constructor <init>(FILjava/lang/String;)V
    .registers 5

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 56
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->percent:F

    .line 66
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    .line 67
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->positon:I

    .line 68
    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xText:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(FILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 56
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->percent:F

    .line 71
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    .line 72
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->positon:I

    .line 73
    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xText:Ljava/lang/String;

    .line 74
    iput-object p4, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->valueStr:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public clone()Lcom/chipsea/btcontrol/newversion/utils/PointUtil;
    .registers 2

    .line 138
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    move-exception v0

    .line 140
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->clone()Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    move-result-object v0

    return-object v0
.end method

.method public compareTo(Lcom/chipsea/btcontrol/newversion/utils/PointUtil;)I
    .registers 4

    .line 112
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    iget p1, p1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    cmpl-float p1, v0, p1

    if-lez p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, -0x1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 26
    check-cast p1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->compareTo(Lcom/chipsea/btcontrol/newversion/utils/PointUtil;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    .line 123
    instance-of v0, p1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 124
    :cond_6
    check-cast p1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    .line 125
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    iget p1, p1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_11

    const/4 v1, 0x1

    :cond_11
    return v1
.end method

.method public getPercent()F
    .registers 2

    .line 103
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->percent:F

    return v0
.end method

.method public getPositon()I
    .registers 2

    .line 45
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->positon:I

    return v0
.end method

.method public getValue()F
    .registers 2

    .line 77
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    return v0
.end method

.method public getValueStr()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->valueStr:Ljava/lang/String;

    return-object v0
.end method

.method public getXY()Landroid/graphics/PointF;
    .registers 2

    .line 96
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xy:Landroid/graphics/PointF;

    return-object v0
.end method

.method public getxText()Ljava/lang/String;
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xText:Ljava/lang/String;

    return-object v0
.end method

.method public setPercent(F)V
    .registers 2

    .line 99
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->percent:F

    return-void
.end method

.method public setPositon(I)V
    .registers 2

    .line 49
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->positon:I

    return-void
.end method

.method public setValue(F)V
    .registers 2

    .line 81
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->value:F

    return-void
.end method

.method public setValueStr(Ljava/lang/String;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->valueStr:Ljava/lang/String;

    return-void
.end method

.method public setXY(Landroid/graphics/PointF;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xy:Landroid/graphics/PointF;

    return-void
.end method

.method public setxText(Ljava/lang/String;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xText:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PointUtil{xy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->xy:Landroid/graphics/PointF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
