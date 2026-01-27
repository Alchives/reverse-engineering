package com.chipsea.btlib.util;

import com.chipsea.btlib.model.DataType;
import com.chipsea.btlib.model.WeightParserReturn;
import com.chipsea.btlib.util.CsBtUtil_v11;
import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

/* loaded from: classes.dex */
public class WeightUnitUtil {
    public static float JIN2KG(float f) {
        return f * 0.5f;
    }

    public static float KG2JIN(float f) {
        return f * 2.0f;
    }

    public static float LB2KG(float f) {
        return f * 0.4535924f;
    }

    public static String KG2ST(float f) {
        float KG2LB = KG2LB(f);
        return ((int) (KG2LB / 14.0f)) + ":" + new BigDecimal((double) (KG2LB % 14.0f)).setScale(1, 4).floatValue();
    }

    public static String LB2ST(float f) {
        return ((int) (f / 14.0f)) + ":" + new BigDecimal((double) (f % 14.0f)).setScale(1, 4).floatValue();
    }

    public static float KG2LB_WSK(float f) {
        return ((float) (((((int) (((f * 10.0f) * 11023.0f) / 5000.0f)) + 1) / 2) * 2)) / 10.0f;
    }

    public static float KG2LB(float f) {
        return KG2LB_WSK(f);
    }

    public static float ST2LB(String str) {
        String[] split = str.split(":");
        if (split.length == 2) {
            return ((float) (Integer.parseInt(split[0]) * 14)) + Float.parseFloat(split[1]);
        }
        return 0.0f;
    }

    public static float ST2KG(String str) {
        String[] split = str.split(":");
        if (split.length == 2) {
            return LB2KG(((float) (Integer.parseInt(split[0]) * 14)) + Float.parseFloat(split[1]));
        }
        return 0.0f;
    }

    public static WeightParserReturn Parser(byte b, byte b2, byte b3, boolean z) {
        CsBtUtil_v11.Weight_Digit weight_Digit;
        float f;
        CsBtUtil_v11.Weight_Unit unit = BytesUtil.getUnit(b3);
        if (z) {
            weight_Digit = BytesUtil.getCloudDigit(b3);
        } else {
            weight_Digit = BytesUtil.getDigit(b3);
        }
        WeightParserReturn weightParserReturn = new WeightParserReturn();
        int i = 0;
        byte[] bArr = {b, b2};
        if (weight_Digit == CsBtUtil_v11.Weight_Digit.ONE) {
            f = ((float) BytesUtil.bytesToInt(bArr)) / 10.0f;
            i = 1;
        } else if (weight_Digit == CsBtUtil_v11.Weight_Digit.TWO) {
            f = ((float) BytesUtil.bytesToInt(bArr)) / 100.0f;
            i = 2;
        } else {
            f = (float) BytesUtil.bytesToInt(bArr);
        }
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        float floatValue = new BigDecimal((double) f).setScale(i, 4).floatValue();
        if (unit == CsBtUtil_v11.Weight_Unit.ST) {
            weightParserReturn.scaleWeight = (b & DataType.EXTEND) + ":" + (((float) (b2 & DataType.EXTEND)) / 10.0f);
        } else if (i == 0) {
            weightParserReturn.scaleWeight = "" + ((int) floatValue);
        } else if (i == 1) {
            weightParserReturn.scaleWeight = new DecimalFormat("#0.0", decimalFormatSymbols).format((double) floatValue);
        } else if (i == 2) {
            weightParserReturn.scaleWeight = new DecimalFormat("#0.00", decimalFormatSymbols).format((double) floatValue);
        }
        if (unit == CsBtUtil_v11.Weight_Unit.JIN) {
            weightParserReturn.kgWeight = (double) JIN2KG(floatValue);
        } else if (unit == CsBtUtil_v11.Weight_Unit.LB) {
            weightParserReturn.kgWeight = (double) LB2KG(floatValue);
        } else if (unit == CsBtUtil_v11.Weight_Unit.ST) {
            weightParserReturn.kgWeight = (double) ST2KG(weightParserReturn.scaleWeight);
        } else {
            weightParserReturn.kgWeight = (double) floatValue;
        }
        weightParserReturn.kgWeight = new BigDecimal(weightParserReturn.kgWeight).setScale(i, 4).doubleValue();
        return weightParserReturn;
    }
}
