.class Lcom/chipsea/btlib/util/CsBtUtil_v11$4;
.super Ljava/lang/Object;
.source "CsBtUtil_v11.java"

# interfaces
.implements Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;->autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V
    .registers 2

    .line 485
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$4;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public success([B)V
    .registers 3

    .line 488
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->stopSeachBindDevice()V

    .line 489
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$4;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$802(Lcom/chipsea/btlib/util/CsBtUtil_v11;[B)[B

    .line 490
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$4;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$700(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Z

    return-void
.end method
