.class Lcom/chipsea/btlib/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/MainActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/MainActivity;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/btlib/MainActivity$3;->this$0:Lcom/chipsea/btlib/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 61
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MAC --->  "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btlib/MainActivity$3;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object v0, v0, Lcom/chipsea/btlib/MainActivity;->mac:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "0000000000"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$3;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil;->stopSearching()V

    .line 63
    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$3;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->mac:Ljava/lang/String;

    if-eqz p1, :cond_34

    .line 64
    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$3;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    iget-object v0, p0, Lcom/chipsea/btlib/MainActivity$3;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object v0, v0, Lcom/chipsea/btlib/MainActivity;->mac:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil;->connectBTDevice(Ljava/lang/String;)Z

    :cond_34
    return-void
.end method
