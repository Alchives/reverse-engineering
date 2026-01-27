.class final synthetic Lcom/google/android/gms/fitness/zzj;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/internal/zzbo;


# static fields
.field static final zzgnw:Lcom/google/android/gms/common/internal/zzbo;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/fitness/zzj;

    invoke-direct {v0}, Lcom/google/android/gms/fitness/zzj;-><init>()V

    sput-object v0, Lcom/google/android/gms/fitness/zzj;->zzgnw:Lcom/google/android/gms/common/internal/zzbo;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zzb(Lcom/google/android/gms/common/api/Result;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/google/android/gms/fitness/result/DailyTotalResult;

    invoke-virtual {p1}, Lcom/google/android/gms/fitness/result/DailyTotalResult;->getTotal()Lcom/google/android/gms/fitness/data/DataSet;

    move-result-object p1

    return-object p1
.end method
