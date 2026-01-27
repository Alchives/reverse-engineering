.class public final Lcom/google/android/gms/common/images/zzc;
.super Lcom/google/android/gms/common/images/zza;


# instance fields
.field private zzfxm:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;I)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, v0, p2}, Lcom/google/android/gms/common/images/zza;-><init>(Landroid/net/Uri;I)V

    invoke-static {p1}, Lcom/google/android/gms/common/internal/zzc;->zzv(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/google/android/gms/common/images/zzc;->zzfxm:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;Landroid/net/Uri;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/common/images/zza;-><init>(Landroid/net/Uri;I)V

    invoke-static {p1}, Lcom/google/android/gms/common/internal/zzc;->zzv(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/google/android/gms/common/images/zzc;->zzfxm:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Lcom/google/android/gms/common/images/zzc;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x1

    if-ne p0, p1, :cond_a

    return v0

    :cond_a
    check-cast p1, Lcom/google/android/gms/common/images/zzc;

    iget-object v2, p0, Lcom/google/android/gms/common/images/zzc;->zzfxm:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iget-object p1, p1, Lcom/google/android/gms/common/images/zzc;->zzfxm:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    if-eqz p1, :cond_27

    if-eqz v2, :cond_27

    invoke-static {p1, v2}, Lcom/google/android/gms/common/internal/zzbg;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    return v0

    :cond_27
    return v1
.end method

.method public final hashCode()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected final zza(Landroid/graphics/drawable/Drawable;ZZZ)V
    .registers 10

    iget-object v0, p0, Lcom/google/android/gms/common/images/zzc;->zzfxm:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_63

    const/4 v1, 0x0

    if-nez p3, :cond_11

    if-nez p4, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    :cond_11
    const/4 v2, 0x0

    :goto_12
    if-eqz v2, :cond_24

    instance-of v3, v0, Lcom/google/android/gms/internal/zzbfk;

    if-eqz v3, :cond_24

    invoke-static {}, Lcom/google/android/gms/internal/zzbfk;->zzakg()I

    move-result v3

    iget v4, p0, Lcom/google/android/gms/common/images/zzc;->zzfxh:I

    if-eqz v4, :cond_24

    iget v4, p0, Lcom/google/android/gms/common/images/zzc;->zzfxh:I

    if-eq v3, v4, :cond_63

    :cond_24
    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/common/images/zza;->zzc(ZZ)Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_43

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_3c

    instance-of v4, v3, Lcom/google/android/gms/internal/zzbff;

    if-eqz v4, :cond_3d

    check-cast v3, Lcom/google/android/gms/internal/zzbff;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/zzbff;->zzake()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_3d

    :cond_3c
    move-object v3, p3

    :cond_3d
    :goto_3d
    new-instance v4, Lcom/google/android/gms/internal/zzbff;

    invoke-direct {v4, v3, p1}, Lcom/google/android/gms/internal/zzbff;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move-object p1, v4

    :cond_43
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    instance-of v0, v0, Lcom/google/android/gms/internal/zzbfk;

    if-eqz v0, :cond_5a

    if-eqz p4, :cond_50

    iget-object p3, p0, Lcom/google/android/gms/common/images/zzc;->zzfxf:Lcom/google/android/gms/common/images/zzb;

    iget-object p3, p3, Lcom/google/android/gms/common/images/zzb;->uri:Landroid/net/Uri;

    :cond_50
    invoke-static {p3}, Lcom/google/android/gms/internal/zzbfk;->zzn(Landroid/net/Uri;)V

    if-eqz v2, :cond_57

    iget v1, p0, Lcom/google/android/gms/common/images/zzc;->zzfxh:I

    :cond_57
    invoke-static {v1}, Lcom/google/android/gms/internal/zzbfk;->zzcd(I)V

    :cond_5a
    if-eqz p2, :cond_63

    check-cast p1, Lcom/google/android/gms/internal/zzbff;

    const/16 p2, 0xfa

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/zzbff;->startTransition(I)V

    :cond_63
    return-void
.end method
