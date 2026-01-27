package com.chipsea.btlib.protocal;

import com.chipsea.btlib.util.BytesUtil;

/* loaded from: classes.dex */
public class syncJdInstruction {
    public static byte[] syncUserInformation(byte b, byte b2, short s) {
        byte[] bArr = new byte[20];
        bArr[0] = 0;
        bArr[1] = -15;
        bArr[2] = 5;
        bArr[3] = 1;
        bArr[4] = b;
        bArr[5] = b2;
        byte[] shortToByteArray = BytesUtil.shortToByteArray(s);
        bArr[6] = shortToByteArray[0];
        bArr[7] = shortToByteArray[1];
        for (int i = 8; i < 20; i++) {
            bArr[i] = 0;
        }
        return bArr;
    }

    public static byte[] syncDeviceInformation() {
        byte[] bArr = new byte[20];
        bArr[0] = 0;
        bArr[1] = -16;
        for (int i = 2; i < 20; i++) {
            bArr[i] = 0;
        }
        return bArr;
    }
}
