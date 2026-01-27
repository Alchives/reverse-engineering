package com.github.mikephil.charting.buffer;

import com.github.mikephil.charting.data.BarEntry;
import java.util.List;

/* loaded from: classes.dex */
public class BarBuffer extends AbstractBuffer<BarEntry> {
    protected boolean mContainsStacks;
    protected int mDataSetCount;
    protected float mGroupSpace;
    protected float mBarSpace = 0.0f;
    protected int mDataSetIndex = 0;
    protected boolean mInverted = false;

    public BarBuffer(int i, float f, int i2, boolean z) {
        super(i);
        this.mGroupSpace = 0.0f;
        this.mDataSetCount = 1;
        this.mContainsStacks = false;
        this.mGroupSpace = f;
        this.mDataSetCount = i2;
        this.mContainsStacks = z;
    }

    public void setBarSpace(float f) {
        this.mBarSpace = f;
    }

    public void setDataSet(int i) {
        this.mDataSetIndex = i;
    }

    public void setInverted(boolean z) {
        this.mInverted = z;
    }

    protected void addBar(float f, float f2, float f3, float f4) {
        float[] fArr = this.buffer;
        int i = this.index;
        this.index = i + 1;
        fArr[i] = f;
        float[] fArr2 = this.buffer;
        int i2 = this.index;
        this.index = i2 + 1;
        fArr2[i2] = f2;
        float[] fArr3 = this.buffer;
        int i3 = this.index;
        this.index = i3 + 1;
        fArr3[i3] = f3;
        float[] fArr4 = this.buffer;
        int i4 = this.index;
        this.index = i4 + 1;
        fArr4[i4] = f4;
    }

    @Override // com.github.mikephil.charting.buffer.AbstractBuffer
    public void feed(List<BarEntry> list) {
        float f;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float size = ((float) list.size()) * this.phaseX;
        int i = this.mDataSetCount - 1;
        float f8 = this.mBarSpace / 2.0f;
        float f9 = this.mGroupSpace / 2.0f;
        int i2 = 0;
        while (((float) i2) < size) {
            BarEntry barEntry = list.get(i2);
            float xIndex = ((float) (barEntry.getXIndex() + (barEntry.getXIndex() * i) + this.mDataSetIndex)) + (this.mGroupSpace * ((float) barEntry.getXIndex())) + f9;
            float val = barEntry.getVal();
            float[] vals = barEntry.getVals();
            float f10 = 0.0f;
            float f11 = 0.5f;
            if (!this.mContainsStacks || vals == null) {
                f = size;
                float f12 = (xIndex - 0.5f) + f8;
                float f13 = (xIndex + 0.5f) - f8;
                if (this.mInverted) {
                    f3 = 0.0f;
                    f2 = val >= 0.0f ? val : 0.0f;
                    if (val > 0.0f) {
                        val = 0.0f;
                    }
                } else {
                    f3 = 0.0f;
                    float f14 = val >= 0.0f ? val : 0.0f;
                    if (val > 0.0f) {
                        val = 0.0f;
                    }
                    val = f14;
                    f2 = val;
                }
                if (val > f3) {
                    val *= this.phaseY;
                } else {
                    f2 *= this.phaseY;
                }
                addBar(f12, val, f13, f2);
            } else {
                float f15 = -barEntry.getNegativeSum();
                int i3 = 0;
                float f16 = 0.0f;
                while (i3 < vals.length) {
                    float f17 = vals[i3];
                    if (f17 >= f10) {
                        f4 = f17 + f16;
                        f5 = f15;
                        f15 = f16;
                        f16 = f4;
                    } else {
                        f4 = f15 + Math.abs(f17);
                        f5 = Math.abs(f17) + f15;
                    }
                    float f18 = (xIndex - f11) + f8;
                    float f19 = (xIndex + f11) - f8;
                    if (this.mInverted) {
                        f7 = f15 >= f4 ? f15 : f4;
                        if (f15 > f4) {
                            f15 = f4;
                        }
                        f6 = size;
                    } else {
                        float f20 = f15 >= f4 ? f15 : f4;
                        if (f15 > f4) {
                            f15 = f4;
                        }
                        f6 = size;
                        f7 = f15;
                        f15 = f20;
                    }
                    addBar(f18, f15 * this.phaseY, f19, f7 * this.phaseY);
                    i3++;
                    f15 = f5;
                    size = f6;
                    f10 = 0.0f;
                    f11 = 0.5f;
                }
                f = size;
            }
            i2++;
            size = f;
        }
        reset();
    }
}
