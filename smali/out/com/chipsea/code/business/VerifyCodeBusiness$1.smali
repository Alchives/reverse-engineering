.class Lcom/chipsea/code/business/VerifyCodeBusiness$1;
.super Landroid/os/Handler;
.source "VerifyCodeBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/code/business/VerifyCodeBusiness;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/VerifyCodeBusiness;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$1;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 32
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1d

    const/4 p1, 0x1

    if-eq v0, p1, :cond_8

    goto :goto_3b

    .line 37
    :cond_8
    iget-object v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$1;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/VerifyCodeBusiness;->access$000(Lcom/chipsea/code/business/VerifyCodeBusiness;)Landroid/widget/TextView;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/code/R$string;->registerGetVerification:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 38
    iget-object v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$1;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/VerifyCodeBusiness;->access$000(Lcom/chipsea/code/business/VerifyCodeBusiness;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    goto :goto_3b

    .line 34
    :cond_1d
    iget-object v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$1;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/VerifyCodeBusiness;->access$000(Lcom/chipsea/code/business/VerifyCodeBusiness;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3b
    return-void
.end method
