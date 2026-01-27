.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$2;
.super Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;
.source "NewDynamicFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->adapterinit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V
    .registers 2

    .line 209
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(I)Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;
    .registers 3

    .line 212
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;-><init>()V

    if-eqz p1, :cond_13

    const/16 p1, 0xa

    .line 214
    iput p1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->bottom:I

    const-string p1, "#F0F0F0"

    .line 215
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->decorationColor:I

    :cond_13
    return-object v0
.end method
