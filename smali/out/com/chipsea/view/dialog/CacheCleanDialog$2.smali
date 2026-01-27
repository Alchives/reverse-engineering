.class Lcom/chipsea/view/dialog/CacheCleanDialog$2;
.super Ljava/lang/Object;
.source "CacheCleanDialog.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/CacheCleanDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 7

    .line 65
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x3e9

    if-ne v0, v3, :cond_4f

    .line 66
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$100(Lcom/chipsea/view/dialog/CacheCleanDialog;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_1b

    .line 67
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$100(Lcom/chipsea/view/dialog/CacheCleanDialog;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 68
    :cond_1b
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$200(Lcom/chipsea/view/dialog/CacheCleanDialog;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_2c

    .line 69
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$200(Lcom/chipsea/view/dialog/CacheCleanDialog;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    :cond_2c
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$300(Lcom/chipsea/view/dialog/CacheCleanDialog;)Lcom/chipsea/view/text/CustomTextView;

    move-result-object p1

    if-eqz p1, :cond_3f

    .line 71
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$300(Lcom/chipsea/view/dialog/CacheCleanDialog;)Lcom/chipsea/view/text/CustomTextView;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$string;->cleaned:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 72
    :cond_3f
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/chipsea/view/dialog/CacheCleanDialog$2$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/CacheCleanDialog$2$1;-><init>(Lcom/chipsea/view/dialog/CacheCleanDialog$2;)V

    const-wide/16 v3, 0x12c

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v2

    .line 81
    :cond_4f
    :goto_4f
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$400(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_85

    .line 82
    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v1, v0, :cond_71

    .line 83
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$400(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$drawable;->clean_round_box_on:I

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_82

    .line 85
    :cond_71
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog$2;->this$0:Lcom/chipsea/view/dialog/CacheCleanDialog;

    invoke-static {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->access$400(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$drawable;->clean_round_box_off:I

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_82
    add-int/lit8 v1, v1, 0x1

    goto :goto_4f

    :cond_85
    return v2
.end method
