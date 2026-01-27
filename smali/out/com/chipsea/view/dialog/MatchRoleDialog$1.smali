.class Lcom/chipsea/view/dialog/MatchRoleDialog$1;
.super Ljava/lang/Object;
.source "MatchRoleDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/MatchRoleDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/dialog/MatchRoleDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/MatchRoleDialog;)V
    .registers 2

    .line 76
    iput-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog$1;->this$0:Lcom/chipsea/view/dialog/MatchRoleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 79
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog$1;->this$0:Lcom/chipsea/view/dialog/MatchRoleDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/MatchRoleDialog;->dismiss()V

    .line 80
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog$1;->this$0:Lcom/chipsea/view/dialog/MatchRoleDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/MatchRoleDialog;->access$100(Lcom/chipsea/view/dialog/MatchRoleDialog;)Lcom/chipsea/code/listener/OnDialogCloselisenter;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 81
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog$1;->this$0:Lcom/chipsea/view/dialog/MatchRoleDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/MatchRoleDialog;->access$100(Lcom/chipsea/view/dialog/MatchRoleDialog;)Lcom/chipsea/code/listener/OnDialogCloselisenter;

    move-result-object v0

    invoke-interface {v0}, Lcom/chipsea/code/listener/OnDialogCloselisenter;->onDiaglogOverTime()V

    :cond_16
    return-void
.end method
