.class Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;
.super Ljava/lang/Object;
.source "UpdataServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/service/UpdataServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "updateRunnable"
.end annotation


# instance fields
.field message:Landroid/os/Message;

.field final synthetic this$0:Lcom/chipsea/btcontrol/service/UpdataServer;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/service/UpdataServer;)V
    .registers 2

    .line 158
    iput-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$800(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->message:Landroid/os/Message;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$900(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_15

    .line 164
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$900(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 166
    :cond_15
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 167
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 169
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$1000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v2}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btcontrol/service/UpdataServer;->downloadUpdateFile(Ljava/lang/String;Ljava/io/File;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_4f

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->message:Landroid/os/Message;

    const/4 v1, 0x0

    iput v1, v0, Landroid/os/Message;->what:I
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_45} :catch_46

    goto :goto_4f

    :catch_46
    move-exception v0

    .line 175
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->message:Landroid/os/Message;

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    .line 178
    :cond_4f
    :goto_4f
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$800(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;->message:Landroid/os/Message;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
