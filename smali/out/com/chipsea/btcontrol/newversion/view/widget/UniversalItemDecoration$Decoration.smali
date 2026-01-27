.class public abstract Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;
.super Ljava/lang/Object;
.source "UniversalItemDecoration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Decoration"
.end annotation


# instance fields
.field public bottom:I

.field public left:I

.field public right:I

.field public top:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract drawItemOffsets(Landroid/graphics/Canvas;IIII)V
.end method
