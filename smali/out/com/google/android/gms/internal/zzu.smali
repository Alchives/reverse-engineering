.class public final enum Lcom/google/android/gms/internal/zzu;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/gms/internal/zzu;",
        ">;"
    }
.end annotation


# static fields
.field private static enum zzaw:Lcom/google/android/gms/internal/zzu;

.field public static final enum zzax:Lcom/google/android/gms/internal/zzu;

.field private static enum zzay:Lcom/google/android/gms/internal/zzu;

.field private static enum zzaz:Lcom/google/android/gms/internal/zzu;

.field private static final synthetic zzba:[Lcom/google/android/gms/internal/zzu;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Lcom/google/android/gms/internal/zzu;

    const-string v1, "LOW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/zzu;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/gms/internal/zzu;->zzaw:Lcom/google/android/gms/internal/zzu;

    new-instance v0, Lcom/google/android/gms/internal/zzu;

    const-string v1, "NORMAL"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/google/android/gms/internal/zzu;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/gms/internal/zzu;->zzax:Lcom/google/android/gms/internal/zzu;

    new-instance v1, Lcom/google/android/gms/internal/zzu;

    const-string v4, "HIGH"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v5}, Lcom/google/android/gms/internal/zzu;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/google/android/gms/internal/zzu;->zzay:Lcom/google/android/gms/internal/zzu;

    new-instance v1, Lcom/google/android/gms/internal/zzu;

    const-string v4, "IMMEDIATE"

    const/4 v6, 0x3

    invoke-direct {v1, v4, v6}, Lcom/google/android/gms/internal/zzu;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/google/android/gms/internal/zzu;->zzaz:Lcom/google/android/gms/internal/zzu;

    const/4 v4, 0x4

    new-array v4, v4, [Lcom/google/android/gms/internal/zzu;

    sget-object v7, Lcom/google/android/gms/internal/zzu;->zzaw:Lcom/google/android/gms/internal/zzu;

    aput-object v7, v4, v2

    aput-object v0, v4, v3

    sget-object v0, Lcom/google/android/gms/internal/zzu;->zzay:Lcom/google/android/gms/internal/zzu;

    aput-object v0, v4, v5

    aput-object v1, v4, v6

    sput-object v4, Lcom/google/android/gms/internal/zzu;->zzba:[Lcom/google/android/gms/internal/zzu;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/zzu;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/zzu;->zzba:[Lcom/google/android/gms/internal/zzu;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/zzu;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/zzu;

    return-object v0
.end method
