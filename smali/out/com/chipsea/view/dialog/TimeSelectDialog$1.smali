.class Lcom/chipsea/view/dialog/TimeSelectDialog$1;
.super Ljava/lang/Object;
.source "TimeSelectDialog.java"

# interfaces
.implements Lcom/chipsea/code/listener/OnChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/dialog/TimeSelectDialog;->showTimeSateSelectDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/dialog/TimeSelectDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/TimeSelectDialog;)V
    .registers 2

    .line 168
    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog$1;->this$0:Lcom/chipsea/view/dialog/TimeSelectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnChanged(Landroid/view/View;I)V
    .registers 3

    .line 171
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog$1;->this$0:Lcom/chipsea/view/dialog/TimeSelectDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/TimeSelectDialog;->access$000(Lcom/chipsea/view/dialog/TimeSelectDialog;)Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->timeState:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method
