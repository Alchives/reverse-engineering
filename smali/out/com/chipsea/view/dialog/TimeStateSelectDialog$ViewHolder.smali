.class Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;
.super Ljava/lang/Object;
.source "TimeStateSelectDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/TimeStateSelectDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field cancle:Landroid/view/View;

.field state1:Landroid/widget/TextView;

.field state2:Landroid/widget/TextView;

.field state3:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

.field timeCancle:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/TimeStateSelectDialog;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
