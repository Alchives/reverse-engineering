.class Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;
.super Ljava/util/TimerTask;
.source "CacheCleanDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/CacheCleanDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CleanTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V
    .registers 2

    .line 107
    iput-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 110
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$500(Lcom/chipsea/view/dialog/CacheCleanDialog;)I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$400(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_1a

    .line 111
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$502(Lcom/chipsea/view/dialog/CacheCleanDialog;I)I

    .line 113
    :cond_1a
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$508(Lcom/chipsea/view/dialog/CacheCleanDialog;)I

    .line 114
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    iget-object v0, v0, Lcom/chipsea/view/dialog/CacheCleanDialog;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$500(Lcom/chipsea/view/dialog/CacheCleanDialog;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 115
    invoke-static {}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$610()I

    .line 116
    invoke-static {}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$600()I

    move-result v0

    if-ltz v0, :cond_48

    .line 117
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$000(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/Timer;

    move-result-object v0

    new-instance v1, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;

    iget-object v2, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-direct {v1, v2}, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;-><init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_51

    .line 119
    :cond_48
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    iget-object v0, v0, Lcom/chipsea/view/dialog/CacheCleanDialog;->handler:Landroid/os/Handler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_51
    return-void
.end method
