package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.BarBuffer;
import com.github.mikephil.charting.data.BarData;
import com.github.mikephil.charting.data.BarDataSet;
import com.github.mikephil.charting.data.BarEntry;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.BarDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class BarChartRenderer extends DataRenderer {
    protected BarBuffer[] mBarBuffers;
    protected RectF mBarRect = new RectF();
    protected BarDataProvider mChart;
    protected Paint mShadowPaint;

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
    }

    public BarChartRenderer(BarDataProvider barDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = barDataProvider;
        this.mHighlightPaint = new Paint(1);
        this.mHighlightPaint.setStyle(Paint.Style.FILL);
        this.mHighlightPaint.setColor(Color.rgb(0, 0, 0));
        this.mHighlightPaint.setAlpha(120);
        Paint paint = new Paint(1);
        this.mShadowPaint = paint;
        paint.setStyle(Paint.Style.FILL);
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        BarData barData = this.mChart.getBarData();
        this.mBarBuffers = new BarBuffer[barData.getDataSetCount()];
        for (int i = 0; i < this.mBarBuffers.length; i++) {
            BarDataSet barDataSet = (BarDataSet) barData.getDataSetByIndex(i);
            this.mBarBuffers[i] = new BarBuffer(barDataSet.getValueCount() * 4 * barDataSet.getStackSize(), barData.getGroupSpace(), barData.getDataSetCount(), barDataSet.isStacked());
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        BarData barData = this.mChart.getBarData();
        for (int i = 0; i < barData.getDataSetCount(); i++) {
            BarDataSet barDataSet = (BarDataSet) barData.getDataSetByIndex(i);
            if (barDataSet.isVisible() && barDataSet.getEntryCount() > 0) {
                drawDataSet(canvas, barDataSet, i);
            }
        }
    }

    /* JADX DEBUG: Multi-variable search result rejected for r4v1, resolved type: com.github.mikephil.charting.buffer.HorizontalBarBuffer */
    /* JADX WARN: Multi-variable type inference failed */
    protected void drawDataSet(Canvas canvas, BarDataSet barDataSet, int i) {
        Transformer transformer = this.mChart.getTransformer(barDataSet.getAxisDependency());
        this.mShadowPaint.setColor(barDataSet.getBarShadowColor());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        List<T> yVals = barDataSet.getYVals();
        BarBuffer barBuffer = this.mBarBuffers[i];
        barBuffer.setPhases(phaseX, phaseY);
        barBuffer.setBarSpace(barDataSet.getBarSpace());
        barBuffer.setDataSet(i);
        barBuffer.setInverted(this.mChart.isInverted(barDataSet.getAxisDependency()));
        barBuffer.feed(yVals);
        transformer.pointValuesToPixel(barBuffer.buffer);
        int i2 = 0;
        if (barDataSet.getColors().size() > 1) {
            while (i2 < barBuffer.size()) {
                int i3 = i2 + 2;
                if (this.mViewPortHandler.isInBoundsLeft(barBuffer.buffer[i3])) {
                    if (this.mViewPortHandler.isInBoundsRight(barBuffer.buffer[i2])) {
                        if (this.mChart.isDrawBarShadowEnabled()) {
                            canvas.drawRect(barBuffer.buffer[i2], this.mViewPortHandler.contentTop(), barBuffer.buffer[i3], this.mViewPortHandler.contentBottom(), this.mShadowPaint);
                        }
                        this.mRenderPaint.setColor(barDataSet.getColor(i2 / 4));
                        canvas.drawRect(barBuffer.buffer[i2], barBuffer.buffer[i2 + 1], barBuffer.buffer[i3], barBuffer.buffer[i2 + 3], this.mRenderPaint);
                    } else {
                        return;
                    }
                }
                i2 += 4;
            }
            return;
        }
        this.mRenderPaint.setColor(barDataSet.getColor());
        while (i2 < barBuffer.size()) {
            int i4 = i2 + 2;
            if (this.mViewPortHandler.isInBoundsLeft(barBuffer.buffer[i4])) {
                if (this.mViewPortHandler.isInBoundsRight(barBuffer.buffer[i2])) {
                    if (this.mChart.isDrawBarShadowEnabled()) {
                        canvas.drawRect(barBuffer.buffer[i2], this.mViewPortHandler.contentTop(), barBuffer.buffer[i4], this.mViewPortHandler.contentBottom(), this.mShadowPaint);
                    }
                    canvas.drawRect(barBuffer.buffer[i2], barBuffer.buffer[i2 + 1], barBuffer.buffer[i4], barBuffer.buffer[i2 + 3], this.mRenderPaint);
                } else {
                    return;
                }
            }
            i2 += 4;
        }
    }

    protected void prepareBarHighlight(float f, float f2, float f3, float f4, Transformer transformer) {
        this.mBarRect.set((f - 0.5f) + f4, f2, (f + 0.5f) - f4, f3);
        transformer.rectValueToPixel(this.mBarRect, this.mAnimator.getPhaseY());
    }

    /* JADX DEBUG: Multi-variable search result rejected for r27v0, resolved type: com.github.mikephil.charting.renderer.BarChartRenderer */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        List list;
        int i;
        List list2;
        Transformer transformer;
        float[] fArr;
        float[] fArr2;
        int i2;
        int i3;
        float f;
        List list3;
        int i4;
        float[] fArr3;
        List list4;
        if (passesCheck()) {
            List dataSets = this.mChart.getBarData().getDataSets();
            float convertDpToPixel = Utils.convertDpToPixel(4.5f);
            boolean isDrawValueAboveBarEnabled = this.mChart.isDrawValueAboveBarEnabled();
            int i5 = 0;
            while (i5 < this.mChart.getBarData().getDataSetCount()) {
                BarDataSet barDataSet = (BarDataSet) dataSets.get(i5);
                if (barDataSet.isDrawValuesEnabled() && barDataSet.getEntryCount() != 0) {
                    applyValueTextStyle(barDataSet);
                    boolean isInverted = this.mChart.isInverted(barDataSet.getAxisDependency());
                    float calcTextHeight = (float) Utils.calcTextHeight(this.mValuePaint, "8");
                    float f2 = isDrawValueAboveBarEnabled ? -convertDpToPixel : calcTextHeight + convertDpToPixel;
                    float f3 = isDrawValueAboveBarEnabled ? calcTextHeight + convertDpToPixel : -convertDpToPixel;
                    if (isInverted) {
                        f2 = (-f2) - calcTextHeight;
                        f3 = (-f3) - calcTextHeight;
                    }
                    Transformer transformer2 = this.mChart.getTransformer(barDataSet.getAxisDependency());
                    List yVals = barDataSet.getYVals();
                    float[] transformedValues = getTransformedValues(transformer2, yVals, i5);
                    if (!barDataSet.isStacked()) {
                        int i6 = 0;
                        while (((float) i6) < ((float) transformedValues.length) * this.mAnimator.getPhaseX() && this.mViewPortHandler.isInBoundsRight(transformedValues[i6])) {
                            int i7 = i6 + 1;
                            if (!this.mViewPortHandler.isInBoundsY(transformedValues[i7]) || !this.mViewPortHandler.isInBoundsLeft(transformedValues[i6])) {
                                fArr3 = transformedValues;
                                i4 = i6;
                                list3 = dataSets;
                                list4 = yVals;
                            } else {
                                BarEntry barEntry = (BarEntry) yVals.get(i6 / 2);
                                float val = barEntry.getVal();
                                fArr3 = transformedValues;
                                list3 = dataSets;
                                list4 = yVals;
                                i4 = i6;
                                drawValue(canvas, barDataSet.getValueFormatter(), val, barEntry, i5, transformedValues[i6], transformedValues[i7] + (val >= 0.0f ? f2 : f3));
                            }
                            i6 = i4 + 2;
                            yVals = list4;
                            transformedValues = fArr3;
                            dataSets = list3;
                        }
                    } else {
                        list = dataSets;
                        List list5 = yVals;
                        int i8 = 0;
                        while (((float) i8) < ((float) (transformedValues.length - 1)) * this.mAnimator.getPhaseX()) {
                            BarEntry barEntry2 = (BarEntry) list5.get(i8 / 2);
                            float[] vals = barEntry2.getVals();
                            if (vals != null) {
                                i = i8;
                                list2 = list5;
                                transformer = transformer2;
                                int length = vals.length * 2;
                                float[] fArr4 = new float[length];
                                float f4 = -barEntry2.getNegativeSum();
                                int i9 = 0;
                                int i10 = 0;
                                float f5 = 0.0f;
                                while (i9 < length) {
                                    float f6 = vals[i10];
                                    if (f6 >= 0.0f) {
                                        f5 += f6;
                                        f = f4;
                                        f4 = f5;
                                    } else {
                                        f = f4 - f6;
                                    }
                                    fArr4[i9 + 1] = f4 * this.mAnimator.getPhaseY();
                                    i9 += 2;
                                    i10++;
                                    f4 = f;
                                    f5 = f5;
                                }
                                transformer.pointValuesToPixel(fArr4);
                                int i11 = 0;
                                while (i11 < length) {
                                    float f7 = transformedValues[i];
                                    int i12 = i11 / 2;
                                    float f8 = (vals[i12] >= 0.0f ? f2 : f3) + fArr4[i11 + 1];
                                    if (!this.mViewPortHandler.isInBoundsRight(f7)) {
                                        break;
                                    }
                                    if (!this.mViewPortHandler.isInBoundsY(f8) || !this.mViewPortHandler.isInBoundsLeft(f7)) {
                                        i2 = i11;
                                        fArr2 = vals;
                                        fArr = fArr4;
                                        i3 = length;
                                    } else {
                                        i2 = i11;
                                        fArr2 = vals;
                                        fArr = fArr4;
                                        i3 = length;
                                        drawValue(canvas, barDataSet.getValueFormatter(), vals[i12], barEntry2, i5, f7, f8);
                                    }
                                    i11 = i2 + 2;
                                    length = i3;
                                    vals = fArr2;
                                    fArr4 = fArr;
                                }
                            } else if (!this.mViewPortHandler.isInBoundsRight(transformedValues[i8])) {
                                break;
                            } else {
                                int i13 = i8 + 1;
                                if (!this.mViewPortHandler.isInBoundsY(transformedValues[i13]) || !this.mViewPortHandler.isInBoundsLeft(transformedValues[i8])) {
                                    i = i8;
                                    list2 = list5;
                                    transformer = transformer2;
                                } else {
                                    i = i8;
                                    list2 = list5;
                                    transformer = transformer2;
                                    drawValue(canvas, barDataSet.getValueFormatter(), barEntry2.getVal(), barEntry2, i5, transformedValues[i8], transformedValues[i13] + (barEntry2.getVal() >= 0.0f ? f2 : f3));
                                }
                            }
                            i8 = i + 2;
                            transformer2 = transformer;
                            list5 = list2;
                        }
                        i5++;
                        dataSets = list;
                    }
                }
                list = dataSets;
                i5++;
                dataSets = list;
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        BarEntry barEntry;
        float f;
        float f2;
        int dataSetCount = this.mChart.getBarData().getDataSetCount();
        for (Highlight highlight : highlightArr) {
            int xIndex = highlight.getXIndex();
            int dataSetIndex = highlight.getDataSetIndex();
            BarDataSet barDataSet = (BarDataSet) this.mChart.getBarData().getDataSetByIndex(dataSetIndex);
            if (barDataSet != null && barDataSet.isHighlightEnabled()) {
                float barSpace = barDataSet.getBarSpace() / 2.0f;
                Transformer transformer = this.mChart.getTransformer(barDataSet.getAxisDependency());
                this.mHighlightPaint.setColor(barDataSet.getHighLightColor());
                this.mHighlightPaint.setAlpha(barDataSet.getHighLightAlpha());
                if (xIndex >= 0) {
                    float f3 = (float) xIndex;
                    if (f3 < (this.mChart.getXChartMax() * this.mAnimator.getPhaseX()) / ((float) dataSetCount) && (barEntry = (BarEntry) barDataSet.getEntryForXIndex(xIndex)) != null && barEntry.getXIndex() == xIndex) {
                        float groupSpace = this.mChart.getBarData().getGroupSpace();
                        float f4 = (groupSpace * f3) + ((float) ((xIndex * dataSetCount) + dataSetIndex)) + (groupSpace / 2.0f);
                        if (highlight.getStackIndex() >= 0) {
                            float f5 = highlight.getRange().from;
                            f2 = highlight.getRange().to;
                            f = f5;
                        } else {
                            f = barEntry.getVal();
                            f2 = 0.0f;
                        }
                        prepareBarHighlight(f4, f, f2, barSpace, transformer);
                        canvas.drawRect(this.mBarRect, this.mHighlightPaint);
                        if (this.mChart.isDrawHighlightArrowEnabled()) {
                            this.mHighlightPaint.setAlpha(255);
                            float[] fArr = new float[9];
                            transformer.getPixelToValueMatrix().getValues(fArr);
                            float abs = Math.abs(fArr[4] / fArr[0]);
                            float barSpace2 = barDataSet.getBarSpace() / 2.0f;
                            float f6 = abs * barSpace2;
                            int i = (f > (-f2) ? 1 : (f == (-f2) ? 0 : -1));
                            float phaseY = f * this.mAnimator.getPhaseY();
                            Path path = new Path();
                            float f7 = f4 + 0.4f;
                            float phaseY2 = phaseY + (this.mAnimator.getPhaseY() * 0.07f);
                            path.moveTo(f7, phaseY2);
                            float f8 = f7 + barSpace2;
                            path.lineTo(f8, phaseY2 - f6);
                            path.lineTo(f8, phaseY2 + f6);
                            transformer.pathValueToPixel(path);
                            canvas.drawPath(path, this.mHighlightPaint);
                        }
                    }
                }
            }
        }
    }

    public float[] getTransformedValues(Transformer transformer, List<BarEntry> list, int i) {
        return transformer.generateTransformedValuesBarChart(list, i, this.mChart.getBarData(), this.mAnimator.getPhaseY());
    }

    protected boolean passesCheck() {
        return ((float) this.mChart.getBarData().getYValCount()) < ((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleX();
    }
}
