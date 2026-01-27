.class final enum Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;
.super Ljava/lang/Enum;
.source "LineGraphicView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Linestyle"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

.field public static final enum Curve:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

.field public static final enum Line:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 31
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    const-string v1, "Line"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->Line:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    const-string v3, "Curve"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->Curve:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 29
    sput-object v3, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->$VALUES:[Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;
    .registers 2

    .line 29
    const-class v0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;
    .registers 1

    .line 29
    sget-object v0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->$VALUES:[Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    invoke-virtual {v0}, [Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    return-object v0
.end method
