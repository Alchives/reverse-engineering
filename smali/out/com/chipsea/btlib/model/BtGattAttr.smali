.class public Lcom/chipsea/btlib/model/BtGattAttr;
.super Ljava/lang/Object;
.source "BtGattAttr.java"


# static fields
.field public static BODY_COMPOSITION:Ljava/lang/String;

.field public static BODY_COMPOSITION_HISTORY:Ljava/lang/String;

.field public static BODY_COMPOSITION_MEASUREMENT:Ljava/lang/String;

.field public static CHIPSEA_CHAR_RX_UUID:Ljava/lang/String;

.field public static CHIPSEA_CHAR_TX_UUID:Ljava/lang/String;

.field public static CHIPSEA_SERVICE_UUID:Ljava/lang/String;

.field public static CLIENT_CHARACTERISTIC_CONFIG:Ljava/lang/String;

.field public static CURRENT_TIME:Ljava/lang/String;

.field public static CURRENT_TIME_SERVICE:Ljava/lang/String;

.field public static HEART_RATE_MEASUREMENT:Ljava/lang/String;

.field public static ISSC_CHAR_RX_UUID:Ljava/lang/String;

.field public static ISSC_CHAR_TX_UUID:Ljava/lang/String;

.field public static ISSC_SERVICE_UUID:Ljava/lang/String;

.field public static JD_CHAR_RX_UUID:Ljava/lang/String;

.field public static JD_CHAR_TX_UUID:Ljava/lang/String;

.field public static JD_SERVICE_UUID:Ljava/lang/String;

.field public static LX_DOWN_ACK_UUID:Ljava/lang/String;

.field public static LX_DOWN_WI_UUID:Ljava/lang/String;

.field public static LX_DOWN_WO_UUID:Ljava/lang/String;

.field public static LX_SERVICE_UUID:Ljava/lang/String;

.field public static LX_UP_ACK_UUID:Ljava/lang/String;

.field public static LX_UP_I_UUID:Ljava/lang/String;

.field public static LX_UP_N_UUID:Ljava/lang/String;

