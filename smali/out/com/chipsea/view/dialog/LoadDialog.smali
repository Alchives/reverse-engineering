.class public Lcom/chipsea/view/dialog/LoadDialog;
.super Landroid/app/Dialog;
.source "LoadDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/LoadDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private mViewHolder:Lcom/chipsea/view/dialog/LoadDialog$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 25
    iput-object p1, p0, Lcom/chipsea/view/dialog/LoadDialog;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 36
    iput-object p1, p0, Lcom/chipsea/view/dialog/LoadDialog;->context:Landroid/content/Context;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 31
    iput-object p1, p0, Lcom/chipsea/view/dialog/LoadDialog;->context:Landroid/content/Context;

    return-void
.end method

.method public static getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;
    .registers 4

    .line 95
    new-instance v0, Lcom/chipsea/view/dialog/LoadDialog;

    sget v1, Lcom/leaone/btcontrol/view_library/R$style;->dialog_style:I

    invoke-direct {v0, p0, v1}, Lcom/chipsea/view/dialog/LoadDialog;-><init>(Landroid/content/Context;I)V

    .line 96
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 98
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x11

    .line 99
    invoke-virtual {p0, v2}, Landroid/view/Window;->setGravity(I)V

    const/4 v2, 0x0

    .line 101
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 102
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const/high16 v2, 0x3f800000    # 1.0f

    .line 104
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 105
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-object v0
.end method

.method public static getShowDialog(Landroid/content/Context;II)Lcom/chipsea/view/dialog/LoadDialog;
    .registers 6

    .line 114
    new-instance v0, Lcom/chipsea/view/dialog/LoadDialog;

    sget v1, Lcom/leaone/btcontrol/view_library/R$style;->dialog_style:I

    invoke-direct {v0, p0, v1}, Lcom/chipsea/view/dialog/LoadDialog;-><init>(Landroid/content/Context;I)V

    .line 116
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 117
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x11

    .line 118
    invoke-virtual {p0, v2}, Landroid/view/Window;->setGravity(I)V

    .line 119
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 120
    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 121
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 122
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 123
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    return-object v0
.end method


# virtual methods
.method public dismiss()V
    .registers 1

    .line 80
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 41
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 42
    sget p1, Lcom/leaone/btcontrol/view_library/R$layout;->item_issucess_dialog:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/LoadDialog;->setContentView(I)V

    const/4 p1, 0x0

    .line 43
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/LoadDialog;->setCanceledOnTouchOutside(Z)V

    return-void
.end method

.method public show()V
    .registers 1

    .line 72
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
