.class public final Lcom/google/android/gms/internal/zzfkq;
.super Lcom/google/android/gms/internal/zzfjm;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/zzfjm<",
        "Lcom/google/android/gms/internal/zzfkq;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# instance fields
.field private tag:Ljava/lang/String;

.field private zzala:I

.field private zzmsn:Z

.field private zzofi:Lcom/google/android/gms/internal/zzfks;

.field public zzpql:J

.field public zzpqm:J

.field private zzpqn:J

.field private zzpqo:I

.field private zzpqp:[Lcom/google/android/gms/internal/zzfkr;

.field private zzpqq:[B

.field private zzpqr:Lcom/google/android/gms/internal/zzfko;

.field public zzpqs:[B

.field private zzpqt:Ljava/lang/String;

.field private zzpqu:Ljava/lang/String;

.field private zzpqv:Lcom/google/android/gms/internal/zzfkn;

.field private zzpqw:Ljava/lang/String;

.field public zzpqx:J

.field private zzpqy:Lcom/google/android/gms/internal/zzfkp;

.field public zzpqz:[B

.field private zzpra:Ljava/lang/String;

.field private zzprb:I

.field private zzprc:[I

.field private zzprd:J


# direct methods
.method public constructor <init>()V
    .registers 8

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzfjm;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    const-string v2, ""

    iput-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    const/4 v3, 0x0

    iput v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    iput v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    iput-boolean v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    invoke-static {}, Lcom/google/android/gms/internal/zzfkr;->zzdba()[Lcom/google/android/gms/internal/zzfkr;

    move-result-object v4

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    sget-object v4, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    const/4 v4, 0x0

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    sget-object v5, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    iput-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    iput-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    iput-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    iput-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    const-wide/32 v5, 0x2bf20

    iput-wide v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    sget-object v5, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    iput-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    iput-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    iput v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzprb:I

    sget-object v2, Lcom/google/android/gms/internal/zzfjv;->zzpnp:[I

    iput-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpfd:I

    return-void
.end method

.method private final zzar(Lcom/google/android/gms/internal/zzfjj;)Lcom/google/android/gms/internal/zzfkq;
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

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_1a8

    invoke-super {p0, p1, v0}, Lcom/google/android/gms/internal/zzfjm;->zza(Lcom/google/android/gms/internal/zzfjj;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :sswitch_f
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    goto :goto_0

    :sswitch_16
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    if-nez v0, :cond_21

    new-instance v0, Lcom/google/android/gms/internal/zzfks;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzfks;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    :cond_21
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    goto/16 :goto_147

    :sswitch_25
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    goto :goto_0

    :sswitch_2c
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    goto :goto_0

    :sswitch_33
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwi()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zzks(I)I

    move-result v0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->getPosition()I

    move-result v2

    const/4 v3, 0x0

    :goto_40
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwk()I

    move-result v4

    if-lez v4, :cond_4c

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_40

    :cond_4c
    invoke-virtual {p1, v2}, Lcom/google/android/gms/internal/zzfjj;->zzmg(I)V

    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    if-nez v2, :cond_55

    const/4 v4, 0x0

    goto :goto_56

    :cond_55
    array-length v4, v2

    :goto_56
    add-int/2addr v3, v4

    new-array v5, v3, [I

    if-eqz v4, :cond_5e

    invoke-static {v2, v1, v5, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_5e
    :goto_5e
    if-ge v4, v3, :cond_69

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v1

    aput v1, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5e

    :cond_69
    iput-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zzkt(I)V

    goto :goto_0

    :sswitch_6f
    const/16 v0, 0xa0

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    if-nez v2, :cond_7b

    const/4 v3, 0x0

    goto :goto_7c

    :cond_7b
    array-length v3, v2

    :goto_7c
    add-int/2addr v0, v3

    new-array v4, v0, [I

    if-eqz v3, :cond_84

    invoke-static {v2, v1, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_84
    :goto_84
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_94

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v1

    aput v1, v4, v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_84

    :cond_94
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v0

    aput v0, v4, v3

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    goto/16 :goto_0

    :sswitch_9e
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->getPosition()I

    move-result v1

    :try_start_a2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v2

    if-eqz v2, :cond_ca

    const/4 v3, 0x1

    if-eq v2, v3, :cond_ca

    const/4 v3, 0x2

    if-ne v2, v3, :cond_af

    goto :goto_ca

    :cond_af
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const/16 v4, 0x2d

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " is not a valid enum InternalEvent"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_ca
    :goto_ca
    iput v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzprb:I
    :try_end_cc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a2 .. :try_end_cc} :catch_ce

    goto/16 :goto_0

    :catch_ce
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/zzfjj;->zzmg(I)V

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/zzfjm;->zza(Lcom/google/android/gms/internal/zzfjj;I)Z

    goto/16 :goto_0

    :sswitch_d6
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    goto/16 :goto_0

    :sswitch_de
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    goto/16 :goto_0

    :sswitch_e6
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    if-nez v0, :cond_f1

    new-instance v0, Lcom/google/android/gms/internal/zzfkp;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzfkp;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    :cond_f1
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    goto :goto_147

    :sswitch_f4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcwh()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    goto/16 :goto_0

    :sswitch_fc
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    goto/16 :goto_0

    :sswitch_104
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    goto/16 :goto_0

    :sswitch_10c
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    goto/16 :goto_0

    :sswitch_114
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvw()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    goto/16 :goto_0

    :sswitch_11c
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvz()Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    goto/16 :goto_0

    :sswitch_124
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    if-nez v0, :cond_12f

    new-instance v0, Lcom/google/android/gms/internal/zzfko;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzfko;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    :cond_12f
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    goto :goto_147

    :sswitch_132
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    goto/16 :goto_0

    :sswitch_13a
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    if-nez v0, :cond_145

    new-instance v0, Lcom/google/android/gms/internal/zzfkn;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzfkn;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    :cond_145
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    :goto_147
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zza(Lcom/google/android/gms/internal/zzfjs;)V

    goto/16 :goto_0

    :sswitch_14c
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    goto/16 :goto_0

    :sswitch_154
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    goto/16 :goto_0

    :sswitch_15c
    const/16 v0, 0x1a

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/zzfjv;->zzb(Lcom/google/android/gms/internal/zzfjj;I)I

    move-result v0

    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    if-nez v2, :cond_168

    const/4 v3, 0x0

    goto :goto_169

    :cond_168
    array-length v3, v2

    :goto_169
    add-int/2addr v0, v3

    new-array v4, v0, [Lcom/google/android/gms/internal/zzfkr;

    if-eqz v3, :cond_171

    invoke-static {v2, v1, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_171
    :goto_171
    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_187

    new-instance v1, Lcom/google/android/gms/internal/zzfkr;

    invoke-direct {v1}, Lcom/google/android/gms/internal/zzfkr;-><init>()V

    aput-object v1, v4, v3

    aget-object v1, v4, v3

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/zzfjj;->zza(Lcom/google/android/gms/internal/zzfjs;)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvt()I

    add-int/lit8 v3, v3, 0x1

    goto :goto_171

    :cond_187
    new-instance v0, Lcom/google/android/gms/internal/zzfkr;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzfkr;-><init>()V

    aput-object v0, v4, v3

    aget-object v0, v4, v3

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/zzfjj;->zza(Lcom/google/android/gms/internal/zzfjs;)V

    iput-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    goto/16 :goto_0

    :sswitch_197
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    goto/16 :goto_0

    :sswitch_19f
    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjj;->zzcvv()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    goto/16 :goto_0

    :sswitch_1a7
    return-object p0

    :sswitch_data_1a8
    .sparse-switch
        0x0 -> :sswitch_1a7
        0x8 -> :sswitch_19f
        0x12 -> :sswitch_197
        0x1a -> :sswitch_15c
        0x22 -> :sswitch_154
        0x32 -> :sswitch_14c
        0x3a -> :sswitch_13a
        0x42 -> :sswitch_132
        0x4a -> :sswitch_124
        0x50 -> :sswitch_11c
        0x58 -> :sswitch_114
        0x60 -> :sswitch_10c
        0x6a -> :sswitch_104
        0x72 -> :sswitch_fc
        0x78 -> :sswitch_f4
        0x82 -> :sswitch_e6
        0x88 -> :sswitch_de
        0x92 -> :sswitch_d6
        0x98 -> :sswitch_9e
        0xa0 -> :sswitch_6f
        0xa2 -> :sswitch_33
        0xa8 -> :sswitch_2c
        0xb0 -> :sswitch_25
        0xba -> :sswitch_16
        0xc2 -> :sswitch_f
    .end sparse-switch
.end method

.method private final zzdaz()Lcom/google/android/gms/internal/zzfkq;
    .registers 5

    :try_start_0
    invoke-super {p0}, Lcom/google/android/gms/internal/zzfjm;->zzdaf()Lcom/google/android/gms/internal/zzfjm;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/zzfkq;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_6b

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    if-eqz v1, :cond_2b

    array-length v2, v1

    if-lez v2, :cond_2b

    array-length v1, v1

    new-array v1, v1, [Lcom/google/android/gms/internal/zzfkr;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    const/4 v1, 0x0

    :goto_13
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    array-length v3, v2

    if-ge v1, v3, :cond_2b

    aget-object v3, v2, v1

    if-eqz v3, :cond_28

    iget-object v3, v0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/zzfkr;

    aput-object v2, v3, v1

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_2b
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    if-eqz v1, :cond_37

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/zzfko;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    :cond_37
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    if-eqz v1, :cond_43

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/zzfkn;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    :cond_43
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/zzfkp;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    :cond_4f
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    if-eqz v1, :cond_5e

    array-length v2, v1

    if-lez v2, :cond_5e

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    :cond_5e
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    if-eqz v1, :cond_6a

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjs;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/zzfks;

    iput-object v1, v0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    :cond_6a
    return-object v0

    :catch_6b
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

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzfkq;->zzdaz()Lcom/google/android/gms/internal/zzfkq;

    move-result-object v0

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/google/android/gms/internal/zzfkq;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/google/android/gms/internal/zzfkq;

    iget-wide v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_15

    return v2

    :cond_15
    iget-wide v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_1e

    return v2

    :cond_1e
    iget-wide v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_27

    return v2

    :cond_27
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    if-nez v1, :cond_30

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    if-eqz v1, :cond_39

    return v2

    :cond_30
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    return v2

    :cond_39
    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    iget v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    if-eq v1, v3, :cond_40

    return v2

    :cond_40
    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    iget v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    if-eq v1, v3, :cond_47

    return v2

    :cond_47
    iget-boolean v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    iget-boolean v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    if-eq v1, v3, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    if-nez v1, :cond_6d

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    if-eqz v1, :cond_76

    return v2

    :cond_6d
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/zzfko;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_76

    return v2

    :cond_76
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_81

    return v2

    :cond_81
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    if-nez v1, :cond_8a

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    if-eqz v1, :cond_93

    return v2

    :cond_8a
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_93

    return v2

    :cond_93
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    if-nez v1, :cond_9c

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    if-eqz v1, :cond_a5

    return v2

    :cond_9c
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a5

    return v2

    :cond_a5
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    if-nez v1, :cond_ae

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    if-eqz v1, :cond_b7

    return v2

    :cond_ae
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/zzfkn;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b7

    return v2

    :cond_b7
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    if-nez v1, :cond_c0

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    if-eqz v1, :cond_c9

    return v2

    :cond_c0
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c9

    return v2

    :cond_c9
    iget-wide v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_d2

    return v2

    :cond_d2
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    if-nez v1, :cond_db

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    if-eqz v1, :cond_e4

    return v2

    :cond_db
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/zzfkp;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e4

    return v2

    :cond_e4
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_ef

    return v2

    :cond_ef
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    if-nez v1, :cond_f8

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    if-eqz v1, :cond_101

    return v2

    :cond_f8
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_101

    return v2

    :cond_101
    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprb:I

    iget v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzprb:I

    if-eq v1, v3, :cond_108

    return v2

    :cond_108
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjq;->equals([I[I)Z

    move-result v1

    if-nez v1, :cond_113

    return v2

    :cond_113
    iget-wide v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_11c

    return v2

    :cond_11c
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    if-nez v1, :cond_125

    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    if-eqz v1, :cond_12e

    return v2

    :cond_125
    iget-object v3, p1, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/zzfks;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12e

    return v2

    :cond_12e
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    if-eqz v1, :cond_144

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjo;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13b

    goto :goto_144

    :cond_13b
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    iget-object p1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/zzfjo;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_144
    :goto_144
    iget-object v1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    if-eqz v1, :cond_152

    iget-object p1, p1, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfjo;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_151

    goto :goto_152

    :cond_151
    return v2

    :cond_152
    :goto_152
    return v0
.end method

.method public final hashCode()I
    .registers 9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0x20f

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    const/16 v3, 0x20

    ushr-long v4, v1, v3

    xor-long/2addr v1, v4

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    ushr-long v4, v1, v3

    xor-long/2addr v1, v4

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    ushr-long v4, v1, v3

    xor-long/2addr v1, v4

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_34

    const/4 v1, 0x0

    goto :goto_38

    :cond_34
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_38
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    if-eqz v1, :cond_4c

    const/16 v1, 0x4cf

    goto :goto_4e

    :cond_4c
    const/16 v1, 0x4d5

    :goto_4e
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    mul-int/lit8 v0, v0, 0x1f

    if-nez v1, :cond_69

    const/4 v1, 0x0

    goto :goto_6d

    :cond_69
    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfko;->hashCode()I

    move-result v1

    :goto_6d
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    if-nez v1, :cond_7f

    const/4 v1, 0x0

    goto :goto_83

    :cond_7f
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_83
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    if-nez v1, :cond_8c

    const/4 v1, 0x0

    goto :goto_90

    :cond_8c
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_90
    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    mul-int/lit8 v0, v0, 0x1f

    if-nez v1, :cond_99

    const/4 v1, 0x0

    goto :goto_9d

    :cond_99
    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfkn;->hashCode()I

    move-result v1

    :goto_9d
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    if-nez v1, :cond_a6

    const/4 v1, 0x0

    goto :goto_aa

    :cond_a6
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_aa
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    ushr-long v6, v4, v3

    xor-long/2addr v4, v6

    long-to-int v1, v4

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    mul-int/lit8 v0, v0, 0x1f

    if-nez v1, :cond_bc

    const/4 v1, 0x0

    goto :goto_c0

    :cond_bc
    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfkp;->hashCode()I

    move-result v1

    :goto_c0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    if-nez v1, :cond_d2

    const/4 v1, 0x0

    goto :goto_d6

    :cond_d2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_d6
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprb:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjq;->hashCode([I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    ushr-long v6, v4, v3

    xor-long v3, v4, v6

    long-to-int v1, v3

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    mul-int/lit8 v0, v0, 0x1f

    if-nez v1, :cond_f7

    const/4 v1, 0x0

    goto :goto_fb

    :cond_f7
    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfks;->hashCode()I

    move-result v1

    :goto_fb
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    if-eqz v1, :cond_111

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjo;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10b

    goto :goto_111

    :cond_10b
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpnc:Lcom/google/android/gms/internal/zzfjo;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfjo;->hashCode()I

    move-result v2

    :cond_111
    :goto_111
    add-int/2addr v0, v2

    return v0
.end method

.method public final synthetic zza(Lcom/google/android/gms/internal/zzfjj;)Lcom/google/android/gms/internal/zzfjs;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/zzfkq;->zzar(Lcom/google/android/gms/internal/zzfjj;)Lcom/google/android/gms/internal/zzfkq;

    move-result-object p1

    return-object p1
.end method

.method public final zza(Lcom/google/android/gms/internal/zzfjk;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    invoke-virtual {p1, v4, v0, v1}, Lcom/google/android/gms/internal/zzfjk;->zzf(IJ)V

    :cond_c
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_1e

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const/4 v0, 0x2

    iget-object v4, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    invoke-virtual {p1, v0, v4}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_1e
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    const/4 v4, 0x0

    if-eqz v0, :cond_37

    array-length v0, v0

    if-lez v0, :cond_37

    const/4 v0, 0x0

    :goto_27
    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    array-length v6, v5

    if-ge v0, v6, :cond_37

    aget-object v5, v5, v0

    if-eqz v5, :cond_34

    const/4 v6, 0x3

    invoke-virtual {p1, v6, v5}, Lcom/google/android/gms/internal/zzfjk;->zza(ILcom/google/android/gms/internal/zzfjs;)V

    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_37
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    sget-object v5, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    invoke-static {v0, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_47

    const/4 v0, 0x4

    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    invoke-virtual {p1, v0, v5}, Lcom/google/android/gms/internal/zzfjk;->zzc(I[B)V

    :cond_47
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    sget-object v5, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    invoke-static {v0, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_57

    const/4 v0, 0x6

    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    invoke-virtual {p1, v0, v5}, Lcom/google/android/gms/internal/zzfjk;->zzc(I[B)V

    :cond_57
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    if-eqz v0, :cond_5f

    const/4 v5, 0x7

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zza(ILcom/google/android/gms/internal/zzfjs;)V

    :cond_5f
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    if-eqz v0, :cond_70

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70

    const/16 v0, 0x8

    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    invoke-virtual {p1, v0, v5}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_70
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    if-eqz v0, :cond_79

    const/16 v5, 0x9

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zza(ILcom/google/android/gms/internal/zzfjs;)V

    :cond_79
    iget-boolean v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    if-eqz v0, :cond_82

    const/16 v5, 0xa

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zzl(IZ)V

    :cond_82
    iget v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    if-eqz v0, :cond_8b

    const/16 v5, 0xb

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zzaa(II)V

    :cond_8b
    iget v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    if-eqz v0, :cond_94

    const/16 v5, 0xc

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zzaa(II)V

    :cond_94
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    if-eqz v0, :cond_a5

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5

    const/16 v0, 0xd

    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    invoke-virtual {p1, v0, v5}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_a5
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    if-eqz v0, :cond_b6

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b6

    const/16 v0, 0xe

    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    invoke-virtual {p1, v0, v5}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_b6
    iget-wide v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    const-wide/32 v7, 0x2bf20

    cmp-long v0, v5, v7

    if-eqz v0, :cond_c4

    const/16 v0, 0xf

    invoke-virtual {p1, v0, v5, v6}, Lcom/google/android/gms/internal/zzfjk;->zzg(IJ)V

    :cond_c4
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    if-eqz v0, :cond_cd

    const/16 v5, 0x10

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zza(ILcom/google/android/gms/internal/zzfjs;)V

    :cond_cd
    iget-wide v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    cmp-long v0, v5, v2

    if-eqz v0, :cond_d8

    const/16 v0, 0x11

    invoke-virtual {p1, v0, v5, v6}, Lcom/google/android/gms/internal/zzfjk;->zzf(IJ)V

    :cond_d8
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    sget-object v5, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    invoke-static {v0, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_e9

    const/16 v0, 0x12

    iget-object v5, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    invoke-virtual {p1, v0, v5}, Lcom/google/android/gms/internal/zzfjk;->zzc(I[B)V

    :cond_e9
    iget v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzprb:I

    if-eqz v0, :cond_f2

    const/16 v5, 0x13

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zzaa(II)V

    :cond_f2
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    if-eqz v0, :cond_108

    array-length v0, v0

    if-lez v0, :cond_108

    :goto_f9
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    array-length v5, v0

    if-ge v4, v5, :cond_108

    const/16 v5, 0x14

    aget v0, v0, v4

    invoke-virtual {p1, v5, v0}, Lcom/google/android/gms/internal/zzfjk;->zzaa(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_f9

    :cond_108
    iget-wide v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_113

    const/16 v0, 0x15

    invoke-virtual {p1, v0, v4, v5}, Lcom/google/android/gms/internal/zzfjk;->zzf(IJ)V

    :cond_113
    iget-wide v4, p0, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_11e

    const/16 v0, 0x16

    invoke-virtual {p1, v0, v4, v5}, Lcom/google/android/gms/internal/zzfjk;->zzf(IJ)V

    :cond_11e
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    if-eqz v0, :cond_127

    const/16 v2, 0x17

    invoke-virtual {p1, v2, v0}, Lcom/google/android/gms/internal/zzfjk;->zza(ILcom/google/android/gms/internal/zzfjs;)V

    :cond_127
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    if-eqz v0, :cond_138

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_138

    const/16 v0, 0x18

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/zzfjk;->zzn(ILjava/lang/String;)V

    :cond_138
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

    check-cast v0, Lcom/google/android/gms/internal/zzfkq;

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

    check-cast v0, Lcom/google/android/gms/internal/zzfkq;

    return-object v0
.end method

.method protected final zzq()I
    .registers 13

    invoke-super {p0}, Lcom/google/android/gms/internal/zzfjm;->zzq()I

    move-result v0

    iget-wide v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpql:J

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-eqz v6, :cond_12

    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/zzfjk;->zzc(IJ)I

    move-result v1

    add-int/2addr v0, v1

    :cond_12
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    const/4 v2, 0x2

    const-string v6, ""

    if-eqz v1, :cond_26

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->tag:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/zzfjk;->zzo(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_26
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    const/4 v7, 0x0

    if-eqz v1, :cond_41

    array-length v1, v1

    if-lez v1, :cond_41

    const/4 v1, 0x0

    :goto_2f
    iget-object v8, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqp:[Lcom/google/android/gms/internal/zzfkr;

    array-length v9, v8

    if-ge v1, v9, :cond_41

    aget-object v8, v8, v1

    if-eqz v8, :cond_3e

    const/4 v9, 0x3

    invoke-static {v9, v8}, Lcom/google/android/gms/internal/zzfjk;->zzb(ILcom/google/android/gms/internal/zzfjs;)I

    move-result v8

    add-int/2addr v0, v8

    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    :cond_41
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    sget-object v8, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    invoke-static {v1, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_53

    const/4 v1, 0x4

    iget-object v8, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqq:[B

    invoke-static {v1, v8}, Lcom/google/android/gms/internal/zzfjk;->zzd(I[B)I

    move-result v1

    add-int/2addr v0, v1

    :cond_53
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    sget-object v8, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    invoke-static {v1, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_65

    const/4 v1, 0x6

    iget-object v8, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqs:[B

    invoke-static {v1, v8}, Lcom/google/android/gms/internal/zzfjk;->zzd(I[B)I

    move-result v1

    add-int/2addr v0, v1

    :cond_65
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqv:Lcom/google/android/gms/internal/zzfkn;

    if-eqz v1, :cond_6f

    const/4 v8, 0x7

    invoke-static {v8, v1}, Lcom/google/android/gms/internal/zzfjk;->zzb(ILcom/google/android/gms/internal/zzfjs;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_6f
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    if-eqz v1, :cond_82

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_82

    const/16 v1, 0x8

    iget-object v8, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqt:Ljava/lang/String;

    invoke-static {v1, v8}, Lcom/google/android/gms/internal/zzfjk;->zzo(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_82
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqr:Lcom/google/android/gms/internal/zzfko;

    if-eqz v1, :cond_8d

    const/16 v8, 0x9

    invoke-static {v8, v1}, Lcom/google/android/gms/internal/zzfjk;->zzb(ILcom/google/android/gms/internal/zzfjs;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_8d
    iget-boolean v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzmsn:Z

    if-eqz v1, :cond_99

    const/16 v1, 0xa

    invoke-static {v1}, Lcom/google/android/gms/internal/zzfjk;->zzlg(I)I

    move-result v1

    add-int/2addr v1, v3

    add-int/2addr v0, v1

    :cond_99
    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqo:I

    if-eqz v1, :cond_a4

    const/16 v3, 0xb

    invoke-static {v3, v1}, Lcom/google/android/gms/internal/zzfjk;->zzad(II)I

    move-result v1

    add-int/2addr v0, v1

    :cond_a4
    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzala:I

    if-eqz v1, :cond_af

    const/16 v3, 0xc

    invoke-static {v3, v1}, Lcom/google/android/gms/internal/zzfjk;->zzad(II)I

    move-result v1

    add-int/2addr v0, v1

    :cond_af
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    if-eqz v1, :cond_c2

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c2

    const/16 v1, 0xd

    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqu:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjk;->zzo(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_c2
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    if-eqz v1, :cond_d5

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d5

    const/16 v1, 0xe

    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqw:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjk;->zzo(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_d5
    iget-wide v8, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqx:J

    const-wide/32 v10, 0x2bf20

    cmp-long v1, v8, v10

    if-eqz v1, :cond_e5

    const/16 v1, 0xf

    invoke-static {v1, v8, v9}, Lcom/google/android/gms/internal/zzfjk;->zzh(IJ)I

    move-result v1

    add-int/2addr v0, v1

    :cond_e5
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqy:Lcom/google/android/gms/internal/zzfkp;

    if-eqz v1, :cond_f0

    const/16 v3, 0x10

    invoke-static {v3, v1}, Lcom/google/android/gms/internal/zzfjk;->zzb(ILcom/google/android/gms/internal/zzfjs;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_f0
    iget-wide v8, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqm:J

    cmp-long v1, v8, v4

    if-eqz v1, :cond_fd

    const/16 v1, 0x11

    invoke-static {v1, v8, v9}, Lcom/google/android/gms/internal/zzfjk;->zzc(IJ)I

    move-result v1

    add-int/2addr v0, v1

    :cond_fd
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    sget-object v3, Lcom/google/android/gms/internal/zzfjv;->zzpnv:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_110

    const/16 v1, 0x12

    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqz:[B

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/zzfjk;->zzd(I[B)I

    move-result v1

    add-int/2addr v0, v1

    :cond_110
    iget v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprb:I

    if-eqz v1, :cond_11b

    const/16 v3, 0x13

    invoke-static {v3, v1}, Lcom/google/android/gms/internal/zzfjk;->zzad(II)I

    move-result v1

    add-int/2addr v0, v1

    :cond_11b
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    if-eqz v1, :cond_137

    array-length v1, v1

    if-lez v1, :cond_137

    const/4 v1, 0x0

    :goto_123
    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkq;->zzprc:[I

    array-length v8, v3

    if-ge v7, v8, :cond_132

    aget v3, v3, v7

    invoke-static {v3}, Lcom/google/android/gms/internal/zzfjk;->zzlh(I)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v7, v7, 0x1

    goto :goto_123

    :cond_132
    add-int/2addr v0, v1

    array-length v1, v3

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    :cond_137
    iget-wide v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpqn:J

    cmp-long v3, v1, v4

    if-eqz v3, :cond_144

    const/16 v3, 0x15

    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/zzfjk;->zzc(IJ)I

    move-result v1

    add-int/2addr v0, v1

    :cond_144
    iget-wide v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzprd:J

    cmp-long v3, v1, v4

    if-eqz v3, :cond_151

    const/16 v3, 0x16

    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/zzfjk;->zzc(IJ)I

    move-result v1

    add-int/2addr v0, v1

    :cond_151
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzofi:Lcom/google/android/gms/internal/zzfks;

    if-eqz v1, :cond_15c

    const/16 v2, 0x17

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/zzfjk;->zzb(ILcom/google/android/gms/internal/zzfjs;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_15c
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    if-eqz v1, :cond_16f

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16f

    const/16 v1, 0x18

    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkq;->zzpra:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/zzfjk;->zzo(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_16f
    return v0
.end method
