.class Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "ReportDataAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field name:Lcom/chipsea/view/text/CustomTextView;

.field standard:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

.field value:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;)V
    .registers 2

    .line 76
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$1;)V
    .registers 3

    .line 76
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;)V

    return-void
.end method
