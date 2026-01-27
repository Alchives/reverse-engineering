package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;

/* loaded from: classes.dex */
public final class Field extends zzbfm {
    public static final int FORMAT_FLOAT = 2;
    public static final int FORMAT_INT32 = 1;
    public static final int FORMAT_MAP = 4;
    public static final int FORMAT_STRING = 3;
    public static final int MEAL_TYPE_BREAKFAST = 1;
    public static final int MEAL_TYPE_DINNER = 3;
    public static final int MEAL_TYPE_LUNCH = 2;
    public static final int MEAL_TYPE_SNACK = 4;
    public static final int MEAL_TYPE_UNKNOWN = 0;
    public static final String NUTRIENT_CALCIUM = "calcium";
    public static final String NUTRIENT_CHOLESTEROL = "cholesterol";
    public static final String NUTRIENT_DIETARY_FIBER = "dietary_fiber";
    public static final String NUTRIENT_IRON = "iron";
    public static final String NUTRIENT_MONOUNSATURATED_FAT = "fat.monounsaturated";
    public static final String NUTRIENT_POLYUNSATURATED_FAT = "fat.polyunsaturated";
    public static final String NUTRIENT_POTASSIUM = "potassium";
    public static final String NUTRIENT_PROTEIN = "protein";
    public static final String NUTRIENT_SATURATED_FAT = "fat.saturated";
    public static final String NUTRIENT_SODIUM = "sodium";
    public static final String NUTRIENT_SUGAR = "sugar";
    public static final String NUTRIENT_TOTAL_CARBS = "carbs.total";
    public static final String NUTRIENT_TOTAL_FAT = "fat.total";
    public static final String NUTRIENT_TRANS_FAT = "fat.trans";
    public static final String NUTRIENT_UNSATURATED_FAT = "fat.unsaturated";
    public static final String NUTRIENT_VITAMIN_A = "vitamin_a";
    public static final String NUTRIENT_VITAMIN_C = "vitamin_c";
    public static final int RESISTANCE_TYPE_BARBELL = 1;
    public static final int RESISTANCE_TYPE_BODY = 6;
    public static final int RESISTANCE_TYPE_CABLE = 2;
    public static final int RESISTANCE_TYPE_DUMBBELL = 3;
    public static final int RESISTANCE_TYPE_KETTLEBELL = 4;
    public static final int RESISTANCE_TYPE_MACHINE = 5;
    public static final int RESISTANCE_TYPE_UNKNOWN = 0;
    private final int format;
    private final String name;
    private final int versionCode;
    private final Boolean zzhcq;
    public static final Field FIELD_ACTIVITY = zzhg("activity");
    public static final Field FIELD_CONFIDENCE = zzhi("confidence");
    public static final Field FIELD_ACTIVITY_CONFIDENCE = zzhk("activity_confidence");
    public static final Field FIELD_STEPS = zzhg("steps");
    public static final Field FIELD_STEP_LENGTH = zzhi("step_length");
    public static final Field FIELD_DURATION = zzhg("duration");
    private static Field zzhbx = zzhh("duration");
    private static Field zzhby = zzhk("activity_duration");
    public static final Field zzhbz = zzhk("activity_duration.ascending");
    public static final Field zzhca = zzhk("activity_duration.descending");
    public static final Field FIELD_BPM = zzhi("bpm");
    public static final Field FIELD_LATITUDE = zzhi("latitude");
    public static final Field FIELD_LONGITUDE = zzhi("longitude");
    public static final Field FIELD_ACCURACY = zzhi("accuracy");
    public static final Field FIELD_ALTITUDE = new Field("altitude", 2, true);
    public static final Field FIELD_DISTANCE = zzhi("distance");
    public static final Field FIELD_HEIGHT = zzhi("height");
    public static final Field FIELD_WEIGHT = zzhi("weight");
    public static final Field FIELD_CIRCUMFERENCE = zzhi("circumference");
    public static final Field FIELD_PERCENTAGE = zzhi("percentage");
    public static final Field FIELD_SPEED = zzhi("speed");
    public static final Field FIELD_RPM = zzhi("rpm");
    public static final Field zzhcb = zzhl("google.android.fitness.GoalV2");
    public static final Field zzhcc = zzhl("google.android.fitness.StrideModel");
    public static final Field FIELD_REVOLUTIONS = zzhg("revolutions");
    public static final String NUTRIENT_CALORIES = "calories";
    public static final Field FIELD_CALORIES = zzhi(NUTRIENT_CALORIES);
    public static final Field FIELD_WATTS = zzhi("watts");
    public static final Field FIELD_VOLUME = zzhi("volume");
    public static final Field FIELD_MEAL_TYPE = zzhg("meal_type");
    public static final Field FIELD_FOOD_ITEM = zzhj("food_item");
    public static final Field FIELD_NUTRIENTS = zzhk("nutrients");
    public static final Field zzhcd = zzhi("elevation.change");
    public static final Field zzhce = zzhk("elevation.gain");
    public static final Field zzhcf = zzhk("elevation.loss");
    public static final Field zzhcg = zzhi("floors");
    public static final Field zzhch = zzhk("floor.gain");
    public static final Field zzhci = zzhk("floor.loss");
    public static final Field FIELD_EXERCISE = zzhj("exercise");
    public static final Field FIELD_REPETITIONS = zzhg("repetitions");
    public static final Field FIELD_RESISTANCE = zzhi("resistance");
    public static final Field FIELD_RESISTANCE_TYPE = zzhg("resistance_type");
    public static final Field FIELD_NUM_SEGMENTS = zzhg("num_segments");
    public static final Field FIELD_AVERAGE = zzhi("average");
    public static final Field FIELD_MAX = zzhi("max");
    public static final Field FIELD_MIN = zzhi("min");
    public static final Field FIELD_LOW_LATITUDE = zzhi("low_latitude");
    public static final Field FIELD_LOW_LONGITUDE = zzhi("low_longitude");
    public static final Field FIELD_HIGH_LATITUDE = zzhi("high_latitude");
    public static final Field FIELD_HIGH_LONGITUDE = zzhi("high_longitude");
    public static final Field FIELD_OCCURRENCES = zzhg("occurrences");
    public static final Field zzhcj = zzhg("sensor_type");
    public static final Field zzhck = zzhg("sensor_types");
    public static final Field zzhcl = new Field("timestamps", 5);
    public static final Field zzhcm = zzhg("sample_period");
    public static final Field zzhcn = zzhg("num_samples");
    public static final Field zzhco = zzhg("num_dimensions");
    public static final Field zzhcp = new Field("sensor_values", 6);
    public static final Parcelable.Creator<Field> CREATOR = new zzq();

