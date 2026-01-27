.class final Lcom/google/android/gms/common/internal/zzy;
.super Lcom/google/android/gms/common/internal/zzv;


# instance fields
.field private synthetic val$intent:Landroid/content/Intent;

.field private synthetic val$requestCode:I

.field private synthetic zzfzm:Lcom/google/android/gms/common/api/internal/zzcf;


# direct methods
.method constructor <init>(Landroid/content/Intent;Lcom/google/android/gms/common/api/internal/zzcf;I)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/common/internal/zzy;->val$intent:Landroid/content/Intent;

    iput-object p2, p0, Lcom/google/android/gms/common/internal/zzy;->zzfzm:Lcom/google/android/gms/common/api/internal/zzcf;

    iput p3, p0, Lcom/google/android/gms/common/internal/zzy;->val$requestCode:I

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/zzv;-><init>()V

    return-void
.end method


# virtual methods
.method public final zzale()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/common/internal/zzy;->val$intent:Landroid/content/Intent;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/google/android/gms/common/internal/zzy;->zzfzm:Lcom/google/android/gms/common/api/internal/zzcf;

    iget v2, p0, Lcom/google/android/gms/common/internal/zzy;->val$requestCode:I

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/common/api/internal/zzcf;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_b
    return-void
.end method
