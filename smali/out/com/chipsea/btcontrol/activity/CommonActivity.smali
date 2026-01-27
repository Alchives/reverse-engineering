.class public Lcom/chipsea/btcontrol/activity/CommonActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "CommonActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;
    }
.end annotation


# static fields
.field private static final XDISTANCE_MIN:I = 0x64

.field private static final YDISTANCE_MIN:I = 0x64

.field private static final YSPEED_MIN:I = 0x3e8


# instance fields
.field private distanceX:I

.field private distanceY:I

.field private mInflater:Landroid/view/LayoutInflater;

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field protected mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

.field private xDown:F

.field private xMove:F

.field private yDown:F

.field private yMove:F

.field private ySpeed:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 103
    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceX:I

    .line 104
    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceY:I

    .line 105
    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->ySpeed:I

    return-void
.end method

.method private createVelocityTracker(Landroid/view/MotionEvent;)V
    .registers 3

    .line 164
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    .line 165
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 167
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return-void
.end method

.method private getScrollVelocity()I
    .registers 3

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 184
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    float-to-int v0, v0

    .line 185
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    return v0
.end method

.method private recycleVelocityTracker()V
    .registers 2

    .line 174
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 108
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->createVelocityTracker(Landroid/view/MotionEvent;)V

    .line 110
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_6f

    const/4 v1, 0x1

    const/16 v2, 0x3e8

    const/high16 v3, 0x43480000    # 200.0f

    const/16 v4, -0x64

    const/16 v5, 0x64

    if-eq v0, v1, :cond_4e

    const/4 v1, 0x2

    if-eq v0, v1, :cond_18

    goto :goto_7b

    .line 116
    :cond_18
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->xMove:F

    .line 117
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->yMove:F

    .line 119
    iget v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->xMove:F

    iget v6, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->xDown:F

    sub-float/2addr v1, v6

    float-to-int v1, v1

    iput v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceX:I

    .line 120
    iget v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->yDown:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceY:I

    .line 122
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->getScrollVelocity()I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->ySpeed:I

    .line 127
    iget v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceX:I

    if-le v1, v5, :cond_7b

    iget v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceY:I

    if-ge v1, v5, :cond_7b

    if-le v1, v4, :cond_7b

    if-ge v0, v2, :cond_7b

    .line 128
    iget v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->xDown:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_7b

    .line 129
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->finish()V

    goto :goto_7b

    .line 134
    :cond_4e
    iget v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->xDown:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_6b

    iget v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceY:I

    if-ge v0, v5, :cond_6b

    if-le v0, v4, :cond_6b

    iget v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->ySpeed:I

    if-ge v0, v2, :cond_6b

    .line 135
    iget v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->distanceX:I

    if-ge v0, v4, :cond_66

    .line 136
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onLeft()V

    goto :goto_6b

    :cond_66
    if-le v0, v5, :cond_6b

    .line 138
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onRight()V

    .line 141
    :cond_6b
    :goto_6b
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->recycleVelocityTracker()V

    goto :goto_7b

    .line 112
    :cond_6f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->xDown:F

    .line 113
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->yDown:F

    .line 146
    :cond_7b
    :goto_7b
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public finish()V
    .registers 3

    .line 190
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 191
    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_out:I

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected init()V
    .registers 3

    .line 78
    new-instance v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/CommonActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    .line 79
    sget v1, Lcom/leaone/btcontrol/main/R$id;->parentview:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->parentView:Landroid/widget/LinearLayout;

    .line 80
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->common_back:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->back:Landroid/widget/ImageView;

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->common_middle_text:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->title:Lcom/chipsea/view/text/CustomTextView;

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->common_right_text:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->rightText:Lcom/chipsea/view/text/CustomTextView;

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->slide_layout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/SildingFinishLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    .line 84
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->contentLinearLayout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->title_layout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->titleLayout:Landroid/widget/LinearLayout;

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->back:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->rightText:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    new-instance v1, Lcom/chipsea/btcontrol/activity/CommonActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/CommonActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/CommonActivity;)V

    .line 90
    invoke-virtual {v0, v1}, Lcom/chipsea/view/SildingFinishLayout;->setOnSildingFinishListener(Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;)V

    .line 96
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/SildingFinishLayout;->setTouchView(Landroid/view/View;)V

    .line 97
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 256
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_a

    .line 257
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->finish()V

    goto :goto_17

    .line 258
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->rightText:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_14

    .line 259
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onRightClick()V

    goto :goto_17

    .line 261
    :cond_14
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onOtherClick(Landroid/view/View;)V

    :goto_17
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 58
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_common:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->setContentView(I)V

    .line 60
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->init()V

    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 65
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 66
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method protected onLeft()V
    .registers 1

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method protected onRight()V
    .registers 1

    return-void
.end method

.method protected onRightClick()V
    .registers 1

    return-void
.end method

.method protected setContentSubView(II)V
    .registers 4

    const/4 v0, 0x0

    .line 196
    invoke-virtual {p0, p1, v0, p2, v0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->setContentSubView(IIII)V

    return-void
.end method

.method protected setContentSubView(IIII)V
    .registers 8

    .line 231
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mInflater:Landroid/view/LayoutInflater;

    if-eqz v0, :cond_14

    .line 232
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 234
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    :cond_14
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    if-eqz p1, :cond_31

    if-eqz p3, :cond_1f

    .line 238
    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->title:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p3}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    :cond_1f
    if-eqz p4, :cond_28

    .line 240
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->rightText:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p4}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    :cond_28
    if-eqz p2, :cond_31

    .line 242
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->titleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_31
    return-void
.end method

.method protected setContentSubView(ILjava/lang/String;)V
    .registers 6

    .line 201
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mInflater:Landroid/view/LayoutInflater;

    if-eqz v0, :cond_14

    .line 202
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 204
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    :cond_14
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    if-eqz p1, :cond_1f

    if-eqz p2, :cond_1f

    .line 208
    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->title:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1f
    return-void
.end method

.method protected setRightText(I)V
    .registers 4

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    if-eqz v0, :cond_19

    .line 70
    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->rightText:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->rightText:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_19
    return-void
.end method

.method protected setTitle(Ljava/lang/String;)V
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    if-eqz v0, :cond_b

    if-eqz p1, :cond_b

    .line 215
    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->title:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

.method public setTouchView(Landroid/view/View;)V
    .registers 3

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CommonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/SildingFinishLayout;->setTouchView(Landroid/view/View;)V

    return-void
.end method

.method public showToast(I)V
    .registers 3

    const/4 v0, 0x0

    .line 251
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 247
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
