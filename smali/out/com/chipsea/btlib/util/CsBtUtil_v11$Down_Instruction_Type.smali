.class public final enum Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;
.super Ljava/lang/Enum;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Down_Instruction_Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

.field public static final enum Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 71
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    const-string v1, "Sync_UserInfo"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    aput-object v0, v1, v2

    .line 70
    sput-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;
    .registers 2

    .line 70
    const-class v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;
    .registers 1

    .line 70
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v0}, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    return-object v0
.end method
