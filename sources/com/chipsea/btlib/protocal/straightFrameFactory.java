package com.chipsea.btlib.protocal;

import com.chipsea.btlib.util.CsBtUtil_v11;

/* loaded from: classes.dex */
public class straightFrameFactory {
    private static iStraightFrame instance;

    private straightFrameFactory() {
    }

    /* access modifiers changed from: package-private */
    /* renamed from: com.chipsea.btlib.protocal.straightFrameFactory$1  reason: invalid class name */
    /* loaded from: classes.dex */
    public static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type;

        static {
            int[] iArr = new int[CsBtUtil_v11.Protocal_Type.values().length];
            $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type = iArr;
            try {
                iArr[CsBtUtil_v11.Protocal_Type.OKOK.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type[CsBtUtil_v11.Protocal_Type.JD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type[CsBtUtil_v11.Protocal_Type.OKOKCloud.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type[CsBtUtil_v11.Protocal_Type.ALIBABA.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type[CsBtUtil_v11.Protocal_Type.LEXIN.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    public static iStraightFrame getInstance(CsBtUtil_v11.Protocal_Type protocal_Type) {
        int i = AnonymousClass1.$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type[protocal_Type.ordinal()];
        if (i == 1) {
            iStraightFrame istraightframe = instance;
            if (istraightframe == null) {
                instance = new chipseaStraightFrame();
            } else if (!(istraightframe instanceof chipseaStraightFrame)) {
                instance = new chipseaStraightFrame();
            }
        } else if (i == 2) {
            iStraightFrame istraightframe2 = instance;
            if (istraightframe2 == null) {
                instance = new jdStraightFrame();
            } else if (!(istraightframe2 instanceof jdStraightFrame)) {
                instance = new jdStraightFrame();
            }
        } else if (i == 3) {
            iStraightFrame istraightframe3 = instance;
            if (istraightframe3 == null) {
                instance = new okCloudStraightFrame();
            } else if (!(istraightframe3 instanceof okCloudStraightFrame)) {
                instance = new okCloudStraightFrame();
            }
        } else if (i == 4) {
            iStraightFrame istraightframe4 = instance;
            if (istraightframe4 == null) {
                instance = new aliStraightFrame();
            } else if (!(istraightframe4 instanceof aliStraightFrame)) {
                instance = new aliStraightFrame();
            }
        } else if (i == 5) {
            iStraightFrame istraightframe5 = instance;
            if (istraightframe5 == null) {
                instance = new lxStraightFrame();
            } else if (!(istraightframe5 instanceof lxStraightFrame)) {
                instance = new lxStraightFrame();
            }
        }
        return instance;
    }
}
