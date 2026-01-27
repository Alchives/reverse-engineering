.class public final Lcom/google/android/gms/fitness/data/Field$zza;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/fitness/data/Field;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "zza"
.end annotation


# static fields
.field public static final zzhcr:Lcom/google/android/gms/fitness/data/Field;

.field public static final zzhcs:Lcom/google/android/gms/fitness/data/Field;

.field public static final zzhct:Lcom/google/android/gms/fitness/data/Field;

.field public static final zzhcu:Lcom/google/android/gms/fitness/data/Field;

.field public static final zzhcv:Lcom/google/android/gms/fitness/data/Field;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "x"

    invoke-static {v0}, Lcom/google/android/gms/fitness/data/Field;->zzhi(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/Field;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/fitness/data/Field$zza;->zzhcr:Lcom/google/android/gms/fitness/data/Field;

    const-string v0, "y"

    invoke-static {v0}, Lcom/google/android/gms/fitness/data/Field;->zzhi(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/Field;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/fitness/data/Field$zza;->zzhcs:Lcom/google/android/gms/fitness/data/Field;

    const-string v0, "z"

    invoke-static {v0}, Lcom/google/android/gms/fitness/data/Field;->zzhi(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/Field;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/fitness/data/Field$zza;->zzhct:Lcom/google/android/gms/fitness/data/Field;

    const-string v0, "debug_session"

    invoke-static {v0}, Lcom/google/android/gms/fitness/data/Field;->zzhm(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/Field;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/fitness/data/Field$zza;->zzhcu:Lcom/google/android/gms/fitness/data/Field;

    const-string v0, "google.android.fitness.SessionV2"

    invoke-static {v0}, Lcom/google/android/gms/fitness/data/Field;->zzhm(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/Field;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/fitness/data/Field$zza;->zzhcv:Lcom/google/android/gms/fitness/data/Field;

    return-void
.end method
