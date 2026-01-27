.class Lcom/chipsea/view/dialog/PwdChangDialog$1;
.super Ljava/lang/Object;
.source "PwdChangDialog.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/dialog/PwdChangDialog;->initValue(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/dialog/PwdChangDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/PwdChangDialog;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 68
    iget-object p2, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    invoke-static {p2, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->access$200(Lcom/chipsea/view/dialog/PwdChangDialog;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 3

    .line 58
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    iget-object p1, p1, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object p1

    .line 59
    iget-object p2, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    invoke-static {p2}, Lcom/chipsea/view/dialog/PwdChangDialog;->access$000(Lcom/chipsea/view/dialog/PwdChangDialog;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/mode/AccountInfo;->setPassword(Ljava/lang/String;)V

    .line 60
    iget-object p2, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    iget-object p2, p2, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setAccount(Lcom/chipsea/mode/AccountInfo;)V

    .line 61
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->access$100(Lcom/chipsea/view/dialog/PwdChangDialog;)Lcom/chipsea/view/dialog/PwdChangDialog;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 62
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog$1;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->access$100(Lcom/chipsea/view/dialog/PwdChangDialog;)Lcom/chipsea/view/dialog/PwdChangDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->dismiss()V

    :cond_31
    return-void
.end method
