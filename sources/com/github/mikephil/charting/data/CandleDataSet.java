package com.github.mikephil.charting.data;

import android.graphics.Paint;
import com.github.mikephil.charting.utils.Utils;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class CandleDataSet extends LineScatterCandleRadarDataSet<CandleEntry> {
    private float mShadowWidth = 3.0f;
    private float mBodySpace = 0.1f;
    private boolean mShadowColorSameAsCandle = false;
    protected Paint.Style mIncreasingPaintStyle = Paint.Style.FILL;
    protected Paint.Style mDecreasingPaintStyle = Paint.Style.STROKE;
    protected int mIncreasingColor = -1;
    protected int mDecreasingColor = -1;
    protected int mShadowColor = -1;

    public CandleDataSet(List<CandleEntry> list, String str) {
        super(list, str);
    }

    @Override // com.github.mikephil.charting.data.DataSet
    public DataSet<CandleEntry> copy() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < this.mYVals.size(); i++) {
            arrayList.add(((CandleEntry) this.mYVals.get(i)).copy());
        }
        CandleDataSet candleDataSet = new CandleDataSet(arrayList, getLabel());
        candleDataSet.mColors = this.mColors;
        candleDataSet.mShadowWidth = this.mShadowWidth;
        candleDataSet.mBodySpace = this.mBodySpace;
        candleDataSet.mHighLightColor = this.mHighLightColor;
        candleDataSet.mIncreasingPaintStyle = this.mIncreasingPaintStyle;
        candleDataSet.mDecreasingPaintStyle = this.mDecreasingPaintStyle;
        candleDataSet.mShadowColor = this.mShadowColor;
        return candleDataSet;
    }

    /* access modifiers changed from: protected */
    @Override // com.github.mikephil.charting.data.DataSet
    public void calcMinMax(int i, int i2) {
        if (this.mYVals.size() != 0) {
            List list = this.mYVals;
            if (i2 == 0 || i2 >= this.mYVals.size()) {
                i2 = this.mYVals.size() - 1;
            }
            this.mLastStart = i;
            this.mLastEnd = i2;
            this.mYMin = Float.MAX_VALUE;
            this.mYMax = -3.4028235E38f;
            while (i <= i2) {
                CandleEntry candleEntry = (CandleEntry) list.get(i);
                if (candleEntry.getLow() < this.mYMin) {
                    this.mYMin = candleEntry.getLow();
                }
                if (candleEntry.getHigh() > this.mYMax) {
                    this.mYMax = candleEntry.getHigh();
                }
                i++;
            }
        }
    }

    public void setBodySpace(float f) {
        if (f < 0.0f) {
            f = 0.0f;
        }
        if (f > 0.45f) {
            f = 0.45f;
        }
        this.mBodySpace = f;
    }

    public float getBodySpace() {
        return this.mBodySpace;
    }

    public void setShadowWidth(float f) {
        this.mShadowWidth = Utils.convertDpToPixel(f);
    }

    public float getShadowWidth() {
        return this.mShadowWidth;
    }

    public void setDecreasingColor(int i) {
        this.mDecreasingColor = i;
    }

    public int getDecreasingColor() {
        return this.mDecreasingColor;
    }

    public void setIncreasingColor(int i) {
        this.mIncreasingColor = i;
    }

    public int getIncreasingColor() {
        return this.mIncreasingColor;
    }

    public Paint.Style getDecreasingPaintStyle() {
        return this.mDecreasingPaintStyle;
    }

    public void setDecreasingPaintStyle(Paint.Style style) {
        this.mDecreasingPaintStyle = style;
    }

    public Paint.Style getIncreasingPaintStyle() {
        return this.mIncreasingPaintStyle;
    }

    public void setIncreasingPaintStyle(Paint.Style style) {
        this.mIncreasingPaintStyle = style;
    }

    public int getShadowColor() {
        return this.mShadowColor;
    }

    public void setShadowColor(int i) {
        this.mShadowColor = i;
    }

    public boolean getShadowColorSameAsCandle() {
        return this.mShadowColorSameAsCandle;
    }

    public void setShadowColorSameAsCandle(boolean z) {
        this.mShadowColorSameAsCandle = z;
    }
}
