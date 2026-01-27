.class Lcom/chipsea/view/dialog/CacheCleanDialog$1;
.super Ljava/lang/Object;
.source "CacheCleanDialog.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/dialog/CacheCleanDialog;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$1;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$1;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$000(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/Timer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    return-void
.end method