    /* loaded from: classes.dex */
    public static class zza {
        public static final Field zzhcr = Field.zzhi("x");
        public static final Field zzhcs = Field.zzhi("y");
        public static final Field zzhct = Field.zzhi("z");
        public static final Field zzhcu = Field.zzhm("debug_session");
        public static final Field zzhcv = Field.zzhm("google.android.fitness.SessionV2");
    }

    /* access modifiers changed from: package-private */
    public Field(int i, String str, int i2, Boolean bool) {
        this.versionCode = i;
        this.name = (String) zzbq.checkNotNull(str);
        this.format = i2;
        this.zzhcq = bool;
    }

    private Field(String str, int i) {
        this(2, str, i, null);
    }

    private Field(String str, int i, Boolean bool) {
        this(2, str, i, bool);
    }

    private static Field zzhg(String str) {
        return new Field(str, 1);
    }

    /* access modifiers changed from: package-private */
    public static Field zzhh(String str) {
        return new Field(str, 1, true);
    }

    /* access modifiers changed from: package-private */
    public static Field zzhi(String str) {
        return new Field(str, 2);
    }

    private static Field zzhj(String str) {
        return new Field(str, 3);
    }

    private static Field zzhk(String str) {
        return new Field(str, 4);
    }

    private static Field zzhl(String str) {
        return new Field(str, 7);
    }

