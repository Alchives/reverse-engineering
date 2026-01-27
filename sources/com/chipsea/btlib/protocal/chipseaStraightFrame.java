package com.chipsea.btlib.protocal;

import com.chipsea.btlib.model.WeightParserReturn;
import com.chipsea.btlib.model.device.CsFatConfirm;
import com.chipsea.btlib.model.device.CsFatScale;
import com.chipsea.btlib.model.exception.FrameFormatIllegalException;
import com.chipsea.btlib.util.BytesUtil;
import com.chipsea.btlib.util.WeightUnitUtil;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;

/* loaded from: classes.dex */
public class chipseaStraightFrame implements iStraightFrame {
    private CsFatScale fatScale = null;
    private CsFatConfirm fatConfirm = null;
    private HashMap<Byte, byte[]> lstBuffer = new HashMap<>();
    private HashMap<Byte, byte[]> lstHistoryBuffer = new HashMap<>();
    private ArrayList<Byte> lstRoleBuffer = new ArrayList<>();

    private byte[] splitPackInfo(byte b) {
        return new byte[]{(byte) (((byte) (b << 4)) >> 4), (byte) (b >> 4)};
    }

    private byte[] ConverList2ByteArray(ArrayList<Byte> arrayList) {
        int size = arrayList.size();
        byte[] bArr = new byte[size];
        for (int i = 0; i < size; i++) {
            bArr[i] = arrayList.get(i).byteValue();
        }
        return bArr;
    }

    private byte[] concat(byte[] bArr, byte[] bArr2) {
        byte[] bArr3 = new byte[bArr.length + bArr2.length];
        System.arraycopy(bArr, 0, bArr3, 0, bArr.length);
        System.arraycopy(bArr2, 0, bArr3, bArr.length, bArr2.length);
        return bArr3;
    }

    private byte[] ConvertMap2ByteArray(boolean z) {
        int i = 0;
        byte[] bArr = new byte[0];
        if (z) {
            while (i < this.lstHistoryBuffer.size()) {
                i++;
                bArr = concat(bArr, this.lstHistoryBuffer.get(Byte.valueOf((byte) i)));
            }
        } else {
            while (i < this.lstBuffer.size()) {
                i++;
                bArr = concat(bArr, this.lstBuffer.get(Byte.valueOf((byte) i)));
            }
        }
        return bArr;
    }

