.class Lcom/chipsea/code/engine/CsBtEngine$2;
.super Landroid/os/Handler;
.source "CsBtEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/code/engine/CsBtEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;)V
    .registers 2

    .line 373
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$2;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 376
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 377
    iget-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$2;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chipsea/code/engine/CsBtEngine;->access$402(Lcom/chipsea/code/engine/CsBtEngine;Z)Z

    .line 378
    iget-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$2;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {p1}, Lcom/chipsea/code/engine/CsBtEngine;->access$500(Lcom/chipsea/code/engine/CsBtEngine;)Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 379
    iget-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$2;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {p1}, Lcom/chipsea/code/engine/CsBtEngine;->access$500(Lcom/chipsea/code/engine/CsBtEngine;)Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->syncHistoryEnd()V

    :cond_1a
    return-void
.end method
