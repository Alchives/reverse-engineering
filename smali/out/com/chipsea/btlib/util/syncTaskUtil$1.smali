.class Lcom/chipsea/btlib/util/syncTaskUtil$1;
.super Ljava/lang/Object;
.source "syncTaskUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/syncTaskUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/util/syncTaskUtil;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/util/syncTaskUtil;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btlib/util/syncTaskUtil$1;->this$0:Lcom/chipsea/btlib/util/syncTaskUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil$1;->this$0:Lcom/chipsea/btlib/util/syncTaskUtil;

    invoke-static {v0}, Lcom/chipsea/btlib/util/syncTaskUtil;->access$000(Lcom/chipsea/btlib/util/syncTaskUtil;)V

    return-void
.end method