    @Override // com.chipsea.btlib.protocal.iStraightFrame
    public enumProcessResult process(byte[] bArr, String str, int i) throws FrameFormatIllegalException {
        byte[] bArr2;
        byte b;
        enumProcessResult enumprocessresult = enumProcessResult.Wait_Scale_Data;
        if (bArr == null) {
            throw new FrameFormatIllegalException("帧格式错误 -- 帧为空");
        } else if (bArr[0] == -54) {
            byte b2 = bArr[1];
            byte b3 = bArr[2];
            if (b2 == 16) {
                byte b4 = bArr[4];
                BytesUtil.subBytes(bArr, 5, 2);
                byte[] subBytes = BytesUtil.subBytes(bArr, 7, 2);
                byte[] subBytes2 = BytesUtil.subBytes(bArr, 9, 2);
                byte[] subBytes3 = BytesUtil.subBytes(bArr, 11, 2);
                byte[] subBytes4 = BytesUtil.subBytes(bArr, 13, 2);
                byte[] subBytes5 = BytesUtil.subBytes(bArr, 15, 2);
                byte[] subBytes6 = BytesUtil.subBytes(bArr, 17, 1);
                CsFatScale csFatScale = new CsFatScale();
                this.fatScale = csFatScale;
                csFatScale.setHistoryData(false);
                byte cmdId = BytesUtil.getCmdId(b4);
                this.fatScale.setLockFlag(cmdId);
                WeightParserReturn Parser = WeightUnitUtil.Parser(bArr[5], bArr[6], b4, false);
                this.fatScale.setWeight(Parser.kgWeight * 10.0d);
                this.fatScale.setScaleWeight(Parser.scaleWeight);
                this.fatScale.setScaleProperty(b4);
                if (cmdId > 0) {
                    this.fatScale.setAxunge((double) BytesUtil.bytesToInt(subBytes));
                    this.fatScale.setWater((double) BytesUtil.bytesToInt(subBytes2));
                    this.fatScale.setMuscle((double) BytesUtil.bytesToInt(subBytes3));
                    this.fatScale.setBmr((double) BytesUtil.bytesToInt(subBytes4));
                    this.fatScale.setVisceral_fat((double) BytesUtil.bytesToInt(subBytes5));
                    this.fatScale.setBone((double) BytesUtil.bytesToInt(subBytes6));
                }
                return enumProcessResult.Received_Scale_Data;
            } else if (b2 != 17) {
                return enumprocessresult;
            } else {
                byte b5 = bArr[3];
                if (b5 == 0 || b5 == 1) {
                    byte[] subBytes7 = BytesUtil.subBytes(bArr, 5, 2);
                    CsFatScale csFatScale2 = new CsFatScale();
                    this.fatScale = csFatScale2;
                    csFatScale2.setHistoryData(false);
                    this.fatScale.setLockFlag(b5);
                    this.fatScale.setScaleProperty(bArr[11]);
                    WeightParserReturn Parser2 = WeightUnitUtil.Parser(subBytes7[0], subBytes7[1], this.fatScale.getScaleProperty(), false);
                    this.fatScale.setWeight(Parser2.kgWeight * 10.0d);
                    this.fatScale.setScaleWeight(Parser2.scaleWeight);
                    return enumProcessResult.Received_Scale_Data;
                }
                switch (b5) {
                    case 18:
                    case 19:
                        if (!packageProcess(bArr)) {
                            return enumProcessResult.Wait_Scale_Data;
                        }
                        if (b5 == 18) {
                            bArr2 = ConvertMap2ByteArray(false);
                        } else {
                            bArr2 = ConvertMap2ByteArray(true);
                        }
                        CsFatScale csFatScale3 = new CsFatScale();
                        this.fatScale = csFatScale3;
                        if (b5 == 18) {
                            csFatScale3.setHistoryData(false);
                            b = b5;
                        } else {
                            b = b5;
                            this.fatScale.setWeighingDate(new Date(((long) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 0, 4))) * 1000));
                            this.fatScale.setHistoryData(true);
                        }
                        byte b6 = bArr2[4];
                        this.fatScale.setRoleId(BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 6, 4)));
                        byte[] subBytes8 = BytesUtil.subBytes(bArr2, 10, 2);
                        this.fatScale.setScaleProperty(b6);
                        WeightParserReturn Parser3 = WeightUnitUtil.Parser(subBytes8[0], subBytes8[1], b6, false);
                        this.fatScale.setWeight(Parser3.kgWeight * 10.0d);
                        this.fatScale.setScaleWeight(Parser3.scaleWeight);
                        this.fatScale.setAxunge((double) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 12, 2)));
                        this.fatScale.setWater((double) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 14, 2)));
                        this.fatScale.setMuscle((double) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 16, 2)));
                        this.fatScale.setBmr((double) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 18, 2)));
                        this.fatScale.setVisceral_fat((double) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 20, 2)));
                        this.fatScale.setBone((double) BytesUtil.bytesToInt(BytesUtil.subBytes(bArr2, 22, 1)));
                        double muscle = (this.fatScale.getMuscle() / this.fatScale.getWeight()) * 100.0d;
                        if (muscle >= 50.0d) {
                            muscle = this.fatScale.getMuscle();
                            if (muscle >= 50.0d) {
                                muscle = 50.0d;
                            }
                        }
                        this.fatScale.setMuscle((double) ((int) (muscle * 10.0d)));
                        this.fatScale.setLockFlag((byte) 1);
                        if (b == 18) {
                            this.lstBuffer.clear();
                            this.lstBuffer = null;
                        } else {
                            this.lstHistoryBuffer.clear();
                            this.lstHistoryBuffer = null;
                        }
                        return enumProcessResult.Received_Scale_Data;
                    case 20:
                        byte[] splitPackInfo = splitPackInfo(bArr[4]);
                        int i2 = b3 - 2;
                        if (this.lstRoleBuffer == null) {
                            this.lstRoleBuffer = new ArrayList<>();
                        }
                        for (int i3 = 0; i3 < i2; i3++) {
                            this.lstRoleBuffer.add(Byte.valueOf(bArr[i3 + 5]));
                        }
                        if (splitPackInfo[0] != splitPackInfo[1]) {
                            return enumProcessResult.Wait_Scale_Data;
                        }
                        byte[] ConverList2ByteArray = ConverList2ByteArray(this.lstRoleBuffer);
                        this.fatConfirm = new CsFatConfirm();
                        byte[] subBytes9 = BytesUtil.subBytes(ConverList2ByteArray, 0, 2);
                        byte b7 = ConverList2ByteArray[2];
                        WeightParserReturn Parser4 = WeightUnitUtil.Parser(subBytes9[0], subBytes9[1], b7, false);
                        this.fatConfirm.setScaleProperty(b7);
                        this.fatConfirm.setWeight(Parser4.kgWeight * 10.0d);
                        this.fatConfirm.setScaleWeight(Parser4.scaleWeight);
                        ArrayList<Integer> arrayList = new ArrayList<>();
                        for (int i4 = 3; i4 < ConverList2ByteArray.length; i4 += 4) {
                            arrayList.add(Integer.valueOf(BytesUtil.bytesToInt(BytesUtil.subBytes(ConverList2ByteArray, i4, 4))));
                        }
                        this.fatConfirm.setMatchedRoleList(arrayList);
                        this.lstRoleBuffer.clear();
                        this.lstRoleBuffer = null;
                        return enumProcessResult.Match_User_Msg;
                    default:
                        return enumprocessresult;
                }
            }
        } else {
            throw new FrameFormatIllegalException("帧格式错误 -- 不是正确的帧头");
        }
    }

    public CsFatConfirm getFatConfirm() {
        return this.fatConfirm;
    }

    @Override // com.chipsea.btlib.protocal.iStraightFrame
    public CsFatScale getFatScale() {
        return this.fatScale;
    }

    private boolean packageProcess(byte[] bArr) {
        byte b = bArr[2];
        byte b2 = bArr[3];
        int i = b - 2;
        byte[] splitPackInfo = splitPackInfo(bArr[4]);
        byte[] bArr2 = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            bArr2[i2] = bArr[i2 + 5];
        }
        if (b2 == 18) {
            if (splitPackInfo[1] == 1) {
                HashMap<Byte, byte[]> hashMap = this.lstBuffer;
                if (hashMap != null) {
                    hashMap.clear();
                } else {
                    this.lstBuffer = new HashMap<>();
                }
            }
            if (this.lstBuffer.containsKey(Byte.valueOf(splitPackInfo[1]))) {
                this.lstBuffer.remove(Byte.valueOf(splitPackInfo[1]));
            }
            this.lstBuffer.put(Byte.valueOf(splitPackInfo[1]), bArr2);
            if (splitPackInfo[0] != splitPackInfo[1]) {
                return false;
            }
            if (this.lstBuffer.size() != splitPackInfo[0]) {
                this.lstBuffer.clear();
                return false;
            }
        } else {
            if (splitPackInfo[1] == 1) {
                HashMap<Byte, byte[]> hashMap2 = this.lstHistoryBuffer;
                if (hashMap2 != null) {
                    hashMap2.clear();
                } else {
                    this.lstHistoryBuffer = new HashMap<>();
                }
            }
            if (this.lstHistoryBuffer.containsKey(Byte.valueOf(splitPackInfo[1]))) {
                this.lstHistoryBuffer.remove(Byte.valueOf(splitPackInfo[1]));
            }
            this.lstHistoryBuffer.put(Byte.valueOf(splitPackInfo[1]), bArr2);
            if (splitPackInfo[0] != splitPackInfo[1]) {
                return false;
            }
            if (this.lstHistoryBuffer.size() != splitPackInfo[0]) {
                this.lstHistoryBuffer.clear();
                return false;
            }
        }
        return true;
    }
}
