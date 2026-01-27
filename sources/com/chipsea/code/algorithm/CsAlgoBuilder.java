package com.chipsea.code.algorithm;

import com.chipsea.mode.RoleDataInfo;
import java.math.BigDecimal;
import java.util.Date;

/* loaded from: classes.dex */
public class CsAlgoBuilder {
    private int Age;
    private float H;
    private byte Sex;
    private float Wt;
    private float Z;

    public static float calFM(float f, float f2) {
        return (f2 * f) / 100.0f;
    }

    public static float calPM(float f, byte b, float f2, float f3) {
        return ((100.0f - f2) - f3) - (((b == 1 ? 3.0f : 2.5f) / f) * 100.0f);
    }

    private float calResistance(long j, float f, float f2) {
        float f3;
        if (f == 0.0f || f2 == 0.0f || f == f2 || j > 30) {
            return f;
        }
        float f4 = f - f2;
        if ((f4 <= 24.0f && f4 > 0.0f) || (f4 < 0.0f && f4 >= -24.0f)) {
            f3 = f4 / 16.0f;
        } else if ((f4 > 24.0f && f4 <= 32.0f) || (f4 < -24.0f && f4 >= -32.0f)) {
            f3 = f4 / 4.0f;
        } else if ((f4 <= 32.0f || f4 > 64.0f) && (f4 >= -32.0f || f4 < -64.0f)) {
            return ((f4 <= 64.0f || f4 > 89.0f) && (f4 >= -64.0f || f4 < -89.0f)) ? f : (f2 + (f * 3.0f)) / 4.0f;
        } else {
            f3 = f4 / 2.0f;
        }
        return f2 + f3;
    }

    public static float calSLM(float f, float f2) {
        return (f2 * f) / 100.0f;
    }

    public static float calScore(float f, float f2, byte b, int i, float f3, float f4, float f5) {
        float f6;
        float f7;
        float f8;
        float f9;
        float f10 = 0.0f;
        if (i <= 17) {
            return 0.0f;
        }
        float f11 = 100.0f;
        float f12 = (f2 / (f * f)) * 100.0f * 100.0f;
        float f13 = (((f12 * f12) * -5.686f) + (f12 * 241.7f)) - 2470.0f;
        float f14 = 55.0f;
        if (f13 < 55.0f) {
            f13 = 55.0f;
        }
        if (f13 > 96.0f) {
            f13 = 96.0f;
        }
        float f15 = f3 + (((float) i) * 0.03f);
        if (b == 1) {
            float f16 = f15 * f15;
            float f17 = f16 * f15;
            f7 = ((((f17 * f15) * 1.085E-4f) - (f17 * 0.003181f)) - (f16 * 0.2952f)) + (f15 * 10.85f) + 0.4248f;
            f6 = 0.77f;
        } else {
            float f18 = f15 * f15;
            float f19 = f18 * f15;
            f7 = (((((f19 * f15) * 2.469E-4f) - (f19 * 0.02788f)) + (f18 * 0.9597f)) - (f15 * 10.02f)) + 80.42f;
            f6 = 0.735f;
        }
        float f20 = f2 * f6;
        if (((double) f7) >= 55.0d) {
            f14 = f7;
        }
        float f21 = (f4 + 90.0f) - f20;
        if (f21 <= 100.0f) {
            f11 = f21;
        }
        float f22 = -50.0f;
        if (((double) f5) >= 15.0d) {
            f8 = -50.0f;
        } else {
            float f23 = f5 * f5;
            float f24 = f23 * f5;
            float f25 = f24 * f5;
            f8 = (((((f25 * f5) * 0.007212f) - (f25 * 0.2825f)) + (f24 * 3.912f)) - (f23 * 22.27f)) + (30.38f * f5) + 89.35f;
        }
        if (f8 >= -50.0f) {
            f22 = f8;
        }
        if (f5 == 0.0f) {
            f9 = 0.48f;
        } else {
            f9 = 0.4f;
            f10 = 0.08f;
        }
        int i2 = (int) ((f9 * f13) + (0.4f * f14) + (0.1f * f11) + (f10 * f22));
        if (i2 < 45) {
            i2 = 45;
        }
        if (i2 > 100) {
            i2 = 100;
        }
        return (float) i2;
    }

