.class public Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;
.super Ljava/lang/Object;
.source "TosAdapterView.java"

# interfaces
.implements Landroid/view/ContextMenu$ContextMenuInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/wheel/TosAdapterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AdapterContextMenuInfo"
.end annotation


# instance fields
.field public id:J

.field public position:I

.field public targetView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;IJ)V
    .registers 5

    .line 486
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 487
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;->targetView:Landroid/view/View;

    .line 488
    iput p2, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;->position:I

    .line 489
    iput-wide p3, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;->id:J

    return-void
.end method
