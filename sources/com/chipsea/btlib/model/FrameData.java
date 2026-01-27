package com.chipsea.btlib.model;

/* loaded from: classes.dex */
public class FrameData {
    private byte[] data;
    private byte deviceType;
    private byte[] full;
    private byte insCmd;

    public FrameData(byte b, byte b2, byte[] bArr) {
        setDeviceType(b);
        setInsCmd(b2);
        setDatas(bArr);
        byte[] bArr2 = new byte[length()];
        this.full = bArr2;
        int i = 0;
        bArr2[0] = b;
        bArr2[1] = b2;
        int i2 = 2;
        while (i < bArr.length) {
            this.full[i2] = bArr[i];
            i++;
            i2++;
        }
    }

    private void setDeviceType(byte b) {
        this.deviceType = b;
    }

    private void setInsCmd(byte b) {
        this.insCmd = b;
    }

    private void setDatas(byte[] bArr) {
        this.data = bArr;
    }

    public byte getDeviceType() {
        return this.deviceType;
    }

    public byte getInsCmd() {
        return this.insCmd;
    }

    public byte[] getDatas() {
        return this.data;
    }

    public byte[] getFull() {
        return this.full;
    }

    public int length() {
        return this.data.length + 2;
    }

    public byte getDatasXor() {
        byte b = (byte) (this.deviceType ^ this.insCmd);
        int i = 0;
        while (true) {
            byte[] bArr = this.data;
            if (i >= bArr.length) {
                return b;
            }
            b = (byte) (b ^ bArr[i]);
            i++;
        }
    }
}
