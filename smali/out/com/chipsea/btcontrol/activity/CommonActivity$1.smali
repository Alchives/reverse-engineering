.class Lcom/chipsea/btcontrol/activity/CommonActivity$1;
.super Ljava/lang/Object;
.source "CommonActivity.java"

# interfaces
.implements Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/CommonActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/CommonActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/CommonActivity;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/CommonActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSildingFinish()V
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/CommonActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->finish()V

    return-void
.end method
