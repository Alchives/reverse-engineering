package com.github.mikephil.charting.data;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import androidx.core.view.ViewCompat;
import com.fasterxml.jackson.core.util.MinimalPrettyPrinter;
import com.github.mikephil.charting.components.YAxis;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.formatter.DefaultValueFormatter;
import com.github.mikephil.charting.formatter.ValueFormatter;
import com.github.mikephil.charting.utils.ColorTemplate;
import com.github.mikephil.charting.utils.Utils;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public abstract class DataSet<T extends Entry> {
    protected List<Integer> mColors;
    private String mLabel;
    protected transient ValueFormatter mValueFormatter;
    private Typeface mValueTypeface;
    protected List<T> mYVals;
    protected float mYMax = 0.0f;
    protected float mYMin = 0.0f;
    private float mYValueSum = 0.0f;
    protected int mLastStart = 0;
    protected int mLastEnd = 0;
    private boolean mVisible = true;
    protected boolean mDrawValues = true;
    private int mValueColor = ViewCompat.MEASURED_STATE_MASK;
    private float mValueTextSize = 17.0f;
    protected YAxis.AxisDependency mAxisDependency = YAxis.AxisDependency.LEFT;
    protected boolean mHighlightEnabled = true;

    public abstract DataSet<T> copy();

    public DataSet(List<T> list, String str) {
        this.mColors = null;
        this.mYVals = null;
        this.mLabel = "DataSet";
        this.mLabel = str;
        this.mYVals = list;
        if (list == null) {
            this.mYVals = new ArrayList();
        }
        ArrayList arrayList = new ArrayList();
        this.mColors = arrayList;
        arrayList.add(Integer.valueOf(Color.rgb(140, 234, 255)));
        calcMinMax(this.mLastStart, this.mLastEnd);
        calcYValueSum();
    }

    public void notifyDataSetChanged() {
        calcMinMax(this.mLastStart, this.mLastEnd);
        calcYValueSum();
    }

    /* access modifiers changed from: protected */
    public void calcMinMax(int i, int i2) {
        int size = this.mYVals.size();
        if (size != 0) {
            if (i2 == 0 || i2 >= size) {
                i2 = size - 1;
            }
            this.mLastStart = i;
            this.mLastEnd = i2;
            this.mYMin = Float.MAX_VALUE;
            this.mYMax = -3.4028235E38f;
            while (i <= i2) {
                T t = this.mYVals.get(i);
                if (t != null && !Float.isNaN(t.getVal())) {
                    if (t.getVal() < this.mYMin) {
                        this.mYMin = t.getVal();
                    }
                    if (t.getVal() > this.mYMax) {
                        this.mYMax = t.getVal();
                    }
                }
                i++;
            }
            if (this.mYMin == Float.MAX_VALUE) {
                this.mYMin = 0.0f;
                this.mYMax = 0.0f;
            }
        }
    }

    private void calcYValueSum() {
        this.mYValueSum = 0.0f;
        for (int i = 0; i < this.mYVals.size(); i++) {
            T t = this.mYVals.get(i);
            if (t != null) {
                this.mYValueSum += Math.abs(t.getVal());
            }
        }
    }

    public float getAverage() {
        return getYValueSum() / ((float) getValueCount());
    }

    public int getEntryCount() {
        return this.mYVals.size();
    }

    public float getYValForXIndex(int i) {
        T entryForXIndex = getEntryForXIndex(i);
        if (entryForXIndex == null || entryForXIndex.getXIndex() != i) {
            return Float.NaN;
        }
        return entryForXIndex.getVal();
    }

    public T getEntryForXIndex(int i) {
        int entryIndex = getEntryIndex(i);
        if (entryIndex > -1) {
            return this.mYVals.get(entryIndex);
        }
        return null;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:10:0x0033, code lost:
        return r1;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:6:0x001e, code lost:
        if (r1 <= 0) goto L_0x0033;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:8:0x002e, code lost:
        if (r4.mYVals.get(r1 - 1).getXIndex() != r5) goto L_0x0033;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:9:0x0030, code lost:
        r1 = r1 - 1;
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public int getEntryIndex(int r5) {
        /*
            r4 = this;
            java.util.List<T extends com.github.mikephil.charting.data.Entry> r0 = r4.mYVals
            int r0 = r0.size()
            int r0 = r0 + -1
            r1 = -1
            r2 = 0
        L_0x000a:
            if (r2 > r0) goto L_0x0048
            int r1 = r0 + r2
            int r1 = r1 / 2
            java.util.List<T extends com.github.mikephil.charting.data.Entry> r3 = r4.mYVals
            java.lang.Object r3 = r3.get(r1)
            com.github.mikephil.charting.data.Entry r3 = (com.github.mikephil.charting.data.Entry) r3
            int r3 = r3.getXIndex()
            if (r5 != r3) goto L_0x0034
        L_0x001e:
            if (r1 <= 0) goto L_0x0033
            java.util.List<T extends com.github.mikephil.charting.data.Entry> r0 = r4.mYVals
            int r2 = r1 + -1
            java.lang.Object r0 = r0.get(r2)
            com.github.mikephil.charting.data.Entry r0 = (com.github.mikephil.charting.data.Entry) r0
            int r0 = r0.getXIndex()
            if (r0 != r5) goto L_0x0033
            int r1 = r1 + -1
            goto L_0x001e
        L_0x0033:
            return r1
        L_0x0034:
            java.util.List<T extends com.github.mikephil.charting.data.Entry> r3 = r4.mYVals
            java.lang.Object r3 = r3.get(r1)
            com.github.mikephil.charting.data.Entry r3 = (com.github.mikephil.charting.data.Entry) r3
            int r3 = r3.getXIndex()
            if (r5 <= r3) goto L_0x0045
            int r2 = r1 + 1
            goto L_0x000a
        L_0x0045:
            int r0 = r1 + -1
            goto L_0x000a
        L_0x0048:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.github.mikephil.charting.data.DataSet.getEntryIndex(int):int");
    }

    public List<T> getEntriesForXIndex(int i) {
        ArrayList arrayList = new ArrayList();
        int size = this.mYVals.size() - 1;
        int i2 = 0;
        while (i2 <= size) {
            int i3 = (size + i2) / 2;
            T t = this.mYVals.get(i3);
            if (i == t.getXIndex()) {
                while (i3 > 0 && this.mYVals.get(i3 - 1).getXIndex() == i) {
                    i3--;
                }
                size = this.mYVals.size();
                while (i3 < size) {
                    t = this.mYVals.get(i3);
                    if (t.getXIndex() != i) {
                        break;
                    }
                    arrayList.add(t);
                    i3++;
                }
            }
            if (i > t.getXIndex()) {
                i2 = i3 + 1;
            } else {
                size = i3 - 1;
            }
        }
        return arrayList;
    }

    public List<T> getYVals() {
        return this.mYVals;
    }

    public float getYValueSum() {
        return this.mYValueSum;
    }

    public float getYMin() {
        return this.mYMin;
    }

    public float getYMax() {
        return this.mYMax;
    }

    public int getValueCount() {
        return this.mYVals.size();
    }

    public int getIndexInEntries(int i) {
        for (int i2 = 0; i2 < this.mYVals.size(); i2++) {
            if (i == this.mYVals.get(i2).getXIndex()) {
                return i2;
            }
        }
        return -1;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(toSimpleString());
        for (int i = 0; i < this.mYVals.size(); i++) {
            stringBuffer.append(this.mYVals.get(i).toString() + MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR);
        }
        return stringBuffer.toString();
    }

    public String toSimpleString() {
        StringBuffer stringBuffer = new StringBuffer();
        StringBuilder append = new StringBuilder().append("DataSet, label: ");
        String str = this.mLabel;
        if (str == null) {
            str = "";
        }
        stringBuffer.append(append.append(str).append(", entries: ").append(this.mYVals.size()).append("\n").toString());
        return stringBuffer.toString();
    }

    public void setLabel(String str) {
        this.mLabel = str;
    }

    public String getLabel() {
        return this.mLabel;
    }

    public void setVisible(boolean z) {
        this.mVisible = z;
    }

    public boolean isVisible() {
        return this.mVisible;
    }

    public YAxis.AxisDependency getAxisDependency() {
        return this.mAxisDependency;
    }

    public void setAxisDependency(YAxis.AxisDependency axisDependency) {
        this.mAxisDependency = axisDependency;
    }

    public void setDrawValues(boolean z) {
        this.mDrawValues = z;
    }

    public boolean isDrawValuesEnabled() {
        return this.mDrawValues;
    }

    public void addEntry(Entry entry) {
        if (entry != null) {
            float val = entry.getVal();
            if (this.mYVals == null) {
                this.mYVals = new ArrayList();
            }
            if (this.mYVals.size() == 0) {
                this.mYMax = val;
                this.mYMin = val;
            } else {
                if (this.mYMax < val) {
                    this.mYMax = val;
                }
                if (this.mYMin > val) {
                    this.mYMin = val;
                }
            }
            this.mYValueSum += val;
            this.mYVals.add(entry);
        }
    }

    public void addEntryOrdered(Entry entry) {
        if (entry != null) {
            float val = entry.getVal();
            if (this.mYVals == null) {
                this.mYVals = new ArrayList();
            }
            if (this.mYVals.size() == 0) {
                this.mYMax = val;
                this.mYMin = val;
            } else {
                if (this.mYMax < val) {
                    this.mYMax = val;
                }
                if (this.mYMin > val) {
                    this.mYMin = val;
                }
            }
            this.mYValueSum += val;
            if (this.mYVals.size() > 0) {
                List<T> list = this.mYVals;
                if (list.get(list.size() - 1).getXIndex() > entry.getXIndex()) {
                    int entryIndex = getEntryIndex(entry.getXIndex());
                    if (this.mYVals.get(entryIndex).getXIndex() < entry.getXIndex()) {
                        entryIndex++;
                    }
                    this.mYVals.add(entryIndex, entry);
                    return;
                }
            }
            this.mYVals.add(entry);
        }
    }

    public boolean removeEntry(T t) {
        if (t == null) {
            return false;
        }
        boolean remove = this.mYVals.remove(t);
        if (remove) {
            this.mYValueSum -= t.getVal();
            calcMinMax(this.mLastStart, this.mLastEnd);
        }
        return remove;
    }

    public boolean removeEntry(int i) {
        return removeEntry((DataSet<T>) getEntryForXIndex(i));
    }

    public boolean removeFirst() {
        boolean z = false;
        T remove = this.mYVals.remove(0);
        if (remove != null) {
            z = true;
        }
        if (z) {
            this.mYValueSum -= remove.getVal();
            calcMinMax(this.mLastStart, this.mLastEnd);
        }
        return z;
    }

    public boolean removeLast() {
        boolean z = false;
        if (this.mYVals.size() <= 0) {
            return false;
        }
        List<T> list = this.mYVals;
        T remove = list.remove(list.size() - 1);
        if (remove != null) {
            z = true;
        }
        if (z) {
            this.mYValueSum -= remove.getVal();
            calcMinMax(this.mLastStart, this.mLastEnd);
        }
        return z;
    }

    public void setColors(List<Integer> list) {
        this.mColors = list;
    }

    public void setColors(int[] iArr) {
        this.mColors = ColorTemplate.createColors(iArr);
    }

    public void setColors(int[] iArr, Context context) {
        ArrayList arrayList = new ArrayList();
        for (int i : iArr) {
            arrayList.add(Integer.valueOf(context.getResources().getColor(i)));
        }
        this.mColors = arrayList;
    }

    public void addColor(int i) {
        if (this.mColors == null) {
            this.mColors = new ArrayList();
        }
        this.mColors.add(Integer.valueOf(i));
    }

    public void setColor(int i) {
        resetColors();
        this.mColors.add(Integer.valueOf(i));
    }

    public List<Integer> getColors() {
        return this.mColors;
    }

    public int getColor(int i) {
        List<Integer> list = this.mColors;
        return list.get(i % list.size()).intValue();
    }

    public int getColor() {
        return this.mColors.get(0).intValue();
    }

    public void resetColors() {
        this.mColors = new ArrayList();
    }

    public void setHighlightEnabled(boolean z) {
        this.mHighlightEnabled = z;
    }

    public boolean isHighlightEnabled() {
        return this.mHighlightEnabled;
    }

    public int getEntryPosition(Entry entry) {
        for (int i = 0; i < this.mYVals.size(); i++) {
            if (entry.equalTo(this.mYVals.get(i))) {
                return i;
            }
        }
        return -1;
    }

    public void setValueFormatter(ValueFormatter valueFormatter) {
        if (valueFormatter != null) {
            this.mValueFormatter = valueFormatter;
        }
    }

    public ValueFormatter getValueFormatter() {
        ValueFormatter valueFormatter = this.mValueFormatter;
        return valueFormatter == null ? new DefaultValueFormatter(1) : valueFormatter;
    }

    public boolean needsDefaultFormatter() {
        ValueFormatter valueFormatter = this.mValueFormatter;
        if (valueFormatter != null && !(valueFormatter instanceof DefaultValueFormatter)) {
            return false;
        }
        return true;
    }

    public void setValueTextColor(int i) {
        this.mValueColor = i;
    }

    public int getValueTextColor() {
        return this.mValueColor;
    }

    public void setValueTypeface(Typeface typeface) {
        this.mValueTypeface = typeface;
    }

    public Typeface getValueTypeface() {
        return this.mValueTypeface;
    }

    public void setValueTextSize(float f) {
        this.mValueTextSize = Utils.convertDpToPixel(f);
    }

    public float getValueTextSize() {
        return this.mValueTextSize;
    }

    public boolean contains(Entry entry) {
        for (T t : this.mYVals) {
            if (t.equals(entry)) {
                return true;
            }
        }
        return false;
    }

    public void clear() {
        this.mYVals.clear();
        this.mLastStart = 0;
        this.mLastEnd = 0;
        notifyDataSetChanged();
    }
}
