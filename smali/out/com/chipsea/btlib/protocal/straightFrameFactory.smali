.class public Lcom/chipsea/btlib/protocal/straightFrameFactory;
.super Ljava/lang/Object;
.source "straightFrameFactory.java"


# static fields
.field private static instance:Lcom/chipsea/btlib/protocal/iStraightFrame;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance(Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;)Lcom/chipsea/btlib/protocal/iStraightFrame;
    .registers 2

    .line 10
    sget-object v0, Lcom/chipsea/btlib/protocal/straightFrameFactory$1;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    invoke-virtual {p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_62

    const/4 v0, 0x3

    if-eq p0, v0, :cond_4a

    const/4 v0, 0x4

    if-eq p0, v0, :cond_32

    const/4 v0, 0x5

    if-eq p0, v0, :cond_19

    goto/16 :goto_91

    .line 51
    :cond_19
    sget-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    if-nez p0, :cond_26

    .line 52
    new-instance p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/lxStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto/16 :goto_91

    .line 55
    :cond_26
    instance-of p0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;

    if-nez p0, :cond_91

    .line 56
    new-instance p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/lxStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 41
    :cond_32
    sget-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    if-nez p0, :cond_3e

    .line 42
    new-instance p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/aliStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 45
    :cond_3e
    instance-of p0, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;

    if-nez p0, :cond_91

    .line 46
    new-instance p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/aliStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 31
    :cond_4a
    sget-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    if-nez p0, :cond_56

    .line 32
    new-instance p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 35
    :cond_56
    instance-of p0, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;

    if-nez p0, :cond_91

    .line 36
    new-instance p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 21
    :cond_62
    sget-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    if-nez p0, :cond_6e

    .line 22
    new-instance p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/jdStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 25
    :cond_6e
    instance-of p0, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;

    if-nez p0, :cond_91

    .line 26
    new-instance p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/jdStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 12
    :cond_7a
    sget-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    if-nez p0, :cond_86

    .line 13
    new-instance p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    goto :goto_91

    .line 15
    :cond_86
    instance-of p0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;

    if-nez p0, :cond_91

    .line 16
    new-instance p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;

    invoke-direct {p0}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;-><init>()V

    sput-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    .line 62
    :cond_91
    :goto_91
    sget-object p0, Lcom/chipsea/btlib/protocal/straightFrameFactory;->instance:Lcom/chipsea/btlib/protocal/iStraightFrame;

    return-object p0
.end method
