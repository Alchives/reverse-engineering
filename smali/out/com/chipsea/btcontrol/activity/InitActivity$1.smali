.class Lcom/chipsea/btcontrol/activity/InitActivity$1;
.super Ljava/lang/Object;
.source "InitActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/InitActivity;->setBootImage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/InitActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/InitActivity;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/InitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/InitActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 112
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/InitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/InitActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/InitActivity;->access$000(Lcom/chipsea/btcontrol/activity/InitActivity;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/InitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/InitActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/activity/InitActivity;->access$100(Lcom/chipsea/btcontrol/activity/InitActivity;Z)V

    :cond_e
    return-void
.end method
