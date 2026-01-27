.class public final enum Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;
.super Ljava/lang/Enum;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Weight_Digit"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

.field public static final enum ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

.field public static final enum TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

.field public static final enum ZERO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 79
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    const-string v1, "ZERO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ZERO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    new-instance v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    const-string v3, "ONE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    new-instance v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    const-string v5, "TWO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 78
    sput-object v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;
    .registers 2

    .line 78
    const-class v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;
    .registers 1

    .line 78
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    invoke-virtual {v0}, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    return-object v0
.end method
