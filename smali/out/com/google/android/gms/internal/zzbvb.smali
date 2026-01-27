.class public final Lcom/google/android/gms/internal/zzbvb;
.super Ljava/lang/Object;


# instance fields
.field private final zzhek:D

.field private final zzhel:D


# direct methods
.method private constructor <init>(DD)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/gms/internal/zzbvb;->zzhek:D

    iput-wide p3, p0, Lcom/google/android/gms/internal/zzbvb;->zzhel:D

    return-void
.end method

.method synthetic constructor <init>(DDLcom/google/android/gms/internal/zzbva;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/zzbvb;-><init>(DD)V

    return-void
.end method


# virtual methods
.method public final zzf(D)Z
    .registers 6

    iget-wide v0, p0, Lcom/google/android/gms/internal/zzbvb;->zzhek:D

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_e

    iget-wide v0, p0, Lcom/google/android/gms/internal/zzbvb;->zzhel:D

    cmpg-double v2, p1, v0

    if-gtz v2, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method
