.class public Lcom/chipsea/btcontrol/newversion/config/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field public static final ACTION_ADD:Ljava/lang/String; = "ACTION_ADD"

.field public static final ACTION_DATA_FINSH:Ljava/lang/String; = "ACTION_DATA_FINSH"

.field public static final ACTION_DELETE:Ljava/lang/String; = "ACTION_DELETE"

.field public static final ACTION_LOAD_ACCOUNT_DATA_FINISH:Ljava/lang/String; = "ACTION_LOAD_ACCOUNT_DATA_FINISH"

.field public static final ACTION_LOCAL_DATA_FINSH:Ljava/lang/String; = "ACTION_LOCAL_DATA_FINSH"

.field public static final ACTION_UPDATA_UI:Ljava/lang/String; = "ACTION_UPDATA_UI"

.field public static final CURE_DATA:Ljava/lang/String; = "CURE_DATA"

.field public static final CURE_INFO:Ljava/lang/String; = "CURE_INFO"

.field public static final PACKAGE_NAME:Ljava/lang/String; = "com.leaone.btcontrol.en"

.field public static allCount:F = 0.0f

.field public static couts:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static finishWeightDatas:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;",
            ">;"
        }
    .end annotation
.end field

.field public static maxCount:F = 0.0f

.field public static mixCount:F = 0.0f

.field public static upScaleSuccess:Z = false

.field public static value1:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static weightValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static xValue1:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static yValue1:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
