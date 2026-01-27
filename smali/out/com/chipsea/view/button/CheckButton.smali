.class public Lcom/chipsea/view/button/CheckButton;
.super Lcom/chipsea/view/text/CustomTextView;
.source "CheckButton.java"


# instance fields
.field private isBound:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 17
    invoke-direct {p0, p1}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 25
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public isBound()Z
    .registers 2

    .line 40
    iget-boolean v0, p0, Lcom/chipsea/view/button/CheckButton;->isBound:Z

    return v0
.end method

.method public setBoundState(Z)V
    .registers 2

    .line 29
    iput-boolean p1, p0, Lcom/chipsea/view/button/CheckButton;->isBound:Z

    if-eqz p1, :cond_f

    .line 31
    sget p1, Lcom/leaone/btcontrol/view_library/R$mipmap;->account_unbound:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/button/CheckButton;->setBackgroundResource(I)V

    .line 32
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->unbound:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/button/CheckButton;->setText(I)V

    goto :goto_19

    .line 34
    :cond_f
    sget p1, Lcom/leaone/btcontrol/view_library/R$mipmap;->account_bound:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/button/CheckButton;->setBackgroundResource(I)V

    .line 35
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->bound:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/button/CheckButton;->setText(I)V

    :goto_19
    return-void
.end method
