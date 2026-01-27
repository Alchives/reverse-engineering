.class Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "SettingAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/SettingAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field arrow:Landroid/widget/ImageView;

.field headImage:Landroid/widget/ImageView;

.field headName:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

.field value:Lcom/chipsea/view/text/CustomTextView;

.field wifi:Lcom/chipsea/view/button/SwitchButton;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/adapter/SettingAdapter;)V
    .registers 2

    .line 211
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/adapter/SettingAdapter;Lcom/chipsea/btcontrol/adapter/SettingAdapter$1;)V
    .registers 3

    .line 211
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/SettingAdapter;)V

    return-void
.end method
