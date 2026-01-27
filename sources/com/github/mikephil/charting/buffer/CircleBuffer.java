package com.github.mikephil.charting.buffer;

import com.github.mikephil.charting.data.Entry;
import java.util.List;

/* loaded from: classes.dex */
public class CircleBuffer extends AbstractBuffer<Entry> {
    public CircleBuffer(int i) {
        super(i);
    }

    protected void addCircle(float f, float f2) {
        float[] fArr = this.buffer;
        int i = this.index;
        this.index = i + 1;
        fArr[i] = f;
        float[] fArr2 = this.buffer;
        int i2 = this.index;
        this.index = i2 + 1;
        fArr2[i2] = f2;
    }

    @Override // com.github.mikephil.charting.buffer.AbstractBuffer
    public void feed(List<Entry> list) {
        int ceil = (int) Math.ceil((double) ((((float) (this.mTo - this.mFrom)) * this.phaseX) + ((float) this.mFrom)));
        for (int i = this.mFrom; i < ceil; i++) {
            Entry entry = list.get(i);
            addCircle((float) entry.getXIndex(), entry.getVal() * this.phaseY);
        }
        reset();
    }
}
