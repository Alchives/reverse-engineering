package com.chipsea.btlib.protocal;

import com.chipsea.btlib.model.DataType;
import com.chipsea.btlib.model.WeightParserReturn;
import com.chipsea.btlib.model.exception.FrameFormatIllegalException;
import com.chipsea.btlib.util.BytesUtil;
import com.chipsea.btlib.util.WeightUnitUtil;

/* loaded from: classes.dex */
public class chipseaBroadcastFrame {
    public byte cmdId;
    public byte dataLength;
    public byte deviceType;
    public String mac;
    public int measureSeqNo;
    public String procotalType;
    public int productId;
    public float r1;
    public byte scaleProperty;
    public String scaleWeight;
    public byte version;
    public double weight;

    public String toString() {
        return "chipseaBroadcastFrame{deviceType=" + ((int) this.deviceType) + ", cmdId=" + ((int) this.cmdId) + ", weight=" + this.weight + ", productId=" + this.productId + ", procotalType='" + this.procotalType + "', scaleWeight='" + this.scaleWeight + "', scaleProperty=" + ((int) this.scaleProperty) + ", measureSeqNo=" + this.measureSeqNo + ", version=" + ((int) this.version) + ", r1=" + this.r1 + '}';
    }

    public chipseaBroadcastFrame(String str) {
        this.version = 0;
        this.deviceType = 1;
        this.cmdId = 0;
        this.weight = 0.0d;
        this.productId = 0;
        this.mac = str;
    }

    private void okokParser(byte[] bArr, String str) {
        this.mac = str;
        byte b = bArr[1];
        this.version = b;
        this.dataLength = bArr[2];
        if (b == 16) {
            this.deviceType = bArr[3];
            byte b2 = bArr[4];
            this.cmdId = b2;
            this.scaleProperty = b2;
        } else if (b == 17) {
            this.scaleProperty = bArr[3];
            this.deviceType = bArr[4];
        }
        if (this.deviceType != 0) {
            BytesUtil.subBytes(bArr, 5, 2);
            this.cmdId = BytesUtil.getCmdId(this.scaleProperty);
            WeightParserReturn Parser = WeightUnitUtil.Parser(bArr[5], bArr[6], this.scaleProperty, false);
            this.weight = Parser.kgWeight;
            this.scaleWeight = Parser.scaleWeight;
            this.productId = BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 7, 4));
        } else if (b == 16) {
            this.weight = (double) (((float) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 8, 2))) / 10.0f);
        } else if (b == 17) {
            this.cmdId = BytesUtil.getCmdId(this.scaleProperty);
            WeightParserReturn Parser2 = WeightUnitUtil.Parser(bArr[5], bArr[6], this.scaleProperty, false);
            this.weight = Parser2.kgWeight;
            this.scaleWeight = Parser2.scaleWeight;
            this.productId = BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 7, 4));
        }
    }

    private void okokBroadcastParser(byte[] bArr, String str) {
        this.mac = str;
        this.version = bArr[1];
        this.dataLength = bArr[2];
        this.productId = BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 3, 4));
        if (bArr[7] == 0) {
            this.deviceType = 0;
        } else {
            this.deviceType = 2;
        }
        byte b = bArr[8];
        this.scaleProperty = b;
        byte cmdId = BytesUtil.getCmdId(b);
        this.cmdId = cmdId;
        if (cmdId > 0) {
            this.measureSeqNo = bArr[9] & DataType.EXTEND;
            WeightParserReturn Parser = WeightUnitUtil.Parser(bArr[10], bArr[11], this.scaleProperty, false);
            this.weight = Parser.kgWeight;
            this.scaleWeight = Parser.scaleWeight;
            this.r1 = ((float) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 12, 2))) / 10.0f;
            return;
        }
        this.measureSeqNo = 0;
        this.weight = 0.0d;
        this.scaleWeight = "";
        this.r1 = 0.0f;
    }

    private void okokCloudParser(byte[] bArr, String str) {
        this.mac = str;
        this.deviceType = 1;
        this.version = bArr[2];
        this.scaleProperty = bArr[3];
        this.cmdId = 0;
        byte[] subBytes = BytesUtil.subBytes(bArr, 6, 4);
        if (subBytes[0] == -6 && subBytes[1] == -5 && subBytes[2] == -4 && subBytes[3] == -3) {
            this.productId = 997264800;
            this.scaleProperty = 4;
        } else {
            int bytesToInt = BytesUtil.bytesToInt(subBytes);
            this.productId = bytesToInt;
            if (bytesToInt == 1104000001) {
                this.scaleProperty = 4;
            }
        }
        WeightParserReturn Parser = WeightUnitUtil.Parser(bArr[5], bArr[4], this.scaleProperty, true);
        this.weight = Parser.kgWeight;
        this.scaleWeight = Parser.scaleWeight;
        this.scaleProperty = BytesUtil.changeCloudProperty2Standard(this.scaleProperty);
    }

    private void okokBroadcasetV2Parser(byte[] bArr, String str) {
        this.mac = str;
        this.version = 1;
        this.dataLength = 8;
        byte b = bArr[8];
        this.scaleProperty = b;
        this.cmdId = BytesUtil.getCmdId(b);
        this.productId = BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 6, 2));
        if (this.cmdId == 0) {
            this.measureSeqNo = 0;
            this.weight = 0.0d;
            this.scaleWeight = "";
            this.r1 = 0.0f;
        } else {
            this.measureSeqNo = bArr[1] & DataType.EXTEND;
            WeightParserReturn Parser = WeightUnitUtil.Parser(bArr[2], bArr[3], this.scaleProperty, false);
            this.weight = Parser.kgWeight;
            this.scaleWeight = Parser.scaleWeight;
            this.r1 = ((float) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr, 4, 2))) / 10.0f;
        }
        if (BytesUtil.getDeviceTpe4BV2(this.scaleProperty) == 0) {
            this.deviceType = 0;
        } else {
            this.deviceType = 2;
        }
    }

    public chipseaBroadcastFrame(byte[] bArr, String str) throws FrameFormatIllegalException {
        if (bArr == null) {
            throw new FrameFormatIllegalException("帧格式错误 -- 帧为空");
        } else if (bArr[0] == -54) {
            if (bArr[1] == 32) {
                okokBroadcastParser(bArr, str);
            } else {
                okokParser(bArr, str);
            }
        } else if (bArr[0] == -1) {
            okokCloudParser(bArr, str);
        } else if (bArr[0] == -64) {
            okokBroadcasetV2Parser(bArr, str);
        } else {
            throw new FrameFormatIllegalException("帧格式错误 -- 帧头错误");
        }
    }
}
