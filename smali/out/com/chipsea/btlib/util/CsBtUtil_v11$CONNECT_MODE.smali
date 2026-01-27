.class public final enum Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;
.super Ljava/lang/Enum;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CONNECT_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

.field public static final enum Alway_Conn:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

.field public static final enum FSAC:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 123
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    const-string v1, "FSAC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->FSAC:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    new-instance v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    const-string v3, "Alway_Conn"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->Alway_Conn:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 122
    sput-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 122
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;
    .registers 2

    .line 122
    const-class v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;
    .registers 1

    .line 122
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    invoke-virtual {v0}, [Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    return-object v0
.end method
