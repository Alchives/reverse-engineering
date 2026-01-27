package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.CandleBodyBuffer;
import com.github.mikephil.charting.buffer.CandleShadowBuffer;
import com.github.mikephil.charting.data.CandleData;
import com.github.mikephil.charting.data.CandleDataSet;
import com.github.mikephil.charting.data.CandleEntry;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.CandleDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class CandleStickChartRenderer extends LineScatterCandleRadarRenderer {
    private CandleBodyBuffer[] mBodyBuffers;
    protected CandleDataProvider mChart;
    private CandleShadowBuffer[] mShadowBuffers;

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
    }

    public CandleStickChartRenderer(CandleDataProvider candleDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = candleDataProvider;
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        CandleData candleData = this.mChart.getCandleData();
        this.mShadowBuffers = new CandleShadowBuffer[candleData.getDataSetCount()];
        this.mBodyBuffers = new CandleBodyBuffer[candleData.getDataSetCount()];
        for (int i = 0; i < this.mShadowBuffers.length; i++) {
            CandleDataSet candleDataSet = (CandleDataSet) candleData.getDataSetByIndex(i);
            this.mShadowBuffers[i] = new CandleShadowBuffer(candleDataSet.getValueCount() * 4);
            this.mBodyBuffers[i] = new CandleBodyBuffer(candleDataSet.getValueCount() * 4);
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        for (T t : this.mChart.getCandleData().getDataSets()) {
            if (t.isVisible() && t.getEntryCount() > 0) {
                drawDataSet(canvas, t);
            }
        }
    }

    protected void drawDataSet(Canvas canvas, CandleDataSet candleDataSet) {
        int i;
        int i2;
        int i3;
        int i4;
        Transformer transformer = this.mChart.getTransformer(candleDataSet.getAxisDependency());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        int indexOfDataSet = this.mChart.getCandleData().getIndexOfDataSet(candleDataSet);
        List<T> yVals = candleDataSet.getYVals();
        int max = Math.max(this.mMinX, 0);
        int min = Math.min(this.mMaxX + 1, yVals.size());
        int i5 = min - max;
        int i6 = i5 * 4;
        int ceil = (int) Math.ceil((double) ((((float) i5) * phaseX) + ((float) max)));
        CandleBodyBuffer candleBodyBuffer = this.mBodyBuffers[indexOfDataSet];
        candleBodyBuffer.setBodySpace(candleDataSet.getBodySpace());
        candleBodyBuffer.setPhases(phaseX, phaseY);
        candleBodyBuffer.limitFrom(max);
        candleBodyBuffer.limitTo(min);
        candleBodyBuffer.feed(yVals);
        transformer.pointValuesToPixel(candleBodyBuffer.buffer);
        CandleShadowBuffer candleShadowBuffer = this.mShadowBuffers[indexOfDataSet];
        candleShadowBuffer.setPhases(phaseX, phaseY);
        candleShadowBuffer.limitFrom(max);
        candleShadowBuffer.limitTo(min);
        candleShadowBuffer.feed(yVals);
        transformer.pointValuesToPixel(candleShadowBuffer.buffer);
        this.mRenderPaint.setStrokeWidth(candleDataSet.getShadowWidth());
        for (int i7 = 0; i7 < i6; i7 += 4) {
            int i8 = (i7 / 4) + max;
            CandleEntry candleEntry = (CandleEntry) yVals.get(i8);
            if (fitsBounds((float) candleEntry.getXIndex(), (float) this.mMinX, (float) ceil)) {
                if (!candleDataSet.getShadowColorSameAsCandle()) {
                    Paint paint = this.mRenderPaint;
                    if (candleDataSet.getShadowColor() == -1) {
                        i = candleDataSet.getColor(i7);
                    } else {
                        i = candleDataSet.getShadowColor();
                    }
                    paint.setColor(i);
                } else if (candleEntry.getOpen() > candleEntry.getClose()) {
                    Paint paint2 = this.mRenderPaint;
                    if (candleDataSet.getDecreasingColor() == -1) {
                        i4 = candleDataSet.getColor(i7);
                    } else {
                        i4 = candleDataSet.getDecreasingColor();
                    }
                    paint2.setColor(i4);
                } else if (candleEntry.getOpen() < candleEntry.getClose()) {
                    Paint paint3 = this.mRenderPaint;
                    if (candleDataSet.getIncreasingColor() == -1) {
                        i3 = candleDataSet.getColor(i7);
                    } else {
                        i3 = candleDataSet.getIncreasingColor();
                    }
                    paint3.setColor(i3);
                } else {
                    Paint paint4 = this.mRenderPaint;
                    if (candleDataSet.getShadowColor() == -1) {
                        i2 = candleDataSet.getColor(i7);
                    } else {
                        i2 = candleDataSet.getShadowColor();
                    }
                    paint4.setColor(i2);
                }
                this.mRenderPaint.setStyle(Paint.Style.STROKE);
                int i9 = i7 + 1;
                int i10 = i7 + 2;
                int i11 = i7 + 3;
                canvas.drawLine(candleShadowBuffer.buffer[i7], candleShadowBuffer.buffer[i9], candleShadowBuffer.buffer[i10], candleShadowBuffer.buffer[i11], this.mRenderPaint);
                float f = candleBodyBuffer.buffer[i7];
                float f2 = candleBodyBuffer.buffer[i9];
                float f3 = candleBodyBuffer.buffer[i10];
                float f4 = candleBodyBuffer.buffer[i11];
                if (f2 > f4) {
                    if (candleDataSet.getDecreasingColor() == -1) {
                        this.mRenderPaint.setColor(candleDataSet.getColor(i8));
                    } else {
                        this.mRenderPaint.setColor(candleDataSet.getDecreasingColor());
                    }
                    this.mRenderPaint.setStyle(candleDataSet.getDecreasingPaintStyle());
                    canvas.drawRect(f, f4, f3, f2, this.mRenderPaint);
                } else if (f2 < f4) {
                    if (candleDataSet.getIncreasingColor() == -1) {
                        this.mRenderPaint.setColor(candleDataSet.getColor(i8));
                    } else {
                        this.mRenderPaint.setColor(candleDataSet.getIncreasingColor());
                    }
                    this.mRenderPaint.setStyle(candleDataSet.getIncreasingPaintStyle());
                    canvas.drawRect(f, f2, f3, f4, this.mRenderPaint);
                } else {
                    this.mRenderPaint.setColor(candleDataSet.getShadowColor());
                    canvas.drawLine(f, f2, f3, f4, this.mRenderPaint);
                }
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        int i;
        if (((float) this.mChart.getCandleData().getYValCount()) < ((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleX()) {
            List<T> dataSets = this.mChart.getCandleData().getDataSets();
            for (int i2 = 0; i2 < dataSets.size(); i2++) {
                CandleDataSet candleDataSet = (CandleDataSet) dataSets.get(i2);
                if (candleDataSet.isDrawValuesEnabled() && candleDataSet.getEntryCount() != 0) {
                    applyValueTextStyle(candleDataSet);
                    Transformer transformer = this.mChart.getTransformer(candleDataSet.getAxisDependency());
                    List<T> yVals = candleDataSet.getYVals();
                    int max = Math.max(this.mMinX, 0);
                    float[] generateTransformedValuesCandle = transformer.generateTransformedValuesCandle(yVals, this.mAnimator.getPhaseX(), this.mAnimator.getPhaseY(), max, Math.min(this.mMaxX + 1, yVals.size()));
                    float convertDpToPixel = Utils.convertDpToPixel(5.0f);
                    int i3 = 0;
                    while (i3 < generateTransformedValuesCandle.length) {
                        float f = generateTransformedValuesCandle[i3];
                        float f2 = generateTransformedValuesCandle[i3 + 1];
                        if (!this.mViewPortHandler.isInBoundsRight(f)) {
                            break;
                        }
                        if (!this.mViewPortHandler.isInBoundsLeft(f) || !this.mViewPortHandler.isInBoundsY(f2)) {
                            i = i3;
                        } else {
                            CandleEntry candleEntry = (CandleEntry) yVals.get((i3 / 2) + max);
                            i = i3;
                            drawValue(canvas, candleDataSet.getValueFormatter(), candleEntry.getHigh(), candleEntry, i2, f, f2 - convertDpToPixel);
                        }
                        i3 = i + 2;
                    }
                }
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        CandleEntry candleEntry;
        for (int i = 0; i < highlightArr.length; i++) {
            int xIndex = highlightArr[i].getXIndex();
            CandleDataSet candleDataSet = (CandleDataSet) this.mChart.getCandleData().getDataSetByIndex(highlightArr[i].getDataSetIndex());
            if (candleDataSet != null && candleDataSet.isHighlightEnabled() && (candleEntry = (CandleEntry) candleDataSet.getEntryForXIndex(xIndex)) != null && candleEntry.getXIndex() == xIndex) {
                this.mChart.getYChartMin();
                this.mChart.getYChartMax();
                float[] fArr = {(float) xIndex, ((candleEntry.getLow() * this.mAnimator.getPhaseY()) + (candleEntry.getHigh() * this.mAnimator.getPhaseY())) / 2.0f};
                this.mChart.getTransformer(candleDataSet.getAxisDependency()).pointValuesToPixel(fArr);
                drawHighlightLines(canvas, fArr, candleDataSet);
            }
        }
    }
}
