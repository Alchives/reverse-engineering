.class public Lcom/chipsea/btcontrol/TextViewSpan1;
.super Landroid/text/style/ClickableSpan;
.source "TextViewSpan1.java"


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/chipsea/btcontrol/TextViewSpan1;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 31
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chipsea/btcontrol/TextViewSpan1;->context:Landroid/content/Context;

    const-class v1, Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 32
    iget-object v0, p0, Lcom/chipsea/btcontrol/TextViewSpan1;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 4

    .line 23
    iget-object v0, p0, Lcom/chipsea/btcontrol/TextViewSpan1;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x1

    .line 25
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    return-void
.end method
