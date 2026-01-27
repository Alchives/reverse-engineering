package com.chipsea.code.util;

import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

/* loaded from: classes.dex */
public class DecimalFormatUtils {
    public static String getDecimalNumber(double d, int i) {
        if (i == 0) {
            return getZero(d);
        }
        if (i == 1) {
            return getOne(d);
        }
        if (i != 2) {
            return i != 3 ? "" : getThree(d);
        }
        return getTwo(d);
    }

    public static String getZero(double d) {
        new DecimalFormatSymbols().setDecimalSeparator('.');
        return new DecimalFormat("#0").format(d);
    }

    public static String getOne(double d) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        return new DecimalFormat("#0.0", decimalFormatSymbols).format(d);
    }

    public static String getTwo(double d) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        return new DecimalFormat("#0.00", decimalFormatSymbols).format(d);
    }

    public static String getThree(double d) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        return new DecimalFormat("#0.000", decimalFormatSymbols).format(d);
    }

    public static float getOneFloat(float f) {
        return new BigDecimal((double) f).setScale(1, 4).floatValue();
    }
}
