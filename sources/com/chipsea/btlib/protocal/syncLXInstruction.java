package com.chipsea.btlib.protocal;

import com.chipsea.btlib.util.BytesUtil;

/* loaded from: classes.dex */
public class syncLXInstruction {
    public static byte[] Register(String str) {
        return new byte[]{16, 9, 0, 1, BytesUtil.getMacBytes(str)[0], BytesUtil.getMacBytes(str)[1], BytesUtil.getMacBytes(str)[2], BytesUtil.getMacBytes(str)[3], BytesUtil.getMacBytes(str)[4], BytesUtil.getMacBytes(str)[5], 1};
    }

    public static byte[] LoginReply(byte[] bArr) {
        return new byte[]{16, 11, 0, 8, 1, bArr[0], bArr[1], bArr[2], bArr[3], bArr[4], bArr[5], 0, 2};
    }

    public static byte[] InitReply() {
        byte[] bArr = new byte[10];
        bArr[0] = 16;
        bArr[1] = 8;
        bArr[2] = 0;
        bArr[3] = 10;
        bArr[4] = 24;
        BytesUtil.putInt(bArr, (int) (System.currentTimeMillis() / 1000), 5);
        bArr[9] = 80;
        return bArr;
    }

    public static byte[] GetMeasureData() {
        return new byte[]{16, 4, 72, 1, 1, 1};
    }
}
