.class public Lcom/chipsea/view/dialog/NickNameDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "NickNameDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private _context:Landroid/content/Context;

.field private cancel:Lcom/chipsea/view/text/CustomTextView;

.field private nickname:Lcom/chipsea/view/edit/CustomEditText;

.field private sure:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .line 23
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 24
    iput-object p1, p0, Lcom/chipsea/view/dialog/NickNameDialog;->_context:Landroid/content/Context;

    .line 25
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_nickname:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 27
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 28
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->edit_nickname:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/edit/CustomEditText;

    iput-object p2, p0, Lcom/chipsea/view/dialog/NickNameDialog;->nickname:Lcom/chipsea/view/edit/CustomEditText;

    .line 29
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->edit_cancle:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/text/CustomTextView;

    iput-object p2, p0, Lcom/chipsea/view/dialog/NickNameDialog;->cancel:Lcom/chipsea/view/text/CustomTextView;

    .line 30
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->edit_sure:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/view/dialog/NickNameDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    .line 31
    iget-object p1, p0, Lcom/chipsea/view/dialog/NickNameDialog;->cancel:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    iget-object p1, p0, Lcom/chipsea/view/dialog/NickNameDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private show(I)V
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->_context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public getText()Ljava/lang/Object;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->nickname:Lcom/chipsea/view/edit/CustomEditText;

    if-eqz v0, :cond_9

    .line 49
    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_5e

    .line 60
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/NickNameDialog;->getText()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_58

    invoke-virtual {p0}, Lcom/chipsea/view/dialog/NickNameDialog;->getText()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->isNameOk(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_23

    goto :goto_58

    .line 64
    :cond_23
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/NickNameDialog;->getText()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_52

    .line 65
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/NickNameDialog;->getText()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->isTextLengthLimitOver(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_46

    goto :goto_52

    .line 70
    :cond_46
    iget-object p1, p0, Lcom/chipsea/view/dialog/NickNameDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_5e

    .line 71
    iget-object p1, p0, Lcom/chipsea/view/dialog/NickNameDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_5e

    .line 66
    :cond_52
    :goto_52
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->nameLengthOver:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/NickNameDialog;->show(I)V

    return-void

    .line 61
    :cond_58
    :goto_58
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->nameReinput:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/NickNameDialog;->show(I)V

    return-void

    .line 74
    :cond_5e
    :goto_5e
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/NickNameDialog;->dismiss()V

    return-void
.end method

.method public setText(I)V
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/NickNameDialog;->setText(Ljava/lang/String;)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->nickname:Lcom/chipsea/view/edit/CustomEditText;

    if-eqz v0, :cond_10

    .line 38
    invoke-virtual {v0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setText(Ljava/lang/CharSequence;)V

    .line 39
    iget-object v0, p0, Lcom/chipsea/view/dialog/NickNameDialog;->nickname:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setSelection(I)V

    :cond_10
    return-void
.end method
