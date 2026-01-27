.class Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$1;
.super Ljava/lang/Object;
.source "RegisterAndLoginTipDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;-><init>(Landroid/app/Activity;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$1;->this$0:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    .line 33
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$1;->this$0:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;

    invoke-static {p1}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->access$000(Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;)V

    return-void
.end method
