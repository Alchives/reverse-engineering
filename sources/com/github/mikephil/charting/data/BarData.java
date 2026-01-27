package com.github.mikephil.charting.data;

import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class BarData extends BarLineScatterCandleBubbleData<BarDataSet> {
    private float mGroupSpace = 0.8f;

    public BarData() {
    }

    public BarData(List<String> list) {
        super(list);
    }

    public BarData(String[] strArr) {
        super(strArr);
    }

    public BarData(List<String> list, List<BarDataSet> list2) {
        super(list, list2);
    }

    public BarData(String[] strArr, List<BarDataSet> list) {
        super(strArr, list);
    }

    public BarData(List<String> list, BarDataSet barDataSet) {
        super(list, toList(barDataSet));
    }

    public BarData(String[] strArr, BarDataSet barDataSet) {
        super(strArr, toList(barDataSet));
    }

    private static List<BarDataSet> toList(BarDataSet barDataSet) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(barDataSet);
        return arrayList;
    }

    public float getGroupSpace() {
        if (this.mDataSets.size() <= 1) {
            return 0.0f;
        }
        return this.mGroupSpace;
    }

    public void setGroupSpace(float f) {
        this.mGroupSpace = f / 100.0f;
    }

    public boolean isGrouped() {
        return this.mDataSets.size() > 1;
    }
}
