.class Lcom/chipsea/view/dialog/CacheCleanDialog$2$1;
.super Ljava/lang/Object;
.source "CacheCleanDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/dialog/CacheCleanDialog$2;->handleMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/view/dialog/CacheCleanDialog$2;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/CacheCleanDialog$2;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2$1;->this$1:Lcom/chipsea/view/dialog/CacheCleanDialog$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2$1;->this$1:Lcom/chipsea/view/dialog/CacheCleanDialog$2;

    iget-object v0, v0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->dismiss()V

    return-void
.end method
