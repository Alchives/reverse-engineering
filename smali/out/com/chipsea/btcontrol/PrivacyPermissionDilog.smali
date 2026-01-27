.class public Lcom/chipsea/btcontrol/PrivacyPermissionDilog;
.super Landroid/app/Dialog;
.source "PrivacyPermissionDilog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private agreeTv:Landroid/widget/TextView;

.field private context:Landroid/content/Context;

.field private dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

.field private disAgreeTv:Landroid/widget/TextView;

.field private yisiUserTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chipsea/btcontrol/DilogClickListener;)V
    .registers 4

    .line 29
    sget v0, Lcom/leaone/btcontrol/main/R$style;->mydialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->context:Landroid/content/Context;

    .line 31
    iput-object p2, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

    .line 32
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/leaone/btcontrol/main/R$layout;->privacy_permission_dilog:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 33
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->initView(Landroid/view/View;)V

    const/4 p2, 0x0

    .line 34
    invoke-virtual {p0, p2}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->setCancelable(Z)V

    .line 35
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 6

    .line 39
    sget v0, Lcom/leaone/btcontrol/main/R$id;->connect_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->yisiUserTv:Landroid/widget/TextView;

    .line 40
    sget v0, Lcom/leaone/btcontrol/main/R$id;->agree_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->agreeTv:Landroid/widget/TextView;

    .line 41
    sget v0, Lcom/leaone/btcontrol/main/R$id;->dis_agree_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->disAgreeTv:Landroid/widget/TextView;

    .line 42
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v1, Lcom/leaone/btcontrol/main/R$string;->dilog_privacy_protocol_txt1:I

    .line 43
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 44
    new-instance p1, Lcom/chipsea/btcontrol/TextViewSpan1;

    iget-object v1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->context:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/chipsea/btcontrol/TextViewSpan1;-><init>(Landroid/content/Context;)V

    .line 45
    iget-object v1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v1

    const/16 v2, 0x21

    if-eqz v1, :cond_4a

    const/16 v1, 0x25

    const/16 v3, 0x2c

    .line 46
    invoke-virtual {v0, p1, v1, v3, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_51

    :cond_4a
    const/16 v1, 0x3f

    const/16 v3, 0x50

    .line 48
    invoke-virtual {v0, p1, v1, v3, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 51
    :goto_51
    iget-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->yisiUserTv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->yisiUserTv:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 54
    iget-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->agreeTv:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->disAgreeTv:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->agreeTv:Landroid/widget/TextView;

    if-ne p1, v0, :cond_c

    .line 61
    iget-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

    if-eqz p1, :cond_13

    .line 62
    invoke-interface {p1}, Lcom/chipsea/btcontrol/DilogClickListener;->sure()V

    goto :goto_13

    .line 65
    :cond_c
    iget-object p1, p0, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

    if-eqz p1, :cond_13

    .line 66
    invoke-interface {p1}, Lcom/chipsea/btcontrol/DilogClickListener;->canle()V

    .line 69
    :cond_13
    :goto_13
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->dismiss()V

    return-void
.end method
