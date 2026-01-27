.class public Lcom/chipsea/view/dialog/TipDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "TipDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private cancel:Lcom/chipsea/view/text/CustomTextView;

.field private sure:Lcom/chipsea/view/text/CustomTextView;

.field private tip:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .line 19
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 20
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_tip_view:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 22
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 23
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->tip_text:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/text/CustomTextView;

    iput-object p2, p0, Lcom/chipsea/view/dialog/TipDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    .line 24
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->tip_sure:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/text/CustomTextView;

    iput-object p2, p0, Lcom/chipsea/view/dialog/TipDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    .line 25
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->tip_cancle:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/view/dialog/TipDialog;->cancel:Lcom/chipsea/view/text/CustomTextView;

    .line 27
    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object p1, p0, Lcom/chipsea/view/dialog/TipDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getText()Ljava/lang/Object;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    if-eqz v0, :cond_9

    .line 45
    invoke-virtual {v0}, Lcom/chipsea/view/text/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_f

    .line 65
    iget-object p1, p0, Lcom/chipsea/view/dialog/TipDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_f

    .line 66
    iget-object p1, p0, Lcom/chipsea/view/dialog/TipDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 69
    :cond_f
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/TipDialog;->dismiss()V

    return-void
.end method

.method public setLeftButtonText(I)V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->cancel:Lcom/chipsea/view/text/CustomTextView;

    if-eqz v0, :cond_7

    .line 33
    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    :cond_7
    return-void
.end method

.method public setRightButtonText(I)V
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-eqz v0, :cond_7

    .line 39
    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    :cond_7
    return-void
.end method

.method public setText(I)V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    if-eqz v0, :cond_7

    .line 58
    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    :cond_7
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/chipsea/view/dialog/TipDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    if-eqz v0, :cond_7

    .line 52
    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method
