package com.github.mikephil.charting.buffer;

import com.github.mikephil.charting.data.BarEntry;
import java.util.List;

/* loaded from: classes.dex */
public class HorizontalBarBuffer extends BarBuffer {
    public HorizontalBarBuffer(int i, float f, int i2, boolean z) {
        super(i, f, i2, z);
    }

    @Override // com.github.mikephil.charting.buffer.BarBuffer, com.github.mikephil.charting.buffer.AbstractBuffer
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
                addBar(f2, f13, val, f12);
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
                    addBar(f7 * this.phaseY, f19, f15 * this.phaseY, f18);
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
