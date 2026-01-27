.class public Lcom/chipsea/btcontrol/newversion/data/Unit;
.super Ljava/lang/Object;
.source "Unit.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/chipsea/btcontrol/newversion/data/Unit;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field public static DURATION:J = 0x320L


# instance fields
.field private VALUEANIMATOR:Landroid/animation/ValueAnimator;

.field private extX:Ljava/lang/String;

.field private percent:F

.field private positon:I

.field private value:F

.field private valueStr:Ljava/lang/String;

.field private xy:Landroid/graphics/PointF;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(F)V
    .registers 3

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 32
    fill-array-data v0, :array_16

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 59
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    .line 62
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    return-void

    :array_16
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(FI)V
    .registers 4

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 32
    fill-array-data v0, :array_18

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 59
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    .line 65
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    .line 66
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->positon:I

    return-void

    :array_18
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(FLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 32
    fill-array-data v0, :array_1a

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 59
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    .line 82
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    .line 83
    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    .line 84
    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->valueStr:Ljava/lang/String;

    return-void

    :array_1a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/newversion/data/Unit;F)F
    .registers 2

    .line 29
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    return p1
.end method


# virtual methods
.method public cancelToEndAnim()V
    .registers 2

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_d
    const/high16 v0, 0x3f800000    # 1.0f

    .line 118
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    return-void
.end method

.method public clone()Lcom/chipsea/btcontrol/newversion/data/Unit;
    .registers 2

    .line 169
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/data/Unit;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    move-exception v0

    .line 171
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

    .line 28
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/data/Unit;->clone()Lcom/chipsea/btcontrol/newversion/data/Unit;

    move-result-object v0

    return-object v0
.end method

.method public compareTo(Lcom/chipsea/btcontrol/newversion/data/Unit;)I
    .registers 4

    .line 142
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    iget p1, p1, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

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

    .line 28
    check-cast p1, Lcom/chipsea/btcontrol/newversion/data/Unit;

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/data/Unit;->compareTo(Lcom/chipsea/btcontrol/newversion/data/Unit;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 153
    instance-of v0, p1, Lcom/chipsea/btcontrol/newversion/data/Unit;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 154
    :cond_6
    check-cast p1, Lcom/chipsea/btcontrol/newversion/data/Unit;

    .line 155
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    iget v2, p1, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    iget-object v2, p1, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    if-eq v0, v2, :cond_22

    :cond_16
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    if-eqz v0, :cond_23

    iget-object p1, p1, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    .line 156
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_23

    :cond_22
    const/4 v1, 0x1

    :cond_23
    return v1
.end method

.method public getExtX()Ljava/lang/String;
    .registers 2

    .line 110
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    return-object v0
.end method

.method public getPercent()F
    .registers 2

    .line 102
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    return v0
.end method

.method public getPositon()I
    .registers 2

    .line 48
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->positon:I

    return v0
.end method

.method public getValue()F
    .registers 2

    .line 89
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    return v0
.end method

.method public getValueStr()Ljava/lang/String;
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->valueStr:Ljava/lang/String;

    return-object v0
.end method

.method public getXY()Landroid/graphics/PointF;
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->xy:Landroid/graphics/PointF;

    return-object v0
.end method

.method public setExtX(Ljava/lang/String;)V
    .registers 2

    .line 106
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->extX:Ljava/lang/String;

    return-void
.end method

.method public setPercent(F)V
    .registers 2

    .line 98
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->percent:F

    return-void
.end method

.method public setPositon(I)V
    .registers 2

    .line 52
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->positon:I

    return-void
.end method

.method public setValue(F)V
    .registers 2

    .line 70
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    return-void
.end method

.method public setValueStr(Ljava/lang/String;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->valueStr:Ljava/lang/String;

    return-void
.end method

.method public setXY(Landroid/graphics/PointF;)V
    .registers 2

    .line 92
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->xy:Landroid/graphics/PointF;

    return-void
.end method

.method public startAnim(Landroid/animation/TimeInterpolator;)V
    .registers 5

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_35

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->value:F

    float-to-int v0, v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_f

    goto :goto_35

    .line 126
    :cond_f
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_36

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    sget-wide v1, Lcom/chipsea/btcontrol/newversion/data/Unit;->DURATION:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 128
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 129
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/chipsea/btcontrol/newversion/data/Unit$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/data/Unit$1;-><init>(Lcom/chipsea/btcontrol/newversion/data/Unit;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 135
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->VALUEANIMATOR:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_35
    :goto_35
    return-void

    :array_36
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unit{xy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit;->xy:Landroid/graphics/PointF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