    static Field zzhm(String str) {
        return new Field(str, 7, true);
    }

    public static Field zzo(String str, int i) {
        str.hashCode();
        char c = 65535;
        switch (str.hashCode()) {
            case -2131707655:
                if (str.equals("accuracy")) {
                    c = 0;
                    break;
                }
                break;
            case -2083865430:
                if (str.equals("debug_session")) {
                    c = 1;
                    break;
                }
                break;
            case -2006370880:
                if (str.equals("body_temperature_measurement_location")) {
                    c = 2;
                    break;
                }
                break;
            case -1992012396:
                if (str.equals("duration")) {
                    c = 3;
                    break;
                }
                break;
            case -1859447186:
                if (str.equals("blood_glucose_level")) {
                    c = 4;
                    break;
                }
                break;
            case -1655966961:
                if (str.equals("activity")) {
                    c = 5;
                    break;
                }
                break;
            case -1595712862:
                if (str.equals("cervical_dilation")) {
                    c = 6;
                    break;
                }
                break;
            case -1579612127:
                if (str.equals("floor.gain")) {
                    c = 7;
                    break;
                }
                break;
            case -1579449403:
                if (str.equals("floor.loss")) {
                    c = '\b';
                    break;
                }
                break;
            case -1569430471:
                if (str.equals("num_segments")) {
                    c = '\t';
                    break;
                }
                break;
            case -1531570079:
                if (str.equals("elevation.change")) {
                    c = '\n';
                    break;
                }
                break;
            case -1440707631:
                if (str.equals("oxygen_saturation")) {
                    c = 11;
                    break;
                }
                break;
            case -1439978388:
                if (str.equals("latitude")) {
                    c = '\f';
                    break;
                }
                break;
            case -1352492506:
                if (str.equals("num_dimensions")) {
                    c = '\r';
                    break;
                }
                break;
            case -1271636505:
                if (str.equals("floors")) {
                    c = 14;
                    break;
                }
                break;
            case -1248595573:
                if (str.equals("supplemental_oxygen_flow_rate_average")) {
                    c = 15;
                    break;
                }
                break;
            case -1221029593:
                if (str.equals("height")) {
                    c = 16;
                    break;
                }
                break;
            case -1220952307:
                if (str.equals("blood_pressure_measurement_location")) {
                    c = 17;
                    break;
                }
                break;
            case -1133736764:
                if (str.equals("activity_duration")) {
                    c = 18;
                    break;
                }
                break;
            case -1129337776:
                if (str.equals("num_samples")) {
                    c = 19;
                    break;
                }
                break;
            case -1110756780:
                if (str.equals("food_item")) {
                    c = 20;
                    break;
                }
                break;
            case -921832806:
                if (str.equals("percentage")) {
                    c = 21;
                    break;
                }
                break;
            case -918978307:
                if (str.equals("cervical_position")) {
                    c = 22;
                    break;
                }
                break;
            case -810883302:
                if (str.equals("volume")) {
                    c = 23;
                    break;
                }
                break;
            case -803244749:
                if (str.equals("blood_pressure_systolic")) {
                    c = 24;
                    break;
                }
                break;
            case -791592328:
                if (str.equals("weight")) {
                    c = 25;
                    break;
                }
                break;
            case -631448035:
                if (str.equals("average")) {
                    c = 26;
                    break;
                }
                break;
            case -626344110:
                if (str.equals("high_longitude")) {
                    c = 27;
                    break;
                }
                break;
            case -619868540:
                if (str.equals("low_longitude")) {
                    c = 28;
                    break;
                }
                break;
            case -511934137:
                if (str.equals("sensor_values")) {
                    c = 29;
                    break;
                }
                break;
            case -494782871:
                if (str.equals("high_latitude")) {
                    c = 30;
                    break;
                }
                break;
            case -452643911:
                if (str.equals("step_length")) {
                    c = 31;
                    break;
                }
                break;
            case -437053898:
                if (str.equals("meal_type")) {
                    c = ' ';
                    break;
                }
                break;
            case -277306353:
                if (str.equals("circumference")) {
                    c = '!';
                    break;
                }
                break;
            case -266093204:
                if (str.equals("nutrients")) {
                    c = '\"';
                    break;
                }
                break;
            case -228366862:
                if (str.equals("oxygen_saturation_measurement_method")) {
                    c = '#';
                    break;
                }
                break;
            case -168965370:
                if (str.equals(NUTRIENT_CALORIES)) {
                    c = '$';
                    break;
                }
                break;
            case -126538880:
                if (str.equals("resistance_type")) {
                    c = '%';
                    break;
                }
                break;
            case -28590302:
                if (str.equals("ovulation_test_result")) {
                    c = '&';
                    break;
                }
                break;
            case 120:
                if (str.equals("x")) {
                    c = '\'';
                    break;
                }
                break;
            case 121:
                if (str.equals("y")) {
                    c = '(';
                    break;
                }
                break;
            case 122:
                if (str.equals("z")) {
                    c = ')';
                    break;
                }
                break;
            case 97759:
                if (str.equals("bpm")) {
                    c = '*';
                    break;
                }
                break;
            case 107876:
                if (str.equals("max")) {
                    c = '+';
                    break;
                }
                break;
            case 108114:
                if (str.equals("min")) {
                    c = ',';
                    break;
                }
                break;
            case 113135:
                if (str.equals("rpm")) {
                    c = '-';
                    break;
                }
                break;
            case 66639641:
                if (str.equals("temporal_relation_to_sleep")) {
                    c = '.';
                    break;
                }
                break;
            case 109641799:
                if (str.equals("speed")) {
                    c = '/';
                    break;
                }
                break;
            case 109761319:
                if (str.equals("steps")) {
                    c = '0';
                    break;
                }
                break;
            case 112903913:
                if (str.equals("watts")) {
                    c = '1';
                    break;
                }
                break;
            case 120904628:
                if (str.equals("sensor_types")) {
                    c = '2';
                    break;
                }
                break;
            case 137365935:
                if (str.equals("longitude")) {
                    c = '3';
                    break;
                }
                break;
            case 198162679:
                if (str.equals("low_latitude")) {
                    c = '4';
                    break;
                }
                break;
            case 220648413:
                if (str.equals("blood_pressure_diastolic_average")) {
                    c = '5';
                    break;
                }
                break;
            case 248891292:
                if (str.equals("blood_glucose_specimen_source")) {
                    c = '6';
                    break;
                }
                break;
            case 286612066:
                if (str.equals("activity_duration.descending")) {
                    c = '7';
                    break;
                }
                break;
            case 288459765:
                if (str.equals("distance")) {
                    c = '8';
                    break;
                }
                break;
            case 306600408:
                if (str.equals("google.android.fitness.SessionV2")) {
                    c = '9';
                    break;
                }
                break;
            case 320627489:
                if (str.equals("cervical_mucus_texture")) {
                    c = ':';
                    break;
                }
                break;
            case 455965230:
                if (str.equals("activity_duration.ascending")) {
                    c = ';';
                    break;
                }
                break;
            case 475560024:
                if (str.equals("blood_pressure_systolic_max")) {
                    c = '<';
                    break;
                }
                break;
            case 475560262:
                if (str.equals("blood_pressure_systolic_min")) {
                    c = '=';
                    break;
                }
                break;
            case 514168969:
                if (str.equals("google.android.fitness.GoalV2")) {
                    c = '>';
                    break;
                }
                break;
            case 581888402:
                if (str.equals("cervical_mucus_amount")) {
                    c = '?';
                    break;
                }
                break;
            case 623947695:
                if (str.equals("oxygen_saturation_average")) {
                    c = '@';
                    break;
                }
                break;
            case 738210934:
                if (str.equals("google.android.fitness.StrideModel")) {
                    c = 'A';
                    break;
                }
                break;
            case 784486594:
                if (str.equals("occurrences")) {
                    c = 'B';
                    break;
                }
                break;
            case 811264586:
                if (str.equals("revolutions")) {
                    c = 'C';
                    break;
                }
                break;
            case 815736413:
                if (str.equals("oxygen_saturation_system")) {
                    c = 'D';
                    break;
                }
                break;
            case 829251210:
                if (str.equals("confidence")) {
                    c = 'E';
                    break;
                }
                break;
            case 833248065:
                if (str.equals("temporal_relation_to_meal")) {
                    c = 'F';
                    break;
                }
                break;
            case 883161687:
                if (str.equals("body_temperature")) {
                    c = 'G';
                    break;
                }
                break;
            case 984367650:
                if (str.equals("repetitions")) {
                    c = 'H';
                    break;
                }
                break;
            case 998412730:
                if (str.equals("activity_confidence")) {
                    c = 'I';
                    break;
                }
                break;
            case 1136011766:
                if (str.equals("sample_period")) {
                    c = 'J';
                    break;
                }
                break;
            case 1276952063:
                if (str.equals("blood_pressure_diastolic")) {
                    c = 'K';
                    break;
                }
                break;
            case 1284575222:
                if (str.equals("oxygen_saturation_max")) {
                    c = 'L';
                    break;
                }
                break;
            case 1284575460:
                if (str.equals("oxygen_saturation_min")) {
                    c = 'M';
                    break;
                }
                break;
            case 1403812644:
                if (str.equals("blood_pressure_diastolic_max")) {
                    c = 'N';
                    break;
                }
                break;
            case 1403812882:
                if (str.equals("blood_pressure_diastolic_min")) {
                    c = 'O';
                    break;
                }
                break;
            case 1527920799:
                if (str.equals("sensor_type")) {
                    c = 'P';
                    break;
                }
                break;
            case 1708915229:
                if (str.equals("timestamps")) {
                    c = 'Q';
                    break;
                }
                break;
            case 1857734768:
                if (str.equals("elevation.gain")) {
                    c = 'R';
                    break;
                }
                break;
            case 1857897492:
                if (str.equals("elevation.loss")) {
                    c = 'S';
                    break;
                }
                break;
            case 1863800889:
                if (str.equals("resistance")) {
                    c = 'T';
                    break;
                }
                break;
            case 1880897007:
                if (str.equals("oxygen_therapy_administration_mode")) {
                    c = 'U';
                    break;
                }
                break;
            case 1892583496:
                if (str.equals("menstrual_flow")) {
                    c = 'V';
                    break;
                }
                break;
            case 1958191058:
                if (str.equals("supplemental_oxygen_flow_rate_max")) {
                    c = 'W';
                    break;
                }
                break;
            case 1958191296:
                if (str.equals("supplemental_oxygen_flow_rate_min")) {
                    c = 'X';
                    break;
                }
                break;
            case 1983072038:
                if (str.equals("body_position")) {
                    c = 'Y';
                    break;
                }
                break;
            case 2020153105:
                if (str.equals("blood_pressure_systolic_average")) {
                    c = 'Z';
                    break;
                }
                break;
            case 2036550306:
                if (str.equals("altitude")) {
                    c = '[';
                    break;
                }
                break;
            case 2056323544:
                if (str.equals("exercise")) {
                    c = '\\';
                    break;
                }
                break;
            case 2072582505:
                if (str.equals("cervical_firmness")) {
                    c = ']';
                    break;
                }
                break;
            case 2078370221:
                if (str.equals("supplemental_oxygen_flow_rate")) {
                    c = '^';
                    break;
                }
                break;
        }
        switch (c) {
            case 0:
                return FIELD_ACCURACY;
            case 1:
                return zza.zzhcu;
            case 2:
                return HealthFields.FIELD_BODY_TEMPERATURE_MEASUREMENT_LOCATION;
            case 3:
                return FIELD_DURATION;
            case 4:
                return HealthFields.FIELD_BLOOD_GLUCOSE_LEVEL;
            case 5:
                return FIELD_ACTIVITY;
            case 6:
                return HealthFields.FIELD_CERVICAL_DILATION;
            case 7:
                return zzhch;
            case '\b':
                return zzhci;
            case '\t':
                return FIELD_NUM_SEGMENTS;
            case '\n':
                return zzhcd;
            case 11:
                return HealthFields.FIELD_OXYGEN_SATURATION;
            case '\f':
                return FIELD_LATITUDE;
            case '\r':
                return zzhco;
            case 14:
                return zzhcg;
            case 15:
                return HealthFields.FIELD_SUPPLEMENTAL_OXYGEN_FLOW_RATE_AVERAGE;
            case 16:
                return FIELD_HEIGHT;
            case 17:
                return HealthFields.FIELD_BLOOD_PRESSURE_MEASUREMENT_LOCATION;
            case 18:
                return zzhby;
            case 19:
                return zzhcn;
            case 20:
                return FIELD_FOOD_ITEM;
            case 21:
                return FIELD_PERCENTAGE;
            case 22:
                return HealthFields.FIELD_CERVICAL_POSITION;
            case 23:
                return FIELD_VOLUME;
            case 24:
                return HealthFields.FIELD_BLOOD_PRESSURE_SYSTOLIC;
            case 25:
                return FIELD_WEIGHT;
            case 26:
                return FIELD_AVERAGE;
            case 27:
                return FIELD_HIGH_LONGITUDE;
            case 28:
                return FIELD_LOW_LONGITUDE;
            case 29:
                return zzhcp;
            case 30:
                return FIELD_HIGH_LATITUDE;
            case 31:
                return FIELD_STEP_LENGTH;
            case ' ':
                return FIELD_MEAL_TYPE;
            case '!':
                return FIELD_CIRCUMFERENCE;
            case '\"':
                return FIELD_NUTRIENTS;
            case '#':
                return HealthFields.FIELD_OXYGEN_SATURATION_MEASUREMENT_METHOD;
            case '$':
                return FIELD_CALORIES;
            case '%':
                return FIELD_RESISTANCE_TYPE;
            case '&':
                return HealthFields.FIELD_OVULATION_TEST_RESULT;
            case '\'':
                return zza.zzhcr;
            case '(':
                return zza.zzhcs;
            case ')':
                return zza.zzhct;
            case '*':
                return FIELD_BPM;
            case '+':
                return FIELD_MAX;
            case ',':
                return FIELD_MIN;
            case '-':
                return FIELD_RPM;
            case '.':
                return HealthFields.FIELD_TEMPORAL_RELATION_TO_SLEEP;
            case '/':
                return FIELD_SPEED;
            case '0':
                return FIELD_STEPS;
            case '1':
                return FIELD_WATTS;
            case '2':
                return zzhck;
            case '3':
                return FIELD_LONGITUDE;
            case '4':
                return FIELD_LOW_LATITUDE;
            case '5':
                return HealthFields.FIELD_BLOOD_PRESSURE_DIASTOLIC_AVERAGE;
            case '6':
                return HealthFields.FIELD_BLOOD_GLUCOSE_SPECIMEN_SOURCE;
            case '7':
                return zzhca;
            case '8':
                return FIELD_DISTANCE;
            case '9':
                return zza.zzhcv;
            case ':':
                return HealthFields.FIELD_CERVICAL_MUCUS_TEXTURE;
            case ';':
                return zzhbz;
            case '<':
                return HealthFields.FIELD_BLOOD_PRESSURE_SYSTOLIC_MAX;
            case '=':
                return HealthFields.FIELD_BLOOD_PRESSURE_SYSTOLIC_MIN;
            case '>':
                return zzhcb;
            case '?':
                return HealthFields.FIELD_CERVICAL_MUCUS_AMOUNT;
            case '@':
                return HealthFields.FIELD_OXYGEN_SATURATION_AVERAGE;
            case 'A':
                return zzhcc;
            case 'B':
                return FIELD_OCCURRENCES;
            case 'C':
                return FIELD_REVOLUTIONS;
            case 'D':
                return HealthFields.FIELD_OXYGEN_SATURATION_SYSTEM;
            case 'E':
                return FIELD_CONFIDENCE;
            case 'F':
                return HealthFields.FIELD_TEMPORAL_RELATION_TO_MEAL;
            case 'G':
                return HealthFields.FIELD_BODY_TEMPERATURE;
            case 'H':
                return FIELD_REPETITIONS;
            case 'I':
                return FIELD_ACTIVITY_CONFIDENCE;
            case 'J':
                return zzhcm;
            case 'K':
                return HealthFields.FIELD_BLOOD_PRESSURE_DIASTOLIC;
            case 'L':
                return HealthFields.FIELD_OXYGEN_SATURATION_MAX;
            case 'M':
                return HealthFields.FIELD_OXYGEN_SATURATION_MIN;
            case 'N':
                return HealthFields.FIELD_BLOOD_PRESSURE_DIASTOLIC_MAX;
            case 'O':
                return HealthFields.FIELD_BLOOD_PRESSURE_DIASTOLIC_MIN;
            case 'P':
                return zzhcj;
            case 'Q':
                return zzhcl;
            case 'R':
                return zzhce;
            case 'S':
                return zzhcf;
            case 'T':
                return FIELD_RESISTANCE;
            case 'U':
                return HealthFields.FIELD_OXYGEN_THERAPY_ADMINISTRATION_MODE;
            case 'V':
                return HealthFields.FIELD_MENSTRUAL_FLOW;
            case 'W':
                return HealthFields.FIELD_SUPPLEMENTAL_OXYGEN_FLOW_RATE_MAX;
            case 'X':
                return HealthFields.FIELD_SUPPLEMENTAL_OXYGEN_FLOW_RATE_MIN;
            case 'Y':
                return HealthFields.FIELD_BODY_POSITION;
            case 'Z':
                return HealthFields.FIELD_BLOOD_PRESSURE_SYSTOLIC_AVERAGE;
            case '[':
                return FIELD_ALTITUDE;
            case '\\':
                return FIELD_EXERCISE;
            case ']':
                return HealthFields.FIELD_CERVICAL_FIRMNESS;
            case '^':
                return HealthFields.FIELD_SUPPLEMENTAL_OXYGEN_FLOW_RATE;
            default:
                return new Field(str, i, null);
        }
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof Field) {
            Field field = (Field) obj;
            if (this.name.equals(field.name) && this.format == field.format) {
                return true;
            }
        }
        return false;
    }

    public final int getFormat() {
        return this.format;
    }

    public final String getName() {
        return this.name;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return this.name.hashCode();
    }

    public final Boolean isOptional() {
        return this.zzhcq;
    }

    @Override // java.lang.Object
    public final String toString() {
        Object[] objArr = new Object[2];
        objArr[0] = this.name;
        objArr[1] = this.format == 1 ? "i" : "f";
        return String.format("%s(%s)", objArr);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, getName(), false);
        zzbfp.zzc(parcel, 2, getFormat());
        zzbfp.zza(parcel, 3, isOptional(), false);
        zzbfp.zzc(parcel, 1000, this.versionCode);
        zzbfp.zzai(parcel, zze);
    }
}
