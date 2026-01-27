package com.github.mikephil.charting.highlight;

import com.github.mikephil.charting.components.YAxis;
import com.github.mikephil.charting.interfaces.BarLineScatterCandleBubbleDataProvider;
import com.github.mikephil.charting.utils.SelectionDetail;
import com.github.mikephil.charting.utils.Utils;
import java.util.List;

/* loaded from: classes.dex */
public class ChartHighlighter<T extends BarLineScatterCandleBubbleDataProvider> {
    protected T mChart;

    public ChartHighlighter(T t) {
        this.mChart = t;
    }

    public Highlight getHighlight(float f, float f2) {
        int dataSetIndex;
        int xIndex = getXIndex(f);
        if (xIndex == -2147483647 || (dataSetIndex = getDataSetIndex(xIndex, f, f2)) == -2147483647) {
            return null;
        }
        return new Highlight(xIndex, dataSetIndex);
    }

    /* access modifiers changed from: protected */
    public int getXIndex(float f) {
        float[] fArr = new float[2];
        fArr[0] = f;
        this.mChart.getTransformer(YAxis.AxisDependency.LEFT).pixelsToValue(fArr);
        return Math.round(fArr[0]);
    }

    protected int getDataSetIndex(int i, float f, float f2) {
        List<SelectionDetail> selectionDetailsAtIndex = getSelectionDetailsAtIndex(i);
        return Utils.getClosestDataSetIndex(selectionDetailsAtIndex, f2, Utils.getMinimumDistance(selectionDetailsAtIndex, f2, YAxis.AxisDependency.LEFT) < Utils.getMinimumDistance(selectionDetailsAtIndex, f2, YAxis.AxisDependency.RIGHT) ? YAxis.AxisDependency.LEFT : YAxis.AxisDependency.RIGHT);
    }

    /* JADX WARN: Type inference failed for: r3v5, types: [com.github.mikephil.charting.data.DataSet] */
    /* JADX WARNING: Unknown variable types count: 1 */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    protected java.util.List<com.github.mikephil.charting.utils.SelectionDetail> getSelectionDetailsAtIndex(int r8) {
        /*
            r7 = this;
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            r1 = 2
            float[] r1 = new float[r1]
            r2 = 0
        L_0x0009:
            T extends com.github.mikephil.charting.interfaces.BarLineScatterCandleBubbleDataProvider r3 = r7.mChart
            com.github.mikephil.charting.data.BarLineScatterCandleBubbleData r3 = r3.getData()
            int r3 = r3.getDataSetCount()
            if (r2 >= r3) goto L_0x0056
            T extends com.github.mikephil.charting.interfaces.BarLineScatterCandleBubbleDataProvider r3 = r7.mChart
            com.github.mikephil.charting.data.BarLineScatterCandleBubbleData r3 = r3.getData()
            com.github.mikephil.charting.data.DataSet r3 = r3.getDataSetByIndex(r2)
            boolean r4 = r3.isHighlightEnabled()
            if (r4 != 0) goto L_0x0026
            goto L_0x0053
        L_0x0026:
            float r4 = r3.getYValForXIndex(r8)
            r5 = 2143289344(0x7fc00000, float:NaN)
            int r5 = (r4 > r5 ? 1 : (r4 == r5 ? 0 : -1))
            if (r5 != 0) goto L_0x0031
            goto L_0x0053
        L_0x0031:
            r5 = 1
            r1[r5] = r4
            T extends com.github.mikephil.charting.interfaces.BarLineScatterCandleBubbleDataProvider r4 = r7.mChart
            com.github.mikephil.charting.components.YAxis$AxisDependency r6 = r3.getAxisDependency()
            com.github.mikephil.charting.utils.Transformer r4 = r4.getTransformer(r6)
            r4.pointValuesToPixel(r1)
            r4 = r1[r5]
            boolean r4 = java.lang.Float.isNaN(r4)
            if (r4 != 0) goto L_0x0053
            com.github.mikephil.charting.utils.SelectionDetail r4 = new com.github.mikephil.charting.utils.SelectionDetail
            r5 = r1[r5]
            r4.<init>(r5, r2, r3)
            r0.add(r4)
        L_0x0053:
            int r2 = r2 + 1
            goto L_0x0009
        L_0x0056:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.github.mikephil.charting.highlight.ChartHighlighter.getSelectionDetailsAtIndex(int):java.util.List");
    }
}
