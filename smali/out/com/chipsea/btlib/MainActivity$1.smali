.class Lcom/chipsea/btlib/MainActivity$1;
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

    .line 37
    iput-object p1, p0, Lcom/chipsea/btlib/MainActivity$1;->this$0:Lcom/chipsea/btlib/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 42
    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$1;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil;->openBluetooth(Z)V

    .line 43
    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$1;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil;->startSearching()Z

    return-void
.end method
