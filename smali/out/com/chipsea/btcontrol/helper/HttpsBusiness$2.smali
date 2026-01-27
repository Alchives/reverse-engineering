.class Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;
.super Ljava/lang/Object;
.source "HttpsBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/helper/HttpsBusiness;->show(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field final synthetic val$text:I


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/helper/HttpsBusiness;I)V
    .registers 3

    .line 100
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;->this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iput p2, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;->val$text:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;->this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->access$100(Lcom/chipsea/btcontrol/helper/HttpsBusiness;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;->val$text:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