    private static float getBW(byte b, float f) {
        float f2;
        float f3;
        if (b == 1) {
            f2 = f - 80.0f;
            f3 = 0.7f;
        } else {
            f2 = f - 70.0f;
            f3 = 0.6f;
        }
        return f2 * f3;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:102:0x0105, code lost:
        if (r10 == 1) goto L_0x00ea;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:14:0x002a, code lost:
        if (r9 < 27.0f) goto L_0x0085;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:25:0x0045, code lost:
        if (r9 < 28.0f) goto L_0x0085;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:35:0x0062, code lost:
        if (r9 < 30.0f) goto L_0x0085;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:48:0x0083, code lost:
        if (r9 < 40.0f) goto L_0x0085;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:49:0x0085, code lost:
        r9 = 2;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:61:0x00a3, code lost:
        if (r9 < 41.0f) goto L_0x0085;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:71:0x00be, code lost:
        if (r9 < 42.0f) goto L_0x0085;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:93:0x00ef, code lost:
        if (r10 == 1) goto L_0x00f4;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:96:0x00f6, code lost:
        if (r10 == 1) goto L_0x00f4;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:97:0x00f9, code lost:
        r5 = 3;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:99:0x00fe, code lost:
        if (r10 == 1) goto L_0x00ea;
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private static float getShape(float r9, float r10, byte r11, int r12) {
        /*
        // Method dump skipped, instructions count: 266
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.algorithm.CsAlgoBuilder.getShape(float, float, byte, int):float");
    }

    public CsAlgoBuilder(float f, float f2, byte b, int i, float f3) {
        this.H = f;
        this.Wt = f2;
        this.Sex = b;
        this.Age = i;
        this.Z = f3;
    }

    public CsAlgoBuilder(float f, byte b, int i, float f2, float f3, Date date, float f4, Date date2) {
        this.H = f;
        this.Wt = f2;
        this.Sex = b;
        this.Age = i;
        this.Z = calResistance(((date.getTime() - date2.getTime()) / 1000) / 60, f3, f4);
    }

    public float getZ() {
        return this.Z;
    }

    public float getH() {
        return this.H;
    }

    public byte getSex() {
        return this.Sex;
    }

    public int getAge() {
        return this.Age;
    }

    public float getBMI() {
        float f = this.Wt;
        float f2 = this.H;
        return (f / (f2 * f2)) * 100.0f * 100.0f;
    }

    public float getFM() {
        return (getBFR() * this.Wt) / 100.0f;
    }

    public static int calBodyAge(float f, float f2, byte b, int i, float f3) {
        int round = (int) Math.round(((double) ((f * -0.2387f) + (f2 * 0.2258f))) + (((double) i) * 0.3452d) + (((double) f3) * 1.2675d) + 9.5081d);
        if (round < 18) {
            return 18;
        }
        if (round > 80) {
            return 80;
        }
        return round;
    }

    private float getBFR_Raw() {
        float f;
        float f2;
        float f3;
        if (this.Sex == 1) {
            f = this.Wt;
            f2 = (this.H * -0.3315f) + (0.6216f * f) + (((float) this.Age) * 1.0f * 0.0183f) + (this.Z * 0.0085f);
            f3 = 22.554f;
        } else {
            f = this.Wt;
            f2 = (this.H * -0.3332f) + (0.7509f * f) + (((float) this.Age) * 1.0f * 0.0196f) + (this.Z * 0.0072f);
            f3 = 22.7193f;
        }
        return ((f2 + f3) / f) * 100.0f;
    }

    public float getBFR() {
        float bFR_Raw = getBFR_Raw();
        if (bFR_Raw < 5.0f) {
            bFR_Raw = 5.0f;
        }
        if (bFR_Raw > 45.0f) {
            bFR_Raw = 45.0f;
        }
        return new BigDecimal((double) bFR_Raw).setScale(2, 4).floatValue();
    }

    public float getVFR() {
        float f;
        float f2;
        int i = this.Age;
        if (i <= 17) {
            return 0.0f;
        }
        if (this.Sex == 1) {
            f = (this.H * -0.2675f) + (this.Wt * 0.42f) + (((float) i) * 1.0f * 0.1462f) + (this.Z * 0.0123f);
            f2 = 13.9871f;
        } else {
            f = (this.H * -0.1651f) + (this.Wt * 0.2628f) + (((float) i) * 1.0f * 0.0649f) + (this.Z * 0.0024f);
            f2 = 12.3445f;
        }
        float f3 = f + f2;
        float f4 = (float) ((int) f3);
        if (f3 - f4 >= 0.5f) {
            f4 += 0.5f;
        }
        if (f4 < 1.0f) {
            return 1.0f;
        }
        if (f4 > 59.0f) {
            return 59.0f;
        }
        return f4;
    }

    public float getTF() {
        if (this.Age > 17) {
            return (getTFR() * this.Wt) / 100.0f;
        }
        return 0.0f;
    }

    public float getTFR() {
        float f;
        float f2;
        float f3;
        int i = this.Age;
        if (i <= 17) {
            return 0.0f;
        }
        if (this.Sex == 1) {
            f = this.Wt;
            f2 = (((this.H * 0.0939f) + (0.3758f * f)) - ((((float) i) * 1.0f) * 0.0032f)) - (this.Z * 0.006925f);
            f3 = 0.097f;
        } else {
            f = this.Wt;
            f2 = (((this.H * 0.0877f) + (0.2973f * f)) + ((((float) i) * 1.0f) * 0.0128f)) - (this.Z * 0.00603f);
            f3 = 0.5175f;
        }
        float f4 = ((f2 + f3) / f) * 100.0f;
        if (f4 < 20.0f) {
            f4 = 20.0f;
        }
        if (f4 > 85.0f) {
            f4 = 85.0f;
        }
        return new BigDecimal((double) f4).setScale(2, 4).floatValue();
    }

    private float getSLM_Raw() {
        float f;
        float f2;
        float bFR_Raw = getBFR_Raw();
        if (bFR_Raw > 45.0f) {
            float f3 = this.Wt;
            return (f3 - (0.05f * f3)) - 4.0f;
        } else if (bFR_Raw < 5.0f) {
            float f4 = this.Wt;
            return (f4 - (0.05f * f4)) - 1.0f;
        } else {
            if (this.Sex == 1) {
                f = (((this.H * 0.2867f) + (this.Wt * 0.3894f)) - ((((float) this.Age) * 1.0f) * 0.0408f)) - (this.Z * 0.01235f);
                f2 = 15.7665f;
            } else {
                f = (((this.H * 0.3186f) + (this.Wt * 0.1934f)) - ((((float) this.Age) * 1.0f) * 0.0206f)) - (this.Z * 0.0132f);
                f2 = 16.4556f;
            }
            float f5 = f - f2;
            if (f5 < 20.0f) {
                f5 = 20.0f;
            }
            if (f5 > 70.0f) {
                return 70.0f;
            }
            return f5;
        }
    }

    public float getSMM() {
        float f = (((((this.H * 0.2573f) + (this.Wt * 0.1745f)) - (((float) this.Age) * 0.0161f)) + (((float) this.Sex) * 2.4269f)) - (this.Z * 0.017f)) - 20.2165f;
        if (f < 20.0f) {
            f = 20.0f;
        }
        if (f > 70.0f) {
            return 70.0f;
        }
        return f;
    }

    public float getSLM() {
        return new BigDecimal((double) getSMM()).setScale(2, 4).floatValue();
    }

    public float getSLMPercent(float f) {
        float f2;
        if (f == 0.0f) {
            f = getSLM();
            f2 = this.Wt;
        } else {
            f2 = this.Wt;
        }
        return new BigDecimal((double) ((f / f2) * 100.0f)).setScale(2, 4).floatValue();
    }

    public float getMSW() {
        float fm = (this.Wt - getFM()) - getSLM_Raw();
        if (fm < 1.0f) {
            return 1.0f;
        }
        if (fm > 4.0f) {
            return 4.0f;
        }
        return fm;
    }

    public float getBMR() {
        float f;
        float f2;
        if (this.Sex == 1) {
            f = ((this.Wt * 13.7f) + (this.H * 5.0f)) - (((float) this.Age) * 6.8f);
            f2 = 66.0f;
        } else {
            f = ((this.Wt * 9.6f) + (this.H * 1.8f)) - (((float) this.Age) * 4.7f);
            f2 = 655.0f;
        }
        return new BigDecimal((double) (f + f2)).setScale(1, 4).floatValue();
    }

    public static float getBMR(String str, float f, int i, int i2) {
        float f2;
        float f3;
        if (str.equals("男")) {
            f2 = ((f * 13.7f) + (((float) i) * 5.0f)) - (((float) i2) * 6.8f);
            f3 = 66.0f;
        } else {
            f2 = ((f * 9.6f) + (((float) i) * 1.8f)) - (((float) i2) * 4.7f);
            f3 = 655.0f;
        }
        return new BigDecimal((double) (f2 + f3)).setScale(1, 4).floatValue();
    }

    public int getBodyAge() {
        float f;
        float f2;
        int i = this.Age;
        if (i <= 17) {
            return 0;
        }
        if (this.Sex == 1) {
            f = (this.H * -0.7471f) + (this.Wt * 0.9161f) + (((float) i) * 1.0f * 0.4184f) + (this.Z * 0.0517f);
            f2 = 54.2267f;
        } else {
            f = (this.H * -1.1165f) + (this.Wt * 1.5784f) + (((float) i) * 1.0f * 0.4615f) + (this.Z * 0.0415f);
            f2 = 83.2548f;
        }
        int i2 = (int) (f + f2);
        if (i2 < 18) {
            i2 = 18;
        }
        if (i2 > 80) {
            return 80;
        }
        return i2;
    }

    public float getBW() {
        return getBW(this.Sex, this.H);
    }

    public float getWC() {
        return getBW() - this.Wt;
    }

    public float getBM() {
        float f;
        float f2;
        if (this.Sex == 1) {
            f2 = this.Wt;
            f = 0.77f;
        } else {
            f2 = this.Wt;
            f = 0.735f;
        }
        return f2 * f;
    }

    public float getMC() {
        return getBM() - getSLM_Raw();
    }

    public float getFC() {
        float f;
        float f2;
        float bw = getBW();
        float mc = getMC();
        float wc = getWC();
        float f3 = this.Wt;
        if (f3 < bw) {
            return wc - mc;
        }
        if (this.Sex == 1) {
            f = ((f3 + mc) * 0.15f) - getFM();
            f2 = 0.85f;
        } else {
            f = ((f3 + mc) * 0.2f) - getFM();
            f2 = 0.8f;
        }
        return f / f2;
    }

    public float getOD() {
        float bw = getBW();
        return ((this.Wt - bw) / bw) * 100.0f;
    }

    public float getPM() {
        if (this.Age > 17) {
            return getSLM_Raw() - getTF();
        }
        return 0.0f;
    }

    public float getPMPercent() {
        return new BigDecimal((double) ((getPM() / this.Wt) * 100.0f)).setScale(1, 4).floatValue();
    }

    public float getLBM() {
        return this.Wt - getFM();
    }

    public float getShape() {
        return getShape(getBFR(), getBMI(), this.Sex, this.Age);
    }

    public static float calOD(RoleDataInfo roleDataInfo, float f, float f2, byte b, int i) {
        float f3;
        if (roleDataInfo.getBw() > 0.0f) {
            f3 = roleDataInfo.getBw();
        } else {
            f3 = getBW(b, f);
        }
        return ((f2 - f3) / f3) * 100.0f;
    }

    public static float calLBM(float f, float f2) {
        return f - calFM(f, f2);
    }

    public static float calShape(float f, float f2, byte b, int i, float f3) {
        return getShape(f3, (f2 / (f * f)) * 100.0f * 100.0f, b, i);
    }

    public float getScore() {
        return calScore(this.H, this.Wt, this.Sex, this.Age, getBFR(), getSLM_Raw(), getVFR());
    }
}
