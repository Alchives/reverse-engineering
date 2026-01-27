.class public final enum Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;
.super Ljava/lang/Enum;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Protocal_Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field public static final enum ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field public static final enum JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field public static final enum LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field public static final enum OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field public static final enum OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field public static final enum UNKNOWN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 67
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const-string v1, "OKOK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    new-instance v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const-string v3, "JD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    new-instance v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const-string v5, "ALIBABA"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    new-instance v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const-string v7, "OKOKCloud"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    new-instance v7, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const-string v9, "LEXIN"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    new-instance v9, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const-string v11, "UNKNOWN"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->UNKNOWN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    .line 66
    sput-object v11, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 66
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;
    .registers 2

    .line 66
    const-class v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;
    .registers 1

    .line 66
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v0}, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    return-object v0
.end method
