.class Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;
.super Ljava/lang/Object;
.source "BluetoothLeScannerCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScanMsg"
.end annotation


# instance fields
.field public manufacturerData:[B

.field public protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field final synthetic this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;


# direct methods
.method private constructor <init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)V
    .registers 2

    .line 259
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;)V
    .registers 3

    .line 259
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;-><init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)V

    return-void
.end method