.field private static attributes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a37-0000-1000-8000-00805f9b34fb"

    .line 27
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->HEART_RATE_MEASUREMENT:Ljava/lang/String;

    const-string v1, "00002902-0000-1000-8000-00805f9b34fb"

    .line 28
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->CLIENT_CHARACTERISTIC_CONFIG:Ljava/lang/String;

    const-string v1, "0000fff0-0000-1000-8000-00805f9b34fb"

    .line 29
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_SERVICE_UUID:Ljava/lang/String;

    const-string v2, "0000fff1-0000-1000-8000-00805f9b34fb"

    .line 30
    sput-object v2, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_RX_UUID:Ljava/lang/String;

    const-string v3, "0000fff2-0000-1000-8000-00805f9b34fb"

    .line 31
    sput-object v3, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_TX_UUID:Ljava/lang/String;

    .line 34
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_SERVICE_UUID:Ljava/lang/String;

    .line 35
    sput-object v2, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_CHAR_RX_UUID:Ljava/lang/String;

    .line 36
    sput-object v3, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_CHAR_TX_UUID:Ljava/lang/String;

    const-string v1, "D618D000-6000-1000-8000-000000000000"

    .line 39
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->JD_SERVICE_UUID:Ljava/lang/String;

    const-string v1, "D618D002-6000-1000-8000-000000000000"

    .line 40
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->JD_CHAR_RX_UUID:Ljava/lang/String;

    const-string v1, "D618D001-6000-1000-8000-000000000000"

    .line 41
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->JD_CHAR_TX_UUID:Ljava/lang/String;

    const-string v1, "0000181b-0000-1000-8000-00805f9b34fb"

    .line 43
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION:Ljava/lang/String;

    const-string v1, "00002a9c-0000-1000-8000-00805f9b34fb"

    .line 44
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION_MEASUREMENT:Ljava/lang/String;

    const-string v1, "0000fa9c-0000-1000-8000-00805f9b34fb"

    .line 45
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION_HISTORY:Ljava/lang/String;

    const-string v1, "00001805-0000-1000-8000-00805f9b34fb"

    .line 47
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->CURRENT_TIME_SERVICE:Ljava/lang/String;

    const-string v1, "00002a08-0000-1000-8000-00805f9b34fb"

    .line 48
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->CURRENT_TIME:Ljava/lang/String;

    const-string v1, "0000a602-0000-1000-8000-00805f9b34fb"

    .line 50
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_SERVICE_UUID:Ljava/lang/String;

    const-string v1, "0000a620-0000-1000-8000-00805f9b34fb"

    .line 51
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_I_UUID:Ljava/lang/String;

    const-string v1, "0000a621-0000-1000-8000-00805f9b34fb"

    .line 52
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_N_UUID:Ljava/lang/String;

    const-string v1, "0000a622-0000-1000-8000-00805f9b34fb"

    .line 53
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_ACK_UUID:Ljava/lang/String;

    const-string v1, "0000a623-0000-1000-8000-00805f9b34fb"

    .line 54
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_WI_UUID:Ljava/lang/String;

    const-string v1, "0000a624-0000-1000-8000-00805f9b34fb"

    .line 55
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_WO_UUID:Ljava/lang/String;

    const-string v1, "0000a625-0000-1000-8000-00805f9b34fb"

    .line 56
    sput-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_ACK_UUID:Ljava/lang/String;

    const-string v1, "0000180d-0000-1000-8000-00805f9b34fb"

    const-string v2, "Heart Rate Service"

    .line 61
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "0000180a-0000-1000-8000-00805f9b34fb"

    const-string v2, "Device Information Service"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00001800-0000-1000-8000-00805f9b34fb"

    const-string v2, "GATT Profile"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->HEART_RATE_MEASUREMENT:Ljava/lang/String;

    const-string v2, "Heart Rate Measurement"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a29-0000-1000-8000-00805f9b34fb"

    const-string v2, "Manufacturer Name String"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_SERVICE_UUID:Ljava/lang/String;

    const-string v2, "ISSC Service UUID"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_RX_UUID:Ljava/lang/String;

    const-string v2, "ISSC Char RX UUID"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_TX_UUID:Ljava/lang/String;

    const-string v2, "ISSC Char TX UUID"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a00-0000-1000-8000-00805f9b34fb"

    const-string v2, "Device Name"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a01-0000-1000-8000-00805f9b34fb"

    const-string v2, "Appearance"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a04-0000-1000-8000-00805f9b34fb"

    const-string v2, "Peripheral Preferred Connection Parameters"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a24-0000-1000-8000-00805f9b34fb"

    const-string v2, "Model Number String"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a25-0000-1000-8000-00805f9b34fb"

    const-string v2, "Serial Number String"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a27-0000-1000-8000-00805f9b34fb"

    const-string v2, "Hardware Revision String"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a26-0000-1000-8000-00805f9b34fb"

    const-string v2, "Firmware Revision String"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a28-0000-1000-8000-00805f9b34fb"

    const-string v2, "Software Revision String"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a23-0000-1000-8000-00805f9b34fb"

    const-string v2, "System ID"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "00002a2a-0000-1000-8000-00805f9b34fb"

    const-string v2, "IEEE11073-20601 Regulatory Certification Data List"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "49535343-fe7d-4ae5-8fa9-9fafd205e455"

    const-string v2, "ISSC Proprietary Service"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "49535343-6daa-4d02-abf6-19569aca69fe"

    const-string v2, "ISSC Connection Parameter"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    const-string v1, "49535343-aca3-481c-91ec-d85e28a60318"

    const-string v2, "ISSC Air Patch"

    .line 96
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lookup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 100
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->attributes:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_b

    goto :goto_c

    :cond_b
    move-object p1, p0

    :goto_c
    return-object p1
.end method
