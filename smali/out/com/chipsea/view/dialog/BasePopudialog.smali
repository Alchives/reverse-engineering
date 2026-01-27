.class public Lcom/chipsea/view/dialog/BasePopudialog;
.super Landroid/widget/PopupWindow;
.source "BasePopudialog.java"


# instance fields
.field protected l:Landroid/view/View$OnClickListener;

.field protected mContext:Landroid/content/Context;

.field protected onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 17
    invoke-direct {p0}, Landroid/widget/PopupWindow;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/chipsea/view/dialog/BasePopudialog;->mContext:Landroid/content/Context;

    .line 20
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v0, 0x7e000000

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 21
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    .line 22
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;->setInputMethodMode(I)V

    const/16 v0, 0x10

    .line 23
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/BasePopudialog;->setSoftInputMode(I)V

    .line 24
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;->setOutsideTouchable(Z)V

    .line 25
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;->setFocusable(Z)V

    return-void
.end method


# virtual methods
.method public seOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/chipsea/view/dialog/BasePopudialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/chipsea/view/dialog/BasePopudialog;->l:Landroid/view/View$OnClickListener;

    return-void
.end method
