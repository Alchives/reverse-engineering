package com.chipsea.btcontrol.helper;

import android.content.Context;
import com.chipsea.code.algorithm.CsAlgoBuilder;
import com.chipsea.code.util.DecimalFormatUtils;
import com.chipsea.code.util.LanguageUIUtil;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class RoleDataParser {
    private static final String TAG = "RoleDataParser";

    private static float getBW(byte b, float f) {
        float f2;
        float f3;
        if (b == 1) {
            f2 = f - 80.0f;
            f3 = 0.7f;
        } else {
            f2 = f - 70.0f;
            f3 = 0.6f;
        }
        return f2 * f3;
    }

    public static List<RoleDataItemParam> weightParse(Context context, RoleDataInfo roleDataInfo) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(mapWeight(context, roleDataInfo));
        arrayList.add(mapBMI(context, roleDataInfo));
        return arrayList;
    }

    public static List<RoleDataItemParam> fatParse(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(mapAxunge(context, roleDataInfo, roleInfo));
        arrayList.add(mapMuscle(context, roleDataInfo, roleInfo));
        arrayList.add(mapViscera(context, roleDataInfo));
        arrayList.add(mapBone(context, roleDataInfo, roleInfo));
        arrayList.add(mapWater(context, roleDataInfo, roleInfo));
        arrayList.add(mapMetabolism(context, roleDataInfo, roleInfo));
        arrayList.add(mapAxungeCorpulent(context, roleDataInfo, roleInfo));
        arrayList.add(mapAxungdProtein(context, roleDataInfo, roleInfo));
        arrayList.add(mapThinWeight(context, roleDataInfo, roleInfo));
        arrayList.add(mapAxungeBodyAge(context, roleDataInfo, roleInfo));
        return arrayList;
    }

    public static List<RoleDataItemParam> r1Parse(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(mapAxunge(context, roleDataInfo, roleInfo));
        arrayList.add(mapMuscle(context, roleDataInfo, roleInfo));
        arrayList.add(mapViscera(context, roleDataInfo));
        arrayList.add(mapBone(context, roleDataInfo, roleInfo));
        arrayList.add(mapWater(context, roleDataInfo, roleInfo));
        arrayList.add(mapMetabolism(context, roleDataInfo, roleInfo));
        arrayList.add(mapCorpulent(context, roleDataInfo, roleInfo));
        arrayList.add(mapProtein(context, roleDataInfo, roleInfo));
        arrayList.add(mapThinWeight(context, roleDataInfo, roleInfo));
        arrayList.add(mapBodyAge(context, roleDataInfo, roleInfo));
        return arrayList;
    }

    public static boolean judgeRlAndBw(RoleDataInfo roleDataInfo) {
        return roleDataInfo.getR1() > 0.0f;
    }

    private static RoleDataItemParam mapCorpulent(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        int calHeight = getCalHeight(roleInfo, roleDataInfo);
        String calSex = getCalSex(roleInfo, roleDataInfo);
        int calAge = getCalAge(roleInfo, roleDataInfo);
        float oneFloat = DecimalFormatUtils.getOneFloat(CsAlgoBuilder.calOD(roleDataInfo, (float) calHeight, roleDataInfo.getWeight(), (byte) (!calSex.equals("女")), calAge));
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_corpulent_icon);
        roleDataItemParam.setName(context.getString(R.string.reportCorpulent));
        int corpulentLevel = StandardUtil.getCorpulentLevel(oneFloat);
        LogUtil.i(TAG, "level:" + corpulentLevel);
        roleDataItemParam.setStandardLever(corpulentLevel);
        roleDataItemParam.setValue(Float.valueOf(oneFloat));
        if (corpulentLevel == 1) {
            roleDataItemParam.setStandardName(R.string.corState1);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (corpulentLevel == 2) {
            roleDataItemParam.setStandardName(R.string.corState2);
            roleDataItemParam.setStandardColor(R.color.standard3);
        } else if (corpulentLevel == 3) {
            roleDataItemParam.setStandardName(R.string.corState3);
            roleDataItemParam.setStandardColor(R.color.corStandard3);
        } else if (corpulentLevel == 4) {
            roleDataItemParam.setStandardName(R.string.corState4);
            roleDataItemParam.setStandardColor(R.color.corStandard4);
        } else if (corpulentLevel == 5) {
            roleDataItemParam.setStandardName(R.string.corState5);
            roleDataItemParam.setStandardColor(R.color.standard4);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapAxungeCorpulent(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        int calHeight = getCalHeight(roleInfo, roleDataInfo);
        String calSex = getCalSex(roleInfo, roleDataInfo);
        int calAge = getCalAge(roleInfo, roleDataInfo);
        float oneFloat = DecimalFormatUtils.getOneFloat(CsAlgoBuilder.calOD(roleDataInfo, (float) calHeight, roleDataInfo.getWeight(), (byte) (!calSex.equals("女")), calAge));
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_corpulent_icon);
        roleDataItemParam.setName(context.getString(R.string.reportCorpulent));
        int corpulentLevel = StandardUtil.getCorpulentLevel(oneFloat);
        LogUtil.i(TAG, "level:" + corpulentLevel);
        roleDataItemParam.setStandardLever(corpulentLevel);
        roleDataItemParam.setValue(Float.valueOf(oneFloat));
        if (corpulentLevel == 1) {
            roleDataItemParam.setStandardName(R.string.corState1);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (corpulentLevel == 2) {
            roleDataItemParam.setStandardName(R.string.corState2);
            roleDataItemParam.setStandardColor(R.color.standard3);
        } else if (corpulentLevel == 3) {
            roleDataItemParam.setStandardName(R.string.corState3);
            roleDataItemParam.setStandardColor(R.color.corStandard3);
        } else if (corpulentLevel == 4) {
            roleDataItemParam.setStandardName(R.string.corState4);
            roleDataItemParam.setStandardColor(R.color.corStandard4);
        } else if (corpulentLevel == 5) {
            roleDataItemParam.setStandardName(R.string.corState5);
            roleDataItemParam.setStandardColor(R.color.standard4);
        }
        return roleDataItemParam;
    }

    public static int getCalAge(RoleInfo roleInfo, RoleDataInfo roleDataInfo) {
        if (roleDataInfo != null) {
            return roleDataInfo.getAge() == 0 ? TimeUtil.getAgeThroughBirthday(roleInfo.getBirthday()) : roleDataInfo.getAge();
        }
        return TimeUtil.getAgeThroughBirthday(roleInfo.getBirthday());
    }

    public static String getCalSex(RoleInfo roleInfo, RoleDataInfo roleDataInfo) {
        if (roleDataInfo.getHeight() > 0) {
            return roleDataInfo.getSex() == 1 ? "男" : "女";
        }
        return roleInfo.getSex();
    }

    public static int getCalHeight(RoleInfo roleInfo, RoleDataInfo roleDataInfo) {
        return roleDataInfo.getHeight() == 0 ? roleInfo.getHeight() : roleDataInfo.getHeight();
    }

    private static RoleDataItemParam mapThinWeight(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_thin_weight_icon);
        roleDataItemParam.setName(String.format(context.getString(R.string.reportThinWeight), context.getString(StandardUtil.getInstance(context).getWeightExchangeUnit())));
        float thinWeight = getThinWeight(roleDataInfo, roleInfo);
        roleDataItemParam.setValue(thinWeight == 0.0f ? context.getString(R.string.reportNoData) : StandardUtil.getWeightExchangeValue1(context, thinWeight, "", roleDataInfo.getScaleProperty()));
        roleDataItemParam.setStandardName(0);
        roleDataItemParam.setStandardColor(0);
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapBodyAge(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_body_age_icon);
        roleDataItemParam.setName(context.getString(R.string.reportBodyAge));
        roleDataItemParam.setValue(Integer.valueOf((int) roleDataInfo.getBody_age()));
        roleDataItemParam.setStandardName(0);
        roleDataItemParam.setStandardColor(0);
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapAxungeBodyAge(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        int calHeight = getCalHeight(roleInfo, roleDataInfo);
        String calSex = getCalSex(roleInfo, roleDataInfo);
        int calAge = getCalAge(roleInfo, roleDataInfo);
        int calBodyAge = CsAlgoBuilder.calBodyAge((float) calHeight, roleDataInfo.getWeight(), (byte) (!calSex.equals("女")), calAge, roleDataInfo.getAxunge());
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_body_age_icon);
        roleDataItemParam.setName(context.getString(R.string.reportBodyAge));
        roleDataItemParam.setValue(Integer.valueOf(calBodyAge));
        roleDataItemParam.setStandardName(0);
        roleDataItemParam.setStandardColor(0);
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapProtein(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_protein_icon);
        roleDataItemParam.setName(context.getString(R.string.reportProtein));
        float protein = getProtein(roleDataInfo, roleInfo);
        int proteinLevel = StandardUtil.getProteinLevel(protein);
        roleDataItemParam.setStandardLever(proteinLevel);
        roleDataItemParam.setValue(protein == 0.0f ? context.getString(R.string.reportNoData) : Float.valueOf(protein));
        if (proteinLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportLow);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (proteinLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (proteinLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportHigh);
            roleDataItemParam.setStandardColor(R.color.standard3);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapAxungdProtein(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        float oneFloat = DecimalFormatUtils.getOneFloat(CsAlgoBuilder.calPM(roleDataInfo.getWeight(), (byte) (!getCalSex(roleInfo, roleDataInfo).equals("女")), roleDataInfo.getAxunge(), roleDataInfo.getWater()));
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_protein_icon);
        roleDataItemParam.setName(context.getString(R.string.reportProtein));
        int proteinLevel = StandardUtil.getProteinLevel(oneFloat);
        roleDataItemParam.setStandardLever(proteinLevel);
        roleDataItemParam.setValue(oneFloat == 0.0f ? context.getString(R.string.reportNoData) : Float.valueOf(oneFloat));
        if (proteinLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportLow);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (proteinLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (proteinLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportHigh);
            roleDataItemParam.setStandardColor(R.color.standard3);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapMetabolism(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_metabolism_icon);
        roleDataItemParam.setName(String.format(context.getString(R.string.reportMetabolism), context.getString(R.string.metabolismUnit)));
        int metabolismLevel = StandardUtil.getMetabolismLevel(roleInfo, roleDataInfo);
        roleDataItemParam.setStandardLever(metabolismLevel);
        roleDataItemParam.setValue(roleDataInfo.getMetabolism() == 0.0f ? context.getString(R.string.reportNoData) : Float.valueOf(roleDataInfo.getMetabolism()));
        if (metabolismLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportLow);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (metabolismLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (metabolismLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportHigh);
            roleDataItemParam.setStandardColor(R.color.standard3);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapWater(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_water_icon);
        roleDataItemParam.setName(context.getString(R.string.reportWater));
        int waterLevel = StandardUtil.getWaterLevel(roleInfo, roleDataInfo);
        roleDataItemParam.setStandardLever(waterLevel);
        roleDataItemParam.setValue(roleDataInfo.getWater() == 0.0f ? context.getString(R.string.reportNoData) : Float.valueOf(DecimalFormatUtils.getOneFloat(roleDataInfo.getWater())));
        if (waterLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportLow);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (waterLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (waterLevel == 3) {
            roleDataItemParam.setStandardName(LanguageUIUtil.getInstance(context).isChinese() ? R.string.nice_tips : R.string.reportHigh);
            roleDataItemParam.setStandardColor(R.color.standard3);
        }
        return roleDataItemParam;
    }

    public static float getOd(RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        float weight = roleDataInfo.getWeight();
        float bw = roleDataInfo.getBw();
        if (bw == 0.0f) {
            return 0.0f;
        }
        return Float.valueOf(DecimalFormatUtils.getOne((double) (((weight - bw) / bw) * 100.0f))).floatValue();
    }

    public static float getThinWeight(RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        LogUtil.i(TAG, "++weight+" + roleDataInfo.getWeight() + "++axunge+" + roleDataInfo.getAxunge());
        return Float.parseFloat(DecimalFormatUtils.getOne((double) (roleDataInfo.getWeight() * (1.0f - (roleDataInfo.getAxunge() / 100.0f)))));
    }

    public static float getProtein(RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        if (roleDataInfo.getAge() <= 17) {
            return 0.0f;
        }
        int calHeight = getCalHeight(roleInfo, roleDataInfo);
        String calSex = getCalSex(roleInfo, roleDataInfo);
        int calAge = getCalAge(roleInfo, roleDataInfo);
        return new CsAlgoBuilder((float) calHeight, roleDataInfo.getWeight(), (byte) (!calSex.equals("女")), calAge, roleDataInfo.getR1()).getPMPercent();
    }

    private static RoleDataItemParam mapBone(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_bone_icon);
        roleDataItemParam.setName(String.format(context.getString(R.string.reportBone), context.getString(StandardUtil.getInstance(context).getWeightExchangeUnit())));
        int boneLevel = StandardUtil.getBoneLevel(roleInfo, roleDataInfo);
        roleDataItemParam.setStandardLever(boneLevel);
        roleDataItemParam.setValue(StandardUtil.getInstance(context).getWeightExchangeValue(roleDataInfo.getBone(), "", (byte) 1));
        if (boneLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportLow);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (boneLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (boneLevel == 3) {
            roleDataItemParam.setStandardName(LanguageUIUtil.getInstance(context).isChinese() ? R.string.nice_tips : R.string.reportHigh);
            roleDataItemParam.setStandardColor(R.color.standard3);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapViscera(Context context, RoleDataInfo roleDataInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_viscera_icon);
        roleDataItemParam.setName(context.getString(R.string.reportViscera));
        int visceraLevel = StandardUtil.getVisceraLevel(roleDataInfo);
        roleDataItemParam.setStandardLever(visceraLevel);
        roleDataItemParam.setValue(roleDataInfo.getViscera() == 0.0f ? context.getString(R.string.reportNoData) : Float.valueOf(roleDataInfo.getViscera()));
        if (visceraLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportSlim);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (visceraLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (visceraLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportExtraBaggage);
            roleDataItemParam.setStandardColor(R.color.standard3);
        } else if (visceraLevel == 4) {
            roleDataItemParam.setStandardName(R.string.reportObesity);
            roleDataItemParam.setStandardColor(R.color.standard4);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapMuscle(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        Object obj;
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_muscle_icon);
        roleDataItemParam.setName(context.getString(R.string.reportMuscle));
        int muscleLevel = StandardUtil.getMuscleLevel(roleInfo, roleDataInfo, context);
        roleDataItemParam.setStandardLever(muscleLevel);
        if (roleDataInfo.getMuscle() == 0.0f) {
            obj = context.getString(R.string.reportNoData);
        } else {
            obj = Float.valueOf(DecimalFormatUtils.getOneFloat(roleDataInfo.getMuscle()));
        }
        roleDataItemParam.setValue(obj);
        if (muscleLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportLow);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (muscleLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (muscleLevel == 3) {
            roleDataItemParam.setStandardName(LanguageUIUtil.getInstance(context).isChinese() ? R.string.nice_tips : R.string.reportHigh);
            roleDataItemParam.setStandardColor(R.color.standard3);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapAxunge(Context context, RoleDataInfo roleDataInfo, RoleInfo roleInfo) {
        Object obj;
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_fat_icon);
        roleDataItemParam.setName(context.getString(R.string.reportAxunge));
        int axungeLevel = StandardUtil.getAxungeLevel(roleInfo, roleDataInfo, context);
        roleDataItemParam.setStandardLever(axungeLevel);
        if (roleDataInfo.getAxunge() == 0.0f) {
            obj = context.getString(R.string.reportNoData);
        } else {
            obj = Float.valueOf(DecimalFormatUtils.getOneFloat(roleDataInfo.getAxunge()));
        }
        roleDataItemParam.setValue(obj);
        if (axungeLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportSlim);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (axungeLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (axungeLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportExtraBaggage);
            roleDataItemParam.setStandardColor(R.color.standard3);
        } else if (axungeLevel == 4) {
            roleDataItemParam.setStandardName(R.string.reportObesity);
            roleDataItemParam.setStandardColor(R.color.standard4);
        }
        return roleDataItemParam;
    }

    private static RoleDataItemParam mapBMI(Context context, RoleDataInfo roleDataInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_bmi_icon);
        roleDataItemParam.setName(context.getString(R.string.reportBmi));
        int bmiLevel = StandardUtil.getBmiLevel(roleDataInfo, context);
        roleDataItemParam.setStandardLever(bmiLevel);
        roleDataItemParam.setValue(roleDataInfo.getBmi() == 0.0f ? context.getString(R.string.reportNoData) : Float.valueOf(roleDataInfo.getBmi()));
        if (bmiLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportSlim);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (bmiLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (bmiLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportExtraBaggage);
            roleDataItemParam.setStandardColor(R.color.standard3);
        } else if (bmiLevel == 4) {
            roleDataItemParam.setStandardName(R.string.reportObesity);
            roleDataItemParam.setStandardColor(R.color.standard4);
        }
        return roleDataItemParam;
    }

    public static RoleDataItemParam mapWeight(Context context, RoleDataInfo roleDataInfo) {
        RoleDataItemParam roleDataItemParam = new RoleDataItemParam();
        roleDataItemParam.setDataInfo(roleDataInfo);
        roleDataItemParam.setIcon(R.mipmap.item_weight_icon);
        roleDataItemParam.setValue(StandardUtil.getInstance(context).getWeightExchangeValue(roleDataInfo.getWeight(), roleDataInfo.getScaleWeight(), roleDataInfo.getScaleProperty()));
        int weightLevel = StandardUtil.getWeightLevel(roleDataInfo, context);
        roleDataItemParam.setStandardLever(weightLevel);
        roleDataItemParam.setName(String.format(context.getString(R.string.reportWeight), context.getString(StandardUtil.getInstance(context).getWeightExchangeUnit())));
        if (weightLevel == 1) {
            roleDataItemParam.setStandardName(R.string.reportSlim);
            roleDataItemParam.setStandardColor(R.color.standard1);
        } else if (weightLevel == 2) {
            roleDataItemParam.setStandardName(R.string.reportStandard);
            roleDataItemParam.setStandardColor(R.color.standard2);
        } else if (weightLevel == 3) {
            roleDataItemParam.setStandardName(R.string.reportExtraBaggage);
            roleDataItemParam.setStandardColor(R.color.standard3);
        } else if (weightLevel == 4) {
            roleDataItemParam.setStandardName(R.string.reportObesity);
            roleDataItemParam.setStandardColor(R.color.standard4);
        }
        return roleDataItemParam;
    }
}
