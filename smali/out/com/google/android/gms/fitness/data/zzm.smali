.class public final Lcom/google/android/gms/fitness/data/zzm;
.super Ljava/lang/Object;


# static fields
.field private static zzhbm:[Lcom/google/android/gms/fitness/data/DataType;

.field private static zzhbn:[Lcom/google/android/gms/fitness/data/DataType;


# direct methods
.method static constructor <clinit>()V
    .registers 18

    const/16 v0, 0x3f

    new-array v0, v0, [Lcom/google/android/gms/fitness/data/DataType;

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhaz:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_WORKOUT_EXERCISE:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_ACTIVITY_SAMPLE:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_ACTIVITY_SAMPLES:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_ACTIVITY_SEGMENT:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v6, 0x4

    aput-object v1, v0, v6

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_ACTIVITY_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v7, 0x5

    aput-object v1, v0, v7

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BASAL_BODY_TEMPERATURE:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v8, 0x6

    aput-object v1, v0, v8

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BASAL_BODY_TEMPERATURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v9, 0x7

    aput-object v1, v0, v9

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BLOOD_GLUCOSE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v10, 0x8

    aput-object v1, v0, v10

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BLOOD_GLUCOSE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v11, 0x9

    aput-object v1, v0, v11

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BLOOD_PRESSURE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v12, 0xa

    aput-object v1, v0, v12

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BLOOD_PRESSURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v13, 0xb

    aput-object v1, v0, v13

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_BODY_FAT_PERCENTAGE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v14, 0xc

    aput-object v1, v0, v14

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_BODY_FAT_PERCENTAGE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v15, 0xd

    aput-object v1, v0, v15

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhbd:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v16, 0xe

    aput-object v1, v0, v16

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhbf:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v15, 0xf

    aput-object v1, v0, v15

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BODY_TEMPERATURE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x10

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BODY_TEMPERATURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x11

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhbc:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x12

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhbg:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x13

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_BASAL_METABOLIC_RATE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x14

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_BASAL_METABOLIC_RATE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x15

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CALORIES_CONSUMED:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x16

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CALORIES_EXPENDED:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x17

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_CERVICAL_MUCUS:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x18

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_CERVICAL_POSITION:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x19

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_PEDALING_CADENCE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x1a

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_PEDALING_CUMULATIVE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x1b

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_WHEEL_REVOLUTION:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x1c

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_WHEEL_RPM:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x1d

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_DISTANCE_CUMULATIVE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x1e

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_DISTANCE_DELTA:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x1f

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhay:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x20

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhbe:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x21

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhaw:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x22

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_HEART_RATE_BPM:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x23

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_HEART_RATE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x24

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_HEIGHT:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x25

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_HEIGHT_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x26

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_LOCATION_BOUNDING_BOX:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x27

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_LOCATION_SAMPLE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x28

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_LOCATION_TRACK:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x29

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_MENSTRUATION:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x2a

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_NUTRITION:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x2b

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_HYDRATION:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x2c

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_NUTRITION_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x2d

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_OVULATION_TEST:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x2e

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_OXYGEN_SATURATION:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x2f

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_OXYGEN_SATURATION_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x30

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_POWER_SAMPLE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x31

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_POWER_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x32

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhbb:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x33

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhba:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x34

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_SPEED:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x35

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_SPEED_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x36

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_STEP_COUNT_CADENCE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x37

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhax:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x38

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_STEP_COUNT_CUMULATIVE:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x39

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_STEP_COUNT_DELTA:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x3a

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->zzhav:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x3b

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_VAGINAL_SPOTTING:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x3c

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_WEIGHT:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x3d

    aput-object v1, v0, v17

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_WEIGHT_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v17, 0x3e

    aput-object v1, v0, v17

    sput-object v0, Lcom/google/android/gms/fitness/data/zzm;->zzhbm:[Lcom/google/android/gms/fitness/data/DataType;

    new-array v0, v15, [Lcom/google/android/gms/fitness/data/DataType;

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BASAL_BODY_TEMPERATURE:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BASAL_BODY_TEMPERATURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BLOOD_GLUCOSE:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BLOOD_GLUCOSE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BLOOD_PRESSURE:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BLOOD_PRESSURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v7

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BODY_TEMPERATURE:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v8

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BODY_TEMPERATURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v9

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_CERVICAL_MUCUS:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v10

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_CERVICAL_POSITION:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v11

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_MENSTRUATION:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v12

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_OVULATION_TEST:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v13

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_OXYGEN_SATURATION:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v14

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_OXYGEN_SATURATION_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_VAGINAL_SPOTTING:Lcom/google/android/gms/fitness/data/DataType;

    aput-object v1, v0, v16

    sput-object v0, Lcom/google/android/gms/fitness/data/zzm;->zzhbn:[Lcom/google/android/gms/fitness/data/DataType;

    return-void
.end method

.method public static zzhf(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/DataType;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_44a

    goto/16 :goto_382

    :sswitch_d
    const-string v0, "com.google.body.temperature.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_382

    :cond_17
    const/16 v1, 0x40

    goto/16 :goto_382

    :sswitch_1b
    const-string v0, "com.google.speed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto/16 :goto_382

    :cond_25
    const/16 v1, 0x3f

    goto/16 :goto_382

    :sswitch_29
    const-string v0, "com.google.oxygen_saturation.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33

    goto/16 :goto_382

    :cond_33
    const/16 v1, 0x3e

    goto/16 :goto_382

    :sswitch_37
    const-string v0, "com.google.internal.session.debug"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_41

    goto/16 :goto_382

    :cond_41
    const/16 v1, 0x3d

    goto/16 :goto_382

    :sswitch_45
    const-string v0, "com.google.cervical_mucus"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4f

    goto/16 :goto_382

    :cond_4f
    const/16 v1, 0x3c

    goto/16 :goto_382

    :sswitch_53
    const-string v0, "com.google.cervical_position"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto/16 :goto_382

    :cond_5d
    const/16 v1, 0x3b

    goto/16 :goto_382

    :sswitch_61
    const-string v0, "com.google.distance.cumulative"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6b

    goto/16 :goto_382

    :cond_6b
    const/16 v1, 0x3a

    goto/16 :goto_382

    :sswitch_6f
    const-string v0, "com.google.body.waist.circumference.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_79

    goto/16 :goto_382

    :cond_79
    const/16 v1, 0x39

    goto/16 :goto_382

    :sswitch_7d
    const-string v0, "com.google.body.hip.circumference.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_87

    goto/16 :goto_382

    :cond_87
    const/16 v1, 0x38

    goto/16 :goto_382

    :sswitch_8b
    const-string v0, "com.google.nutrition"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_95

    goto/16 :goto_382

    :cond_95
    const/16 v1, 0x37

    goto/16 :goto_382

    :sswitch_99
    const-string v0, "com.google.cycling.wheel_revolution.cumulative"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a3

    goto/16 :goto_382

    :cond_a3
    const/16 v1, 0x36

    goto/16 :goto_382

    :sswitch_a7
    const-string v0, "com.google.body.temperature.basal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b1

    goto/16 :goto_382

    :cond_b1
    const/16 v1, 0x35

    goto/16 :goto_382

    :sswitch_b5
    const-string v0, "com.google.ovulation_test"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_bf

    goto/16 :goto_382

    :cond_bf
    const/16 v1, 0x34

    goto/16 :goto_382

    :sswitch_c3
    const-string v0, "com.google.oxygen_saturation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_cd

    goto/16 :goto_382

    :cond_cd
    const/16 v1, 0x33

    goto/16 :goto_382

    :sswitch_d1
    const-string v0, "com.google.vaginal_spotting"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_db

    goto/16 :goto_382

    :cond_db
    const/16 v1, 0x32

    goto/16 :goto_382

    :sswitch_df
    const-string v0, "com.google.body.fat.percentage.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e9

    goto/16 :goto_382

    :cond_e9
    const/16 v1, 0x31

    goto/16 :goto_382

    :sswitch_ed
    const-string v0, "com.google.floor_change"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f7

    goto/16 :goto_382

    :cond_f7
    const/16 v1, 0x30

    goto/16 :goto_382

    :sswitch_fb
    const-string v0, "com.google.stride_model"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_105

    goto/16 :goto_382

    :cond_105
    const/16 v1, 0x2f

    goto/16 :goto_382

    :sswitch_109
    const-string v0, "com.google.hydration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_113

    goto/16 :goto_382

    :cond_113
    const/16 v1, 0x2e

    goto/16 :goto_382

    :sswitch_117
    const-string v0, "com.google.blood_pressure"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_121

    goto/16 :goto_382

    :cond_121
    const/16 v1, 0x2d

    goto/16 :goto_382

    :sswitch_125
    const-string v0, "com.google.calories.expended"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12f

    goto/16 :goto_382

    :cond_12f
    const/16 v1, 0x2c

    goto/16 :goto_382

    :sswitch_133
    const-string v0, "com.google.speed.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13d

    goto/16 :goto_382

    :cond_13d
    const/16 v1, 0x2b

    goto/16 :goto_382

    :sswitch_141
    const-string v0, "com.google.activity.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14b

    goto/16 :goto_382

    :cond_14b
    const/16 v1, 0x2a

    goto/16 :goto_382

    :sswitch_14f
    const-string v0, "com.google.body.fat.percentage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_159

    goto/16 :goto_382

    :cond_159
    const/16 v1, 0x29

    goto/16 :goto_382

    :sswitch_15d
    const-string v0, "com.google.step_count.cumulative"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_167

    goto/16 :goto_382

    :cond_167
    const/16 v1, 0x28

    goto/16 :goto_382

    :sswitch_16b
    const-string v0, "com.google.sensor.const_rate_events"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_175

    goto/16 :goto_382

    :cond_175
    const/16 v1, 0x27

    goto/16 :goto_382

    :sswitch_179
    const-string v0, "com.google.power.sample"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_183

    goto/16 :goto_382

    :cond_183
    const/16 v1, 0x26

    goto/16 :goto_382

    :sswitch_187
    const-string v0, "com.google.activity.segment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_191

    goto/16 :goto_382

    :cond_191
    const/16 v1, 0x25

    goto/16 :goto_382

    :sswitch_195
    const-string v0, "com.google.step_count.cadence"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_19f

    goto/16 :goto_382

    :cond_19f
    const/16 v1, 0x24

    goto/16 :goto_382

    :sswitch_1a3
    const-string v0, "com.google.calories.bmr.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1ad

    goto/16 :goto_382

    :cond_1ad
    const/16 v1, 0x23

    goto/16 :goto_382

    :sswitch_1b1
    const-string v0, "com.google.sensor.events"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1bb

    goto/16 :goto_382

    :cond_1bb
    const/16 v1, 0x22

    goto/16 :goto_382

    :sswitch_1bf
    const-string v0, "com.google.activity.samples"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c9

    goto/16 :goto_382

    :cond_1c9
    const/16 v1, 0x21

    goto/16 :goto_382

    :sswitch_1cd
    const-string v0, "com.google.blood_pressure.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d7

    goto/16 :goto_382

    :cond_1d7
    const/16 v1, 0x20

    goto/16 :goto_382

    :sswitch_1db
    const-string v0, "com.google.body.waist.circumference"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e5

    goto/16 :goto_382

    :cond_1e5
    const/16 v1, 0x1f

    goto/16 :goto_382

    :sswitch_1e9
    const-string v0, "com.google.body.hip.circumference"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f3

    goto/16 :goto_382

    :cond_1f3
    const/16 v1, 0x1e

    goto/16 :goto_382

    :sswitch_1f7
    const-string v0, "com.google.calories.bmr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_201

    goto/16 :goto_382

    :cond_201
    const/16 v1, 0x1d

    goto/16 :goto_382

    :sswitch_205
    const-string v0, "com.google.heart_rate.bpm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20f

    goto/16 :goto_382

    :cond_20f
    const/16 v1, 0x1c

    goto/16 :goto_382

    :sswitch_213
    const-string v0, "com.google.activity.exercise"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21d

    goto/16 :goto_382

    :cond_21d
    const/16 v1, 0x1b

    goto/16 :goto_382

    :sswitch_221
    const-string v0, "com.google.nutrition.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_22b

    goto/16 :goto_382

    :cond_22b
    const/16 v1, 0x1a

    goto/16 :goto_382

    :sswitch_22f
    const-string v0, "com.google.power.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_239

    goto/16 :goto_382

    :cond_239
    const/16 v1, 0x19

    goto/16 :goto_382

    :sswitch_23d
    const-string v0, "com.google.blood_glucose"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_247

    goto/16 :goto_382

    :cond_247
    const/16 v1, 0x18

    goto/16 :goto_382

    :sswitch_24b
    const-string v0, "com.google.body.temperature"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_255

    goto/16 :goto_382

    :cond_255
    const/16 v1, 0x17

    goto/16 :goto_382

    :sswitch_259
    const-string v0, "com.google.weight.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_263

    goto/16 :goto_382

    :cond_263
    const/16 v1, 0x16

    goto/16 :goto_382

    :sswitch_267
    const-string v0, "com.google.weight"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_271

    goto/16 :goto_382

    :cond_271
    const/16 v1, 0x15

    goto/16 :goto_382

    :sswitch_275
    const-string v0, "com.google.internal.goal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_27f

    goto/16 :goto_382

    :cond_27f
    const/16 v1, 0x14

    goto/16 :goto_382

    :sswitch_283
    const-string v0, "com.google.heart_rate.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_28d

    goto/16 :goto_382

    :cond_28d
    const/16 v1, 0x13

    goto/16 :goto_382

    :sswitch_291
    const-string v0, "com.google.location.track"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29b

    goto/16 :goto_382

    :cond_29b
    const/16 v1, 0x12

    goto/16 :goto_382

    :sswitch_29f
    const-string v0, "com.google.cycling.pedaling.cadence"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2a9

    goto/16 :goto_382

    :cond_2a9
    const/16 v1, 0x11

    goto/16 :goto_382

    :sswitch_2ad
    const-string v0, "com.google.cycling.pedaling.cumulative"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b7

    goto/16 :goto_382

    :cond_2b7
    const/16 v1, 0x10

    goto/16 :goto_382

    :sswitch_2bb
    const-string v0, "com.google.step_length"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c5

    goto/16 :goto_382

    :cond_2c5
    const/16 v1, 0xf

    goto/16 :goto_382

    :sswitch_2c9
    const-string v0, "com.google.height"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d3

    goto/16 :goto_382

    :cond_2d3
    const/16 v1, 0xe

    goto/16 :goto_382

    :sswitch_2d7
    const-string v0, "com.google.activity.sample"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e1

    goto/16 :goto_382

    :cond_2e1
    const/16 v1, 0xd

    goto/16 :goto_382

    :sswitch_2e5
    const-string v0, "com.google.step_count.delta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2ef

    goto/16 :goto_382

    :cond_2ef
    const/16 v1, 0xc

    goto/16 :goto_382

    :sswitch_2f3
    const-string v0, "com.google.internal.session.v2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2fd

    goto/16 :goto_382

    :cond_2fd
    const/16 v1, 0xb

    goto/16 :goto_382

    :sswitch_301
    const-string v0, "com.google.distance.delta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30b

    goto/16 :goto_382

    :cond_30b
    const/16 v1, 0xa

    goto/16 :goto_382

    :sswitch_30f
    const-string v0, "com.google.height.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_319

    goto/16 :goto_382

    :cond_319
    const/16 v1, 0x9

    goto/16 :goto_382

    :sswitch_31d
    const-string v0, "com.google.floor_change.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_327

    goto/16 :goto_382

    :cond_327
    const/16 v1, 0x8

    goto/16 :goto_382

    :sswitch_32b
    const-string v0, "com.google.body.temperature.basal.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_334

    goto :goto_382

    :cond_334
    const/4 v1, 0x7

    goto :goto_382

    :sswitch_336
    const-string v0, "com.google.menstruation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33f

    goto :goto_382

    :cond_33f
    const/4 v1, 0x6

    goto :goto_382

    :sswitch_341
    const-string v0, "com.google.location.sample"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34a

    goto :goto_382

    :cond_34a
    const/4 v1, 0x5

    goto :goto_382

    :sswitch_34c
    const-string v0, "com.google.accelerometer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_355

    goto :goto_382

    :cond_355
    const/4 v1, 0x4

    goto :goto_382

    :sswitch_357
    const-string v0, "com.google.blood_glucose.summary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_360

    goto :goto_382

    :cond_360
    const/4 v1, 0x3

    goto :goto_382

    :sswitch_362
    const-string v0, "com.google.location.bounding_box"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_36b

    goto :goto_382

    :cond_36b
    const/4 v1, 0x2

    goto :goto_382

    :sswitch_36d
    const-string v0, "com.google.calories.consumed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_376

    goto :goto_382

    :cond_376
    const/4 v1, 0x1

    goto :goto_382

    :sswitch_378
    const-string v0, "com.google.cycling.wheel_revolution.rpm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_381

    goto :goto_382

    :cond_381
    const/4 v1, 0x0

    :goto_382
    packed-switch v1, :pswitch_data_550

    const/4 p0, 0x0

    return-object p0

    :pswitch_387
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BODY_TEMPERATURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_38a
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_SPEED:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_38d
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_OXYGEN_SATURATION_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_390
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType$zza;->zzhbk:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_393
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_CERVICAL_MUCUS:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_396
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_CERVICAL_POSITION:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_399
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_DISTANCE_CUMULATIVE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_39c
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhbg:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_39f
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhbf:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3a2
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_NUTRITION:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3a5
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_WHEEL_REVOLUTION:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3a8
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BASAL_BODY_TEMPERATURE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3ab
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_OVULATION_TEST:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3ae
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_OXYGEN_SATURATION:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3b1
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_VAGINAL_SPOTTING:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3b4
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_BODY_FAT_PERCENTAGE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3b7
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhay:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3ba
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhax:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3bd
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_HYDRATION:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3c0
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BLOOD_PRESSURE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3c3
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CALORIES_EXPENDED:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3c6
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_SPEED_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3c9
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_ACTIVITY_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3cc
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_BODY_FAT_PERCENTAGE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3cf
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_STEP_COUNT_CUMULATIVE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3d2
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhbb:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3d5
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_POWER_SAMPLE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3d8
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_ACTIVITY_SEGMENT:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3db
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_STEP_COUNT_CADENCE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3de
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_BASAL_METABOLIC_RATE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3e1
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhba:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3e4
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_ACTIVITY_SAMPLES:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3e7
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BLOOD_PRESSURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3ea
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhbc:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3ed
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhbd:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3f0
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_BASAL_METABOLIC_RATE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3f3
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_HEART_RATE_BPM:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3f6
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_WORKOUT_EXERCISE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3f9
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_NUTRITION_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3fc
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_POWER_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_3ff
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BLOOD_GLUCOSE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_402
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_BODY_TEMPERATURE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_405
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_WEIGHT_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_408
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_WEIGHT:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_40b
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhaw:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_40e
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_HEART_RATE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_411
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_LOCATION_TRACK:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_414
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_PEDALING_CADENCE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_417
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_PEDALING_CUMULATIVE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_41a
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhav:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_41d
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_HEIGHT:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_420
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_ACTIVITY_SAMPLE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_423
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_STEP_COUNT_DELTA:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_426
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType$zza;->zzhbl:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_429
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_DISTANCE_DELTA:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_42c
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_HEIGHT_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_42f
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhbe:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_432
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BASAL_BODY_TEMPERATURE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_435
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->TYPE_MENSTRUATION:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_438
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_LOCATION_SAMPLE:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_43b
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->zzhaz:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_43e
    sget-object p0, Lcom/google/android/gms/fitness/data/HealthDataTypes;->AGGREGATE_BLOOD_GLUCOSE_SUMMARY:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_441
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->AGGREGATE_LOCATION_BOUNDING_BOX:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_444
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CALORIES_CONSUMED:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :pswitch_447
    sget-object p0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_CYCLING_WHEEL_RPM:Lcom/google/android/gms/fitness/data/DataType;

    return-object p0

    :sswitch_data_44a
    .sparse-switch
        -0x7aca8e3f -> :sswitch_378
        -0x78dbb2d8 -> :sswitch_36d
        -0x78a3165f -> :sswitch_362
        -0x73995747 -> :sswitch_357
        -0x6a534859 -> :sswitch_34c
        -0x68c618a5 -> :sswitch_341
        -0x62f0f65d -> :sswitch_336
        -0x58a2a8a7 -> :sswitch_32b
        -0x576f2e5d -> :sswitch_31d
        -0x5551ea79 -> :sswitch_30f
        -0x4a6f73d9 -> :sswitch_301
        -0x47540203 -> :sswitch_2f3
        -0x41b72132 -> :sswitch_2e5
        -0x418c053f -> :sswitch_2d7
        -0x41086331 -> :sswitch_2c9
        -0x3f5cceef -> :sswitch_2bb
        -0x3703827a -> :sswitch_2ad
        -0x35adf422 -> :sswitch_29f
        -0x34d7fa86 -> :sswitch_291
        -0x2e547067 -> :sswitch_283
        -0x29c35904 -> :sswitch_275
        -0x276fb1e0 -> :sswitch_267
        -0x19531a28 -> :sswitch_259
        -0x159a1330 -> :sswitch_24b
        -0xcf87dff -> :sswitch_23d
        -0xb138ceb -> :sswitch_22f
        -0xa914958 -> :sswitch_221
        -0x9cf62d1 -> :sswitch_213
        -0x5d9a8ae -> :sswitch_205
        -0x36313b9 -> :sswitch_1f7
        -0x29b41b4 -> :sswitch_1e9
        0x25e77d -> :sswitch_1db
        0x334844a -> :sswitch_1cd
        0x100b5dd2 -> :sswitch_1bf
        0x11a17525 -> :sswitch_1b1
        0x11a86cff -> :sswitch_1a3
        0x135b7527 -> :sswitch_195
        0x1688bcfc -> :sswitch_187
        0x1f93005b -> :sswitch_179
        0x25d69af0 -> :sswitch_16b
        0x272fa39d -> :sswitch_15d
        0x28b417b3 -> :sswitch_14f
        0x322ac56f -> :sswitch_141
        0x34548857 -> :sswitch_133
        0x359fd3fd -> :sswitch_125
        0x37ce7e92 -> :sswitch_117
        0x386d984e -> :sswitch_109
        0x387123eb -> :sswitch_fb
        0x417634eb -> :sswitch_ed
        0x42436c6b -> :sswitch_df
        0x485d9a4b -> :sswitch_d1
        0x53b12729 -> :sswitch_c3
        0x55d3a082 -> :sswitch_b5
        0x5866d0a1 -> :sswitch_a7
        0x5ad680e1 -> :sswitch_99
        0x6157eef0 -> :sswitch_8b
        0x63d46a04 -> :sswitch_7d
        0x6c75d235 -> :sswitch_6f
        0x728b65e4 -> :sswitch_61
        0x72ca1c55 -> :sswitch_53
        0x75c5dfed -> :sswitch_45
        0x7604eb32 -> :sswitch_37
        0x7a4ca5e1 -> :sswitch_29
        0x7a65df9f -> :sswitch_1b
        0x7f10d488 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_550
    .packed-switch 0x0
        :pswitch_447
        :pswitch_444
        :pswitch_441
        :pswitch_43e
        :pswitch_43b
        :pswitch_438
        :pswitch_435
        :pswitch_432
        :pswitch_42f
        :pswitch_42c
        :pswitch_429
        :pswitch_426
        :pswitch_423
        :pswitch_420
        :pswitch_41d
        :pswitch_41a
        :pswitch_417
        :pswitch_414
        :pswitch_411
        :pswitch_40e
        :pswitch_40b
        :pswitch_408
        :pswitch_405
        :pswitch_402
        :pswitch_3ff
        :pswitch_3fc
        :pswitch_3f9
        :pswitch_3f6
        :pswitch_3f3
        :pswitch_3f0
        :pswitch_3ed
        :pswitch_3ea
        :pswitch_3e7
        :pswitch_3e4
        :pswitch_3e1
        :pswitch_3de
        :pswitch_3db
        :pswitch_3d8
        :pswitch_3d5
        :pswitch_3d2
        :pswitch_3cf
        :pswitch_3cc
        :pswitch_3c9
        :pswitch_3c6
        :pswitch_3c3
        :pswitch_3c0
        :pswitch_3bd
        :pswitch_3ba
        :pswitch_3b7
        :pswitch_3b4
        :pswitch_3b1
        :pswitch_3ae
        :pswitch_3ab
        :pswitch_3a8
        :pswitch_3a5
        :pswitch_3a2
        :pswitch_39f
        :pswitch_39c
        :pswitch_399
        :pswitch_396
        :pswitch_393
        :pswitch_390
        :pswitch_38d
        :pswitch_38a
        :pswitch_387
    .end packed-switch
.end method
