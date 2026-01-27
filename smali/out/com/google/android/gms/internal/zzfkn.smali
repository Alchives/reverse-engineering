.class public final Lcom/google/android/gms/internal/zzfkn;
.super Lcom/google/android/gms/internal/zzfjm;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/zzfjm<",
        "Lcom/google/android/gms/internal/zzfkn;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# instance fields
.field private zzpqb:[Ljava/lang/String;

.field private zzpqc:[Ljava/lang/String;

.field private zzpqd:[I

.field private zzpqe:[J

.field private zzpqf:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzfjm;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/zzfjv;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/zzfjv;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/zzfjv;->zzpnp:[I

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    sget-object v0, Lcom/google/android/gms/internal/zzfjv;->zzpnq:[J

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    sget-object v0, Lcom/google/android/gms/internal/zzfjv;->zzpnq:[J

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpfd:I

    return-void
.end method

.method private zzdaw()Lcom/google/android/gms/internal/zzfkn;
    .registers 4

    :try_start_0
    invoke-super {p0}, Lcom/google/android/gms/internal/zzfjm;->zzdaf()Lcom/google/android/gms/internal/zzfjm;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/zzfkn;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_52

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    if-eqz v1, :cond_15

    array-length v2, v1

    if-lez v2, :cond_15

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    :cond_15
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    if-eqz v1, :cond_24

    array-length v2, v1

    if-lez v2, :cond_24

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    :cond_24
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    if-eqz v1, :cond_33

    array-length v2, v1

    if-lez v2, :cond_33

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    :cond_33
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    if-eqz v1, :cond_42

    array-length v2, v1

    if-lez v2, :cond_42

    invoke-virtual {v1}, [J->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    :cond_42
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    if-eqz v1, :cond_51

    array-length v2, v1

    if-lez v2, :cond_51

    invoke-virtual {v1}, [J->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    :cond_51
    return-object v0

    :catch_52
    move-exception v0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method


# virtual methods
.method public final synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzfkn;->zzdaw()Lcom/google/android/gms/internal/zzfkn;

    move-result-object v0

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/google/android/gms/internal/zzfkn;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/google/android/gms/internal/zzfkn;

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([I[I)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([J[J)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([J[J)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    if-eqz v1, :cond_59

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjo;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_50

    goto :goto_59

    :cond_50
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    iget-object p1, p1, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/zzfjo;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_59
    :goto_59
    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    if-eqz v1, :cond_67

    iget-object p1, p1, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjo;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_66

    goto :goto_67

    :cond_66
    return v2

    :cond_67
    :goto_67
    return v0
.end method

.method public final hashCode()I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0x20f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    if-eqz v1, :cond_51

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjo;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4a

    goto :goto_51

    :cond_4a
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjo;->hashCode()I

    move-result v1

    goto :goto_52

    :cond_51
    :goto_51
    const/4 v1, 0x0

    :goto_52
    add-int/2addr v0, v1

    return v0
.end method

.method public final synthetic zza(Lcom/google/android/gms/internal/zzfjj;)Lcom/google/android/gms/internal/zzfjs;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    move-result v0

    if-eqz v0, :cond_1bf

    const/16 v1, 0xa

    const/4 v2, 0x0

    if-eq v0, v1, :cond_192

    const/16 v1, 0x12

    if-eq v0, v1, :cond_165

    const/16 v1, 0x18

    if-eq v0, v1, :cond_138

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_fb

    const/16 v1, 0x20

    if-eq v0, v1, :cond_ce

    const/16 v1, 0x22

    if-eq v0, v1, :cond_95

    const/16 v1, 0x28

    if-eq v0, v1, :cond_68

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_2e

    invoke-super {p0, p1, v0}, Lcom/google/android/gms/internal/zzfjm;->zza(Lcom/google/android/gms/internal/zzfjj;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_2e
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwi()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zzks(I)I

    move-result v0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->getPosition()I

    move-result v1

    const/4 v3, 0x0

    :goto_3b
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwk()I

    move-result v4

    if-lez v4, :cond_47

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :cond_47
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/zzfjj;->zzmg(I)V

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    if-nez v1, :cond_50

    const/4 v4, 0x0

    goto :goto_51

    :cond_50
    array-length v4, v1

    :goto_51
    add-int/2addr v3, v4

    new-array v5, v3, [J

    if-eqz v4, :cond_59

    invoke-static {v1, v2, v5, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_59
    :goto_59
    if-ge v4, v3, :cond_64

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v1

    aput-wide v1, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_59

    :cond_64
    iput-object v5, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    goto/16 :goto_133

    :cond_68
    invoke-static {p1, v1}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    if-nez v1, :cond_72

    const/4 v3, 0x0

    goto :goto_73

    :cond_72
    array-length v3, v1

    :goto_73
    add-int/2addr v0, v3

    new-array v4, v0, [J

    if-eqz v3, :cond_7b

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_7b
    :goto_7b
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_8b

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v1

    aput-wide v1, v4, v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_7b

    :cond_8b
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v0

    aput-wide v0, v4, v3

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    goto/16 :goto_0

    :cond_95
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwi()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zzks(I)I

    move-result v0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->getPosition()I

    move-result v1

    const/4 v3, 0x0

    :goto_a2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwk()I

    move-result v4

    if-lez v4, :cond_ae

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    add-int/lit8 v3, v3, 0x1

    goto :goto_a2

    :cond_ae
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/zzfjj;->zzmg(I)V

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    if-nez v1, :cond_b7

    const/4 v4, 0x0

    goto :goto_b8

    :cond_b7
    array-length v4, v1

    :goto_b8
    add-int/2addr v3, v4

    new-array v5, v3, [J

    if-eqz v4, :cond_c0

    invoke-static {v1, v2, v5, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_c0
    :goto_c0
    if-ge v4, v3, :cond_cb

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v1

    aput-wide v1, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_c0

    :cond_cb
    iput-object v5, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    goto :goto_133

    :cond_ce
    invoke-static {p1, v1}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    if-nez v1, :cond_d8

    const/4 v3, 0x0

    goto :goto_d9

    :cond_d8
    array-length v3, v1

    :goto_d9
    add-int/2addr v0, v3

    new-array v4, v0, [J

    if-eqz v3, :cond_e1

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_e1
    :goto_e1
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_f1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v1

    aput-wide v1, v4, v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_e1

    :cond_f1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v0

    aput-wide v0, v4, v3

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    goto/16 :goto_0

    :cond_fb
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwi()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zzks(I)I

    move-result v0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->getPosition()I

    move-result v1

    const/4 v3, 0x0

    :goto_108
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwk()I

    move-result v4

    if-lez v4, :cond_114

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_108

    :cond_114
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/zzfjj;->zzmg(I)V

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    if-nez v1, :cond_11d

    const/4 v4, 0x0

    goto :goto_11e

    :cond_11d
    array-length v4, v1

    :goto_11e
    add-int/2addr v3, v4

    new-array v5, v3, [I

    if-eqz v4, :cond_126

    invoke-static {v1, v2, v5, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_126
    :goto_126
    if-ge v4, v3, :cond_131

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v1

    aput v1, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_126

    :cond_131
    iput-object v5, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    :goto_133
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zzkt(I)V

    goto/16 :goto_0

    :cond_138
    invoke-static {p1, v1}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    if-nez v1, :cond_142

    const/4 v3, 0x0

    goto :goto_143

    :cond_142
    array-length v3, v1

    :goto_143
    add-int/2addr v0, v3

    new-array v4, v0, [I

    if-eqz v3, :cond_14b

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_14b
    :goto_14b
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_15b

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v1

    aput v1, v4, v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_14b

    :cond_15b
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v0

    aput v0, v4, v3

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    goto/16 :goto_0

    :cond_165
    invoke-static {p1, v1}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    if-nez v1, :cond_16f

    const/4 v3, 0x0

    goto :goto_170

    :cond_16f
    array-length v3, v1

    :goto_170
    add-int/2addr v0, v3

    new-array v4, v0, [Ljava/lang/String;

    if-eqz v3, :cond_178

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_178
    :goto_178
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_188

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_178

    :cond_188
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v3

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    goto/16 :goto_0

    :cond_192
    invoke-static {p1, v1}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    if-nez v1, :cond_19c

    const/4 v3, 0x0

    goto :goto_19d

    :cond_19c
    array-length v3, v1

    :goto_19d
    add-int/2addr v0, v3

    new-array v4, v0, [Ljava/lang/String;

    if-eqz v3, :cond_1a5

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1a5
    :goto_1a5
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_1b5

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a5

    :cond_1b5
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v3

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    goto/16 :goto_0

    :cond_1bf
    return-object p0
.end method

.method public final zza(Lcom/google/android/gms/internal/zzfjk;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    array-length v0, v0

    if-lez v0, :cond_19

    const/4 v0, 0x0

    :goto_9
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_19

    aget-object v2, v2, v0

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    invoke-virtual {p1, v3, v2}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_19
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    const/4 v0, 0x0

    :goto_21
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x2

    invoke-virtual {p1, v3, v2}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_31
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    if-eqz v0, :cond_47

    array-length v0, v0

    if-lez v0, :cond_47

    const/4 v0, 0x0

    :goto_39
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    array-length v3, v2

    if-ge v0, v3, :cond_47

    const/4 v3, 0x3

    aget v2, v2, v0

    invoke-virtual {p1, v3, v2}, Lcom/google/android/gms/internal/zzfjk;->zzaa(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    :cond_47
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    if-eqz v0, :cond_5d

    array-length v0, v0

    if-lez v0, :cond_5d

    const/4 v0, 0x0

    :goto_4f
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    array-length v3, v2

    if-ge v0, v3, :cond_5d

    const/4 v3, 0x4

    aget-wide v4, v2, v0

    invoke-virtual {p1, v3, v4, v5}, Lcom/google/android/gms/internal/zzfjk;->zzf(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4f

    :cond_5d
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    if-eqz v0, :cond_72

    array-length v0, v0

    if-lez v0, :cond_72

    :goto_64
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    array-length v2, v0

    if-ge v1, v2, :cond_72

    const/4 v2, 0x5

    aget-wide v3, v0, v1

    invoke-virtual {p1, v2, v3, v4}, Lcom/google/android/gms/internal/zzfjk;->zzf(IJ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_64

    :cond_72
    invoke-super {p0, p1}, Lcom/google/android/gms/internal/zzfjm;->zza(Lcom/google/android/gms/internal/zzfjk;)V

    return-void
.end method

.method public final synthetic zzdaf()Lcom/google/android/gms/internal/zzfjm;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/zzfkn;

    return-object v0
.end method

.method public final synthetic zzdag()Lcom/google/android/gms/internal/zzfjs;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/zzfkn;

    return-object v0
.end method

.method protected final zzq()I
    .registers 8

    invoke-super {p0}, Lcom/google/android/gms/internal/zzfjm;->zzq()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    array-length v1, v1

    if-lez v1, :cond_26

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_f
    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqb:[Ljava/lang/String;

    array-length v6, v5

    if-ge v1, v6, :cond_22

    aget-object v5, v5, v1

    if-eqz v5, :cond_1f

    add-int/lit8 v4, v4, 0x1

    invoke-static {v5}, Lcom/google/android/gms/internal/zzfjk;->zztt(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v3, v5

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_22
    add-int/2addr v0, v3

    mul-int/lit8 v4, v4, 0x1

    add-int/2addr v0, v4

    :cond_26
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    if-eqz v1, :cond_47

    array-length v1, v1

    if-lez v1, :cond_47

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_30
    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqc:[Ljava/lang/String;

    array-length v6, v5

    if-ge v1, v6, :cond_43

    aget-object v5, v5, v1

    if-eqz v5, :cond_40

    add-int/lit8 v4, v4, 0x1

    invoke-static {v5}, Lcom/google/android/gms/internal/zzfjk;->zztt(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v3, v5

    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    :cond_43
    add-int/2addr v0, v3

    mul-int/lit8 v4, v4, 0x1

    add-int/2addr v0, v4

    :cond_47
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    if-eqz v1, :cond_64

    array-length v1, v1

    if-lez v1, :cond_64

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_50
    iget-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqd:[I

    array-length v5, v4

    if-ge v1, v5, :cond_5f

    aget v4, v4, v1

    invoke-static {v4}, Lcom/google/android/gms/internal/zzfjk;->zzlh(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    :cond_5f
    add-int/2addr v0, v3

    array-length v1, v4

    mul-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    :cond_64
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    if-eqz v1, :cond_81

    array-length v1, v1

    if-lez v1, :cond_81

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_6d
    iget-object v4, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqe:[J

    array-length v5, v4

    if-ge v1, v5, :cond_7c

    aget-wide v5, v4, v1

    invoke-static {v5, v6}, Lcom/google/android/gms/internal/zzfjk;->zzdi(J)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_6d

    :cond_7c
    add-int/2addr v0, v3

    array-length v1, v4

    mul-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    :cond_81
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    if-eqz v1, :cond_9d

    array-length v1, v1

    if-lez v1, :cond_9d

    const/4 v1, 0x0

    :goto_89
    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkn;->zzpqf:[J

    array-length v4, v3

    if-ge v2, v4, :cond_98

    aget-wide v4, v3, v2

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/zzfjk;->zzdi(J)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_89

    :cond_98
    add-int/2addr v0, v1

    array-length v1, v3

    mul-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    :cond_9d
    return v0
.end method
