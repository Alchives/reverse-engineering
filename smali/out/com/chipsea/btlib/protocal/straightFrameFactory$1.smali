.class synthetic Lcom/chipsea/btlib/protocal/straightFrameFactory$1;
.super Ljava/lang/Object;
.source "straightFrameFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/protocal/straightFrameFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 10
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->values()[Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/chipsea/btlib/protocal/straightFrameFactory$1;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    :try_start_9
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/chipsea/btlib/protocal/straightFrameFactory$1;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/chipsea/btlib/protocal/straightFrameFactory$1;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/chipsea/btlib/protocal/straightFrameFactory$1;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/chipsea/btlib/protocal/straightFrameFactory$1;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method
