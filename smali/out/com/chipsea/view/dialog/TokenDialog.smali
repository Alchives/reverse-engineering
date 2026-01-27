.class public Lcom/chipsea/view/dialog/TokenDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "TokenDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private sure:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .line 18
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 19
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_token_view:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 21
    iget-object v0, p0, Lcom/chipsea/view/dialog/TokenDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 22
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->tip_sure:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/view/dialog/TokenDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    .line 23
    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 28
    iget-object v0, p0, Lcom/chipsea/view/dialog/TokenDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_f

    .line 29
    iget-object p1, p0, Lcom/chipsea/view/dialog/TokenDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_f

    .line 30
    iget-object p1, p0, Lcom/chipsea/view/dialog/TokenDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TokenDialog;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 33
    :cond_f
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/TokenDialog;->dismiss()V

    return-void
.end method
