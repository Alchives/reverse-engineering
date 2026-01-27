.class final Lcom/google/android/gms/internal/zzffg$zzd;
.super Lcom/google/android/gms/internal/zzffg$zza;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/zzffg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "zzd"
.end annotation


# instance fields
.field private final out:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;I)V
    .registers 3

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/zzffg$zza;-><init>(I)V

    const-string p2, "out"

    invoke-static {p1, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private final doFlush()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->buffer:[B

    iget v2, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    iput v3, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    return-void
.end method

.method private final zzls(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int/2addr v0, v1

    if-ge v0, p1, :cond_a

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffg$zzd;->doFlush()V

    :cond_a
    return-void
.end method


# virtual methods
.method public final flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    if-lez v0, :cond_7

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffg$zzd;->doFlush()V

    :cond_7
    return-void
.end method

.method public final write([BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int/2addr v0, v1

    if-lt v0, p3, :cond_14

    iget-object v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->buffer:[B

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    goto :goto_40

    :cond_14
    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->buffer:[B

    iget v2, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    iput v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffg$zzd;->doFlush()V

    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    if-gt p3, v0, :cond_3b

    iget-object v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->buffer:[B

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    goto :goto_40

    :cond_3b
    iget-object v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    :goto_40
    iget p1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    return-void
.end method

.method public final zza(IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg$zza;->zzah(II)V

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/zzffg$zza;->zzdc(J)V

    return-void
.end method

.method public final zza(ILcom/google/android/gms/internal/zzfes;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/zzffg;->zzay(Lcom/google/android/gms/internal/zzfes;)V

    return-void
.end method

.method public final zza(ILcom/google/android/gms/internal/zzfhe;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/zzffg;->zze(Lcom/google/android/gms/internal/zzfhe;)V

    return-void
.end method

.method public final zzaa(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg$zza;->zzah(II)V

    if-ltz p2, :cond_f

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/zzffg$zza;->zzlq(I)V

    return-void

    :cond_f
    int-to-long p1, p2

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/zzffg$zza;->zzdc(J)V

    return-void
.end method

.method public final zzab(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg$zza;->zzah(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/zzffg$zza;->zzlq(I)V

    return-void
.end method

.method public final zzac(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg$zza;->zzah(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/zzffg$zza;->zzlr(I)V

    return-void
.end method

.method public final zzay(Lcom/google/android/gms/internal/zzfes;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfes;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzffg;->zzld(I)V

    invoke-virtual {p1, p0}, Lcom/google/android/gms/internal/zzfes;->zza(Lcom/google/android/gms/internal/zzfer;)V

    return-void
.end method

.method public final zzb(B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    if-ne v0, v1, :cond_9

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffg$zzd;->doFlush()V

    :cond_9
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzffg$zza;->zzc(B)V

    return-void
.end method

.method public final zzb(IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg$zza;->zzah(II)V

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/zzffg$zza;->zzdd(J)V

    return-void
.end method

.method public final zzb(ILcom/google/android/gms/internal/zzfes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/zzffg;->zzab(II)V

    invoke-virtual {p0, v1, p2}, Lcom/google/android/gms/internal/zzffg;->zza(ILcom/google/android/gms/internal/zzfes;)V

    const/4 p1, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    return-void
.end method

.method public final zzb(ILcom/google/android/gms/internal/zzfhe;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Lcom/google/android/gms/internal/zzffg;->zzab(II)V

    invoke-virtual {p0, v1, p2}, Lcom/google/android/gms/internal/zzffg;->zza(ILcom/google/android/gms/internal/zzfhe;)V

    const/4 p1, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    return-void
.end method

.method public final zzct(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/zzffg$zza;->zzdc(J)V

    return-void
.end method

.method public final zzcv(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/zzffg$zza;->zzdd(J)V

    return-void
.end method

.method public final zzd([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/gms/internal/zzffg;->write([BII)V

    return-void
.end method

.method public final zze(Lcom/google/android/gms/internal/zzfhe;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzfhe;->zzho()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzffg;->zzld(I)V

    invoke-interface {p1, p0}, Lcom/google/android/gms/internal/zzfhe;->zza(Lcom/google/android/gms/internal/zzffg;)V

    return-void
.end method

.method public final zzi([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p3}, Lcom/google/android/gms/internal/zzffg;->zzld(I)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/gms/internal/zzffg;->write([BII)V

    return-void
.end method

.method public final zzl(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xb

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg$zza;->zzah(II)V

    int-to-byte p1, p2

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzffg$zza;->zzc(B)V

    return-void
.end method

.method public final zzlc(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_6

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzffg;->zzld(I)V

    return-void

    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/zzffg;->zzct(J)V

    return-void
.end method

.method public final zzld(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzffg$zza;->zzlq(I)V

    return-void
.end method

.method public final zzlf(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzls(I)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzffg$zza;->zzlr(I)V

    return-void
.end method

.method public final zzn(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg;->zzz(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/zzffg;->zzts(Ljava/lang/String;)V

    return-void
.end method

.method public final zzts(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzli(I)I

    move-result v1

    add-int v2, v1, v0

    iget v3, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    if-le v2, v3, :cond_1e

    new-array v1, v0, [B

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v0}, Lcom/google/android/gms/internal/zzfis;->zza(Ljava/lang/CharSequence;[BII)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzffg;->zzld(I)V

    invoke-virtual {p0, v1, v2, v0}, Lcom/google/android/gms/internal/zzfer;->zzd([BII)V

    return-void

    :cond_1e
    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    iget v3, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int/2addr v0, v3

    if-le v2, v0, :cond_28

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffg$zzd;->doFlush()V

    :cond_28
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/zzffg$zzd;->zzli(I)I

    move-result v0

    iget v2, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I
    :try_end_32
    .catch Lcom/google/android/gms/internal/zzfiv; {:try_start_0 .. :try_end_32} :catch_7a

    if-ne v0, v1, :cond_50

    add-int v1, v2, v0

    :try_start_36
    iput v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    iget-object v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->buffer:[B

    iget v3, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    iget v4, p0, Lcom/google/android/gms/internal/zzffg$zzd;->limit:I

    iget v5, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int/2addr v4, v5

    invoke-static {p1, v1, v3, v4}, Lcom/google/android/gms/internal/zzfis;->zza(Ljava/lang/CharSequence;[BII)I

    move-result v1

    iput v2, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int v3, v1, v2

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/zzffg$zza;->zzlq(I)V

    iput v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    goto :goto_61

    :cond_50
    invoke-static {p1}, Lcom/google/android/gms/internal/zzfis;->zzd(Ljava/lang/CharSequence;)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/zzffg$zza;->zzlq(I)V

    iget-object v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->buffer:[B

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    invoke-static {p1, v0, v1, v3}, Lcom/google/android/gms/internal/zzfis;->zza(Ljava/lang/CharSequence;[BII)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    :goto_61
    iget v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I
    :try_end_66
    .catch Lcom/google/android/gms/internal/zzfiv; {:try_start_36 .. :try_end_66} :catch_6e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_36 .. :try_end_66} :catch_67

    return-void

    :catch_67
    move-exception v0

    :try_start_68
    new-instance v1, Lcom/google/android/gms/internal/zzffg$zzc;

    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/zzffg$zzc;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_6e
    move-exception v0

    iget v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    iget v3, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    sub-int/2addr v3, v2

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/google/android/gms/internal/zzffg$zzd;->zzpgb:I

    iput v2, p0, Lcom/google/android/gms/internal/zzffg$zzd;->position:I

    throw v0
    :try_end_7a
    .catch Lcom/google/android/gms/internal/zzfiv; {:try_start_68 .. :try_end_7a} :catch_7a

    :catch_7a
    move-exception v0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzffg;->zza(Ljava/lang/String;Lcom/google/android/gms/internal/zzfiv;)V

    return-void
.end method

.method public final zzz(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    or-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzffg;->zzld(I)V

    return-void
.end method
