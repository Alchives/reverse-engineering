.class final synthetic Lcom/google/android/gms/internal/zzcuk;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/zzcuo;


# instance fields
.field private final zzjxf:Lcom/google/android/gms/internal/zzcui;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/zzcui;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/zzcuk;->zzjxf:Lcom/google/android/gms/internal/zzcui;

    return-void
.end method


# virtual methods
.method public final zzbct()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcuk;->zzjxf:Lcom/google/android/gms/internal/zzcui;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/zzcui;->zzbcs()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
