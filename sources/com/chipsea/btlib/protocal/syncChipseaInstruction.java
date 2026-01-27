package com.chipsea.btlib.protocal;

import com.chipsea.btlib.model.DataType;
import com.chipsea.btlib.util.BytesUtil;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;

/* loaded from: classes.dex */
public class syncChipseaInstruction {
    private static byte mergePackageField(byte b, byte b2) {
        return (byte) (((byte) (b << 4)) | b2);
    }

    private static byte mergeSexAndAge(byte b, byte b2) {
        return (byte) (b == 1 ? b2 | 128 : b2 & Byte.MAX_VALUE);
    }

    private static int getAgeThroughBirthday(String str) {
        String format = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).format(new Date(System.currentTimeMillis()));
        return Integer.valueOf(format.substring(0, 4)).intValue() - Integer.valueOf(str.substring(0, 4)).intValue();
    }

    public static byte[] sycnRetrieveHistoryData_v11() {
        byte[] bArr = new byte[20];
        bArr[0] = -54;
        bArr[1] = 17;
        bArr[2] = 2;
        bArr[3] = 17;
        bArr[4] = 1;
        bArr[5] = BytesUtil.getDatasXor(bArr, 1, 4);
        for (int i = 6; i < 20; i++) {
            bArr[i] = 0;
        }
        return bArr;
    }

    public static byte[] syncSelectedUserId(int i) {
        byte[] bArr = new byte[9];
        bArr[0] = -54;
        bArr[1] = 17;
        bArr[2] = 5;
        bArr[3] = 21;
        BytesUtil.putInt(bArr, i, 4);
        bArr[8] = BytesUtil.getDatasXor(bArr, 1, 7);
        return bArr;
    }

    public static ArrayList<byte[]> sycnAllRoleInfo_v11(ArrayList<RoleInfo> arrayList) {
        ArrayList<byte[]> arrayList2 = new ArrayList<>();
        int currentTimeMillis = (int) (System.currentTimeMillis() / 1000);
        char c = 3;
        byte b = -54;
        if (arrayList.size() == 1) {
            RoleInfo roleInfo = arrayList.get(0);
            byte[] bArr = new byte[20];
            bArr[0] = -54;
            bArr[1] = 17;
            bArr[2] = 16;
            bArr[3] = 16;
            bArr[4] = mergePackageField((byte) 1, (byte) 1);
            BytesUtil.putInt(bArr, currentTimeMillis, 5);
            bArr[9] = 0;
            bArr[10] = 0;
            BytesUtil.putInt(bArr, roleInfo.roleId, 11);
            bArr[15] = mergeSexAndAge(roleInfo.sex, roleInfo.age);
            bArr[16] = roleInfo.height;
            BytesUtil.putShort(bArr, roleInfo.weight, 17);
            bArr[19] = BytesUtil.getDatasXor(bArr, 1, 18);
            arrayList2.add(bArr);
        } else {
            int i = 6;
            int size = (arrayList.size() * 8) + 6;
            byte[] bArr2 = new byte[size];
            BytesUtil.putInt(bArr2, currentTimeMillis, 0);
            bArr2[4] = 0;
            bArr2[5] = 0;
            Iterator<RoleInfo> it = arrayList.iterator();
            while (it.hasNext()) {
                RoleInfo next = it.next();
                BytesUtil.putInt(bArr2, next.roleId, i);
                int i2 = i + 4;
                bArr2[i2] = mergeSexAndAge(next.sex, next.age);
                int i3 = i2 + 1;
                bArr2[i3] = next.height;
                int i4 = i3 + 1;
                BytesUtil.putShort(bArr2, next.weight, i4);
                i = i4 + 2;
            }
            int i5 = size / 14;
            int i6 = size % 14;
            if (i6 > 0) {
                i5++;
            }
            int i7 = 0;
            while (i7 < i5) {
                int i8 = (i7 != i5 + -1 || i6 == 0) ? 14 : i6;
                byte[] bArr3 = new byte[i8 + 6];
                bArr3[0] = b;
                bArr3[1] = 17;
                bArr3[2] = (byte) (i8 + 2);
                bArr3[c] = 16;
                int i9 = i7 + 1;
                bArr3[4] = mergePackageField((byte) i9, (byte) i5);
                System.arraycopy(bArr2, i7 * 14, bArr3, 5, i8);
                int i10 = i8 + 5;
                bArr3[i10] = BytesUtil.getDatasXor(bArr3, 1, i10 - 1);
                arrayList2.add(bArr3);
                i7 = i9;
                c = 3;
                b = -54;
            }
        }
        return arrayList2;
    }

    public static byte[] syncRoleInfo_v10(int i, byte b, byte b2, String str) {
        byte[] bArr = new byte[20];
        String[] split = new SimpleDateFormat("yy:MM:dd:HH:mm:ss", Locale.getDefault()).format(new Date(System.currentTimeMillis())).split(":");
        bArr[0] = -54;
        bArr[1] = 16;
        bArr[2] = 14;
        bArr[3] = 1;
        bArr[4] = (byte) (Integer.parseInt(split[0]) & 255);
        bArr[5] = (byte) (Integer.parseInt(split[1]) & 255);
        bArr[6] = (byte) (Integer.parseInt(split[2]) & 255);
        bArr[7] = (byte) (Integer.parseInt(split[3]) & 255);
        bArr[8] = (byte) (Integer.parseInt(split[4]) & 255);
        bArr[9] = (byte) (Integer.parseInt(split[5]) & 255);
        BytesUtil.putInt(bArr, i, 10);
        bArr[14] = (byte) (b & DataType.EXTEND);
        bArr[15] = (byte) (getAgeThroughBirthday(str) & 255);
        bArr[16] = (byte) (b2 & DataType.EXTEND);
        bArr[17] = BytesUtil.getDatasXor(bArr, 1, 16);
        bArr[18] = 0;
        bArr[19] = 0;
        return bArr;
    }
}
