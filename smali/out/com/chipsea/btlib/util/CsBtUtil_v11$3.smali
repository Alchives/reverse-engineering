.class Lcom/chipsea/btlib/util/CsBtUtil_v11$3;
.super Ljava/lang/Object;
.source "CsBtUtil_v11.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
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

    .line 428
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$3;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 431
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$3;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isConnected()Z

    move-result v0

    if-nez v0, :cond_18

    .line 432
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$3;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$700(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Z

    .line 433
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$3;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$200(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_18
    return-void
.end method
