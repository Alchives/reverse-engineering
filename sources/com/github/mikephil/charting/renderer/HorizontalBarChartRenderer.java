package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.BarBuffer;
import com.github.mikephil.charting.buffer.HorizontalBarBuffer;
import com.github.mikephil.charting.data.BarData;
import com.github.mikephil.charting.data.BarDataSet;
import com.github.mikephil.charting.data.BarEntry;
import com.github.mikephil.charting.formatter.ValueFormatter;
import com.github.mikephil.charting.interfaces.BarDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class HorizontalBarChartRenderer extends BarChartRenderer {
    public HorizontalBarChartRenderer(BarDataProvider barDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(barDataProvider, chartAnimator, viewPortHandler);
        this.mValuePaint.setTextAlign(Paint.Align.LEFT);
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer, com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        BarData barData = this.mChart.getBarData();
        this.mBarBuffers = new HorizontalBarBuffer[barData.getDataSetCount()];
        for (int i = 0; i < this.mBarBuffers.length; i++) {
            BarDataSet barDataSet = (BarDataSet) barData.getDataSetByIndex(i);
            this.mBarBuffers[i] = new HorizontalBarBuffer(barDataSet.getValueCount() * 4 * barDataSet.getStackSize(), barData.getGroupSpace(), barData.getDataSetCount(), barDataSet.isStacked());
        }
    }

    /* JADX DEBUG: Multi-variable search result rejected for r4v1, resolved type: com.github.mikephil.charting.buffer.HorizontalBarBuffer */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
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
        for (int i2 = 0; i2 < barBuffer.size(); i2 += 4) {
            int i3 = i2 + 3;
            if (this.mViewPortHandler.isInBoundsTop(barBuffer.buffer[i3])) {
                int i4 = i2 + 1;
                if (this.mViewPortHandler.isInBoundsBottom(barBuffer.buffer[i4])) {
                    if (this.mChart.isDrawBarShadowEnabled()) {
                        canvas.drawRect(this.mViewPortHandler.contentLeft(), barBuffer.buffer[i4], this.mViewPortHandler.contentRight(), barBuffer.buffer[i3], this.mShadowPaint);
                    }
                    this.mRenderPaint.setColor(barDataSet.getColor(i2 / 4));
                    canvas.drawRect(barBuffer.buffer[i2], barBuffer.buffer[i4], barBuffer.buffer[i2 + 2], barBuffer.buffer[i3], this.mRenderPaint);
                }
            } else {
                return;
            }
        }
    }

    /* JADX DEBUG: Multi-variable search result rejected for r23v0, resolved type: com.github.mikephil.charting.renderer.HorizontalBarChartRenderer */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.BarChartRenderer, com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        boolean z;
        List list;
        Canvas canvas2;
        List list2;
        Canvas canvas3;
        float f;
        float f2;
        boolean z2;
        List list3;
        Canvas canvas4 = canvas;
        if (passesCheck()) {
            List dataSets = this.mChart.getBarData().getDataSets();
            float convertDpToPixel = Utils.convertDpToPixel(5.0f);
            boolean isDrawValueAboveBarEnabled = this.mChart.isDrawValueAboveBarEnabled();
            int i = 0;
            while (i < this.mChart.getBarData().getDataSetCount()) {
                BarDataSet barDataSet = (BarDataSet) dataSets.get(i);
                if (!barDataSet.isDrawValuesEnabled() || barDataSet.getEntryCount() == 0) {
                    canvas2 = canvas4;
                    list = dataSets;
                    z = isDrawValueAboveBarEnabled;
                } else {
                    boolean isInverted = this.mChart.isInverted(barDataSet.getAxisDependency());
                    applyValueTextStyle(barDataSet);
                    float calcTextHeight = ((float) Utils.calcTextHeight(this.mValuePaint, "10")) / 2.0f;
                    ValueFormatter valueFormatter = barDataSet.getValueFormatter();
                    Transformer transformer = this.mChart.getTransformer(barDataSet.getAxisDependency());
                    List yVals = barDataSet.getYVals();
                    float[] transformedValues = getTransformedValues(transformer, yVals, i);
                    if (!barDataSet.isStacked()) {
                        int i2 = 0;
                        while (((float) i2) < ((float) transformedValues.length) * this.mAnimator.getPhaseX()) {
                            int i3 = i2 + 1;
                            if (!this.mViewPortHandler.isInBoundsTop(transformedValues[i3])) {
                                break;
                            }
                            if (this.mViewPortHandler.isInBoundsX(transformedValues[i2]) && this.mViewPortHandler.isInBoundsBottom(transformedValues[i3])) {
                                BarEntry barEntry = (BarEntry) yVals.get(i2 / 2);
                                float val = barEntry.getVal();
                                String formattedValue = valueFormatter.getFormattedValue(val, barEntry, i, this.mViewPortHandler);
                                float calcTextWidth = (float) Utils.calcTextWidth(this.mValuePaint, formattedValue);
                                list3 = dataSets;
                                float f3 = isDrawValueAboveBarEnabled ? convertDpToPixel : -(calcTextWidth + convertDpToPixel);
                                z2 = isDrawValueAboveBarEnabled;
                                float f4 = isDrawValueAboveBarEnabled ? -(calcTextWidth + convertDpToPixel) : convertDpToPixel;
                                if (isInverted) {
                                    f3 = (-f3) - calcTextWidth;
                                    f4 = (-f4) - calcTextWidth;
                                }
                                float f5 = transformedValues[i2];
                                if (val < 0.0f) {
                                    f3 = f4;
                                }
                                drawValue(canvas4, formattedValue, f5 + f3, transformedValues[i3] + calcTextHeight);
                            } else {
                                list3 = dataSets;
                                z2 = isDrawValueAboveBarEnabled;
                            }
                            i2 += 2;
                            dataSets = list3;
                            isDrawValueAboveBarEnabled = z2;
                        }
                        list = dataSets;
                        z = isDrawValueAboveBarEnabled;
                    } else {
                        list = dataSets;
                        z = isDrawValueAboveBarEnabled;
                        int i4 = 0;
                        while (((float) i4) < ((float) (transformedValues.length - 1)) * this.mAnimator.getPhaseX()) {
                            BarEntry barEntry2 = (BarEntry) yVals.get(i4 / 2);
                            float[] vals = barEntry2.getVals();
                            if (vals == null) {
                                int i5 = i4 + 1;
                                if (!this.mViewPortHandler.isInBoundsTop(transformedValues[i5])) {
                                    break;
                                } else if (this.mViewPortHandler.isInBoundsX(transformedValues[i4]) && this.mViewPortHandler.isInBoundsBottom(transformedValues[i5])) {
                                    String formattedValue2 = valueFormatter.getFormattedValue(barEntry2.getVal(), barEntry2, i, this.mViewPortHandler);
                                    float calcTextWidth2 = (float) Utils.calcTextWidth(this.mValuePaint, formattedValue2);
                                    float f6 = z ? convertDpToPixel : -(calcTextWidth2 + convertDpToPixel);
                                    list2 = yVals;
                                    float f7 = z ? -(calcTextWidth2 + convertDpToPixel) : convertDpToPixel;
                                    if (isInverted) {
                                        f6 = (-f6) - calcTextWidth2;
                                        f7 = (-f7) - calcTextWidth2;
                                    }
                                    float f8 = transformedValues[i4];
                                    if (barEntry2.getVal() >= 0.0f) {
                                        f7 = f6;
                                    }
                                    drawValue(canvas4, formattedValue2, f8 + f7, transformedValues[i5] + calcTextHeight);
                                    canvas3 = canvas4;
                                } else {
                                    canvas3 = canvas4;
                                    list2 = yVals;
                                }
                            } else {
                                list2 = yVals;
                                int length = vals.length * 2;
                                float[] fArr = new float[length];
                                float f9 = -barEntry2.getNegativeSum();
                                int i6 = 0;
                                float f10 = 0.0f;
                                int i7 = 0;
                                while (i6 < length) {
                                    float f11 = vals[i7];
                                    if (f11 >= 0.0f) {
                                        f9 = f10 + f11;
                                        f2 = f9;
                                        f = f9;
                                    } else {
                                        f2 = f9 - f11;
                                        f = f10;
                                    }
                                    fArr[i6] = f9 * this.mAnimator.getPhaseY();
                                    i6 += 2;
                                    i7++;
                                    f9 = f2;
                                    f10 = f;
                                }
                                transformer.pointValuesToPixel(fArr);
                                int i8 = 0;
                                while (i8 < length) {
                                    float f12 = vals[i8 / 2];
                                    String formattedValue3 = valueFormatter.getFormattedValue(f12, barEntry2, i, this.mViewPortHandler);
                                    float calcTextWidth3 = (float) Utils.calcTextWidth(this.mValuePaint, formattedValue3);
                                    float f13 = z ? convertDpToPixel : -(calcTextWidth3 + convertDpToPixel);
                                    float f14 = z ? -(calcTextWidth3 + convertDpToPixel) : convertDpToPixel;
                                    if (isInverted) {
                                        f13 = (-f13) - calcTextWidth3;
                                        f14 = (-f14) - calcTextWidth3;
                                    }
                                    float f15 = fArr[i8];
                                    if (f12 < 0.0f) {
                                        f13 = f14;
                                    }
                                    float f16 = f15 + f13;
                                    float f17 = transformedValues[i4 + 1];
                                    if (!this.mViewPortHandler.isInBoundsTop(f17)) {
                                        canvas3 = canvas;
                                        break;
                                    }
                                    if (this.mViewPortHandler.isInBoundsX(f16) && this.mViewPortHandler.isInBoundsBottom(f17)) {
                                        drawValue(canvas, formattedValue3, f16, f17 + calcTextHeight);
                                    }
                                    i8 += 2;
                                    barEntry2 = barEntry2;
                                    vals = vals;
                                    length = length;
                                }
                                canvas3 = canvas;
                            }
                            i4 += 2;
                            canvas4 = canvas3;
                            yVals = list2;
                        }
                    }
                    canvas2 = canvas4;
                }
                i++;
                canvas4 = canvas2;
                dataSets = list;
                isDrawValueAboveBarEnabled = z;
            }
        }
    }

    protected void drawValue(Canvas canvas, String str, float f, float f2) {
        canvas.drawText(str, f, f2, this.mValuePaint);
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    protected void prepareBarHighlight(float f, float f2, float f3, float f4, Transformer transformer) {
        this.mBarRect.set(f2, (f - 0.5f) + f4, f3, (f + 0.5f) - f4);
        transformer.rectValueToPixelHorizontal(this.mBarRect, this.mAnimator.getPhaseY());
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    public float[] getTransformedValues(Transformer transformer, List<BarEntry> list, int i) {
        return transformer.generateTransformedValuesHorizontalBarChart(list, i, this.mChart.getBarData(), this.mAnimator.getPhaseY());
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    protected boolean passesCheck() {
        return ((float) this.mChart.getBarData().getYValCount()) < ((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleY();
    }
}
