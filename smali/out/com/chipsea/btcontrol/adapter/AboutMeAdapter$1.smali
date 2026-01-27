.class Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;
.super Ljava/lang/Object;
.source "AboutMeAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)V
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 162
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$100(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u7537"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_40

    .line 163
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$200(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/code/listener/OnChangedListener;

    move-result-object v0

    if-eqz v0, :cond_68

    .line 164
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$200(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/code/listener/OnChangedListener;

    move-result-object v0

    invoke-interface {v0, p1, v2}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    .line 165
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$300(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 166
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$300(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->womanIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_68

    .line 169
    :cond_40
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$200(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/code/listener/OnChangedListener;

    move-result-object v0

    if-eqz v0, :cond_68

    .line 170
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$200(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/code/listener/OnChangedListener;

    move-result-object v0

    const/4 v3, 0x1

    invoke-interface {v0, p1, v3}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    .line 171
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$300(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 172
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->access$300(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->womanIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_68
    :goto_68
    return-void
.end method
