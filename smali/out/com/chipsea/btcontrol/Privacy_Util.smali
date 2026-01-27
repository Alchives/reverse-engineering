.class public Lcom/chipsea/btcontrol/Privacy_Util;
.super Ljava/lang/Object;
.source "Privacy_Util.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field private dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/CheckBox;Lcom/chipsea/btcontrol/DilogClickListener;)V
    .registers 8

    .line 21
    iput-object p4, p0, Lcom/chipsea/btcontrol/Privacy_Util;->dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

    .line 22
    new-instance p4, Landroid/text/SpannableStringBuilder;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->register_privacy_protocol_txt:I

    .line 23
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p4, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 24
    new-instance v0, Lcom/chipsea/btcontrol/TextViewSpan1;

    invoke-direct {v0, p1}, Lcom/chipsea/btcontrol/TextViewSpan1;-><init>(Landroid/content/Context;)V

    .line 25
    invoke-static {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p1

    const/16 v1, 0x21

    if-eqz p1, :cond_25

    const/4 p1, 0x7

    const/16 v2, 0x10

    .line 26
    invoke-virtual {p4, v0, p1, v2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2c

    :cond_25
    const/16 p1, 0x1d

    const/16 v2, 0x36

    .line 28
    invoke-virtual {p4, v0, p1, v2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 30
    :goto_2c
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 33
    invoke-virtual {p3, p0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    if-eqz p2, :cond_a

    .line 40
    iget-object p1, p0, Lcom/chipsea/btcontrol/Privacy_Util;->dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

    if-eqz p1, :cond_11

    .line 41
    invoke-interface {p1}, Lcom/chipsea/btcontrol/DilogClickListener;->sure()V

    goto :goto_11

    .line 44
    :cond_a
    iget-object p1, p0, Lcom/chipsea/btcontrol/Privacy_Util;->dilogClickListener:Lcom/chipsea/btcontrol/DilogClickListener;

    if-eqz p1, :cond_11

    .line 45
    invoke-interface {p1}, Lcom/chipsea/btcontrol/DilogClickListener;->canle()V

    :cond_11
    :goto_11
    return-void
.end method
