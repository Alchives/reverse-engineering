.class public Lcom/chipsea/view/dialog/HeadPhotoDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "HeadPhotoDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private alum:Landroid/widget/LinearLayout;

.field private camera:Landroid/widget/LinearLayout;

.field private cancelButton:Landroid/widget/ImageView;

.field private mode:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .line 20
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_head_photo:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 23
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->head_camera:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->camera:Landroid/widget/LinearLayout;

    .line 25
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->head_alum:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->alum:Landroid/widget/LinearLayout;

    .line 26
    sget p2, Lcom/leaone/btcontrol/view_library/R$id;->cancel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->cancelButton:Landroid/widget/ImageView;

    .line 27
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->camera:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->alum:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->cancelButton:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getMode()I
    .registers 2

    .line 33
    iget v0, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->mode:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->camera:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_13

    .line 39
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_25

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->mode:I

    .line 41
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->camera:Landroid/widget/LinearLayout;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_25

    .line 43
    :cond_13
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->alum:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_25

    .line 44
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_25

    const/4 p1, 0x1

    .line 45
    iput p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->mode:I

    .line 46
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeadPhotoDialog;->alum:Landroid/widget/LinearLayout;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 49
    :cond_25
    :goto_25
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->dismiss()V

    return-void
.end method
