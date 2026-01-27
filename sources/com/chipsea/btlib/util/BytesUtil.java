package com.chipsea.btlib.util;

import com.chipsea.btlib.model.DataType;
import com.chipsea.btlib.util.CsBtUtil_v11;

/* loaded from: classes.dex */
public class BytesUtil {
    public static byte[] shortToByteArray(short s) {
        return new byte[]{(byte) (s >> 8), (byte) (s >> 0)};
    }

    public static byte[] subBytes(byte[] bArr, int i, int i2) {
        int i3;
        if (i2 <= 0 || bArr.length < (i3 = i + i2)) {
            return null;
        }
        byte[] bArr2 = new byte[i2];
        for (int i4 = i; i4 < i3; i4++) {
            bArr2[i4 - i] = bArr[i4];
        }
        return bArr2;
    }

    public static byte[] getMacBytes(String str) {
        byte[] bArr = new byte[6];
        String[] split = str.split(":");
        for (int i = 0; i < split.length; i++) {
            bArr[i] = (byte) Integer.parseInt(split[i], 16);
        }
        return bArr;
    }

    public static String bytesToHexString(byte[] bArr) {
        StringBuilder sb = new StringBuilder("");
        if (bArr == null || bArr.length <= 0) {
            return null;
        }
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & DataType.EXTEND);
            if (hexString.length() < 2) {
                sb.append(0);
            }
            sb.append(hexString);
        }
        return sb.toString();
    }

    public static String bytesToPrintString(byte[] bArr) {
        StringBuilder sb = new StringBuilder("");
        if (bArr == null || bArr.length <= 0) {
            return null;
        }
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & DataType.EXTEND);
            if (hexString.length() < 2) {
                hexString = "0" + hexString;
            }
            sb.append("0x" + hexString);
            sb.append(",");
        }
        return sb.toString();
    }

    public static int bytesToInt(byte[] bArr) {
        try {
            return Integer.parseInt(bytesToHexString(bArr), 16);
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    public static byte changeCloudProperty2Standard(byte b) {
        String str;
        String str2;
        CsBtUtil_v11.Weight_Unit unit = getUnit(b);
        CsBtUtil_v11.Weight_Digit cloudDigit = getCloudDigit(b);
        if (unit == CsBtUtil_v11.Weight_Unit.JIN) {
            str = "00001";
        } else if (unit == CsBtUtil_v11.Weight_Unit.LB) {
            str = "00010";
        } else if (unit == CsBtUtil_v11.Weight_Unit.ST) {
            str = "00011";
        } else {
            str = "00000";
        }
        if (cloudDigit == CsBtUtil_v11.Weight_Digit.ONE) {
            str2 = str + "001";
        } else if (cloudDigit == CsBtUtil_v11.Weight_Digit.TWO) {
            str2 = str + "101";
        } else {
            str2 = str + "011";
        }
        return (byte) Integer.parseInt(str2, 2);
    }

    public static byte getDatasXor(byte[] bArr, int i, int i2) {
        byte b = bArr[i];
        while (true) {
            i = (byte) (i + 1);
            if (i > i2) {
                return b;
            }
            b = (byte) (b ^ bArr[i]);
        }
    }

    public static byte getDeviceTpe4BV2(byte b) {
        return Byte.parseByte(byteToBit(b).substring(2, 3));
    }

    public static void putInt(byte[] bArr, int i, int i2) {
        bArr[i2 + 0] = (byte) (i >> 24);
        bArr[i2 + 1] = (byte) (i >> 16);
        bArr[i2 + 2] = (byte) (i >> 8);
        bArr[i2 + 3] = (byte) (i >> 0);
    }

    public static void putShort(byte[] bArr, short s, int i) {
        bArr[i + 0] = (byte) (s >> 8);
        bArr[i + 1] = (byte) (s >> 0);
    }

    public static String byteToBit(byte b) {
        return "" + ((int) ((byte) ((b >> 7) & 1))) + ((int) ((byte) ((b >> 6) & 1))) + ((int) ((byte) ((b >> 5) & 1))) + ((int) ((byte) ((b >> 4) & 1))) + ((int) ((byte) ((b >> 3) & 1))) + ((int) ((byte) ((b >> 2) & 1))) + ((int) ((byte) ((b >> 1) & 1))) + ((int) ((byte) ((b >> 0) & 1)));
    }

    public static CsBtUtil_v11.Weight_Unit getUnit(byte b) {
        CsBtUtil_v11.Weight_Unit weight_Unit = CsBtUtil_v11.Weight_Unit.KG;
        String byteToBit = byteToBit(b);
        if (byteToBit.substring(3, 5).equalsIgnoreCase("01")) {
            return CsBtUtil_v11.Weight_Unit.JIN;
        }
        if (byteToBit.substring(3, 5).equalsIgnoreCase("10")) {
            return CsBtUtil_v11.Weight_Unit.LB;
        }
        if (byteToBit.substring(3, 5).equalsIgnoreCase("11")) {
            return CsBtUtil_v11.Weight_Unit.ST;
        }
        return CsBtUtil_v11.Weight_Unit.KG;
    }

    public static CsBtUtil_v11.Weight_Digit getDigit(byte b) {
        CsBtUtil_v11.Weight_Digit weight_Digit = CsBtUtil_v11.Weight_Digit.ONE;
        String byteToBit = byteToBit(b);
        if (byteToBit.substring(5, 7).equalsIgnoreCase("01")) {
            return CsBtUtil_v11.Weight_Digit.ZERO;
        }
        if (byteToBit.substring(5, 7).equalsIgnoreCase("10")) {
            return CsBtUtil_v11.Weight_Digit.TWO;
        }
        return CsBtUtil_v11.Weight_Digit.ONE;
    }

    public static CsBtUtil_v11.Weight_Digit getCloudDigit(byte b) {
        CsBtUtil_v11.Weight_Digit weight_Digit = CsBtUtil_v11.Weight_Digit.TWO;
        String byteToBit = byteToBit(b);
        if (byteToBit.substring(5, 7).equalsIgnoreCase("01")) {
            return CsBtUtil_v11.Weight_Digit.ZERO;
        }
        if (byteToBit.substring(5, 7).equalsIgnoreCase("10")) {
            return CsBtUtil_v11.Weight_Digit.ONE;
        }
        return CsBtUtil_v11.Weight_Digit.TWO;
    }

    public static byte getCmdId(byte b) {
        return Byte.parseByte(byteToBit(b).substring(7, 8));
    }

    public static byte[] getBooleanArray(byte b) {
        byte[] bArr = new byte[8];
        for (int i = 0; i <= 7; i++) {
            bArr[i] = (byte) (b & 1);
            b = (byte) (b >> 1);
        }
        return bArr;
    }
}
