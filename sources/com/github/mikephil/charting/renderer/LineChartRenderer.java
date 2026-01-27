package com.github.mikephil.charting.renderer;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import androidx.core.view.ViewCompat;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.CircleBuffer;
import com.github.mikephil.charting.buffer.LineBuffer;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.data.LineData;
import com.github.mikephil.charting.data.LineDataSet;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.LineDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class LineChartRenderer extends LineScatterCandleRadarRenderer {
    protected Canvas mBitmapCanvas;
    protected LineDataProvider mChart;
    protected CircleBuffer[] mCircleBuffers;
    protected Paint mCirclePaintInner;
    protected Bitmap mDrawBitmap;
    protected LineBuffer[] mLineBuffers;
    protected Path cubicPath = new Path();
    protected Path cubicFillPath = new Path();

    public LineChartRenderer(LineDataProvider lineDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = lineDataProvider;
        Paint paint = new Paint(1);
        this.mCirclePaintInner = paint;
        paint.setStyle(Paint.Style.FILL);
        this.mCirclePaintInner.setColor(-1);
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        LineData lineData = this.mChart.getLineData();
        this.mLineBuffers = new LineBuffer[lineData.getDataSetCount()];
        this.mCircleBuffers = new CircleBuffer[lineData.getDataSetCount()];
        for (int i = 0; i < this.mLineBuffers.length; i++) {
            LineDataSet lineDataSet = (LineDataSet) lineData.getDataSetByIndex(i);
            this.mLineBuffers[i] = new LineBuffer((lineDataSet.getEntryCount() * 4) - 4);
            this.mCircleBuffers[i] = new CircleBuffer(lineDataSet.getEntryCount() * 2);
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        int chartWidth = (int) this.mViewPortHandler.getChartWidth();
        int chartHeight = (int) this.mViewPortHandler.getChartHeight();
        Bitmap bitmap = this.mDrawBitmap;
        if (!(bitmap != null && bitmap.getWidth() == chartWidth && this.mDrawBitmap.getHeight() == chartHeight)) {
            if (chartWidth > 0 && chartHeight > 0) {
                this.mDrawBitmap = Bitmap.createBitmap(chartWidth, chartHeight, Bitmap.Config.ARGB_4444);
                this.mBitmapCanvas = new Canvas(this.mDrawBitmap);
            } else {
                return;
            }
        }
        this.mDrawBitmap.eraseColor(0);
        for (T t : this.mChart.getLineData().getDataSets()) {
            if (t.isVisible() && t.getEntryCount() > 0) {
                drawDataSet(canvas, t);
            }
        }
        canvas.drawBitmap(this.mDrawBitmap, 0.0f, 0.0f, this.mRenderPaint);
    }

    protected void drawDataSet(Canvas canvas, LineDataSet lineDataSet) {
        List<Entry> yVals = lineDataSet.getYVals();
        if (yVals.size() >= 1) {
            this.mRenderPaint.setStrokeWidth(lineDataSet.getLineWidth());
            this.mRenderPaint.setPathEffect(lineDataSet.getDashPathEffect());
            if (lineDataSet.isDrawCubicEnabled()) {
                drawCubic(canvas, lineDataSet, yVals);
            } else {
                drawLinear(canvas, lineDataSet, yVals);
            }
            this.mRenderPaint.setPathEffect(null);
        }
    }

    protected void drawCubic(Canvas canvas, LineDataSet lineDataSet, List<Entry> list) {
        int i;
        int i2;
        Transformer transformer = this.mChart.getTransformer(lineDataSet.getAxisDependency());
        Entry entryForXIndex = lineDataSet.getEntryForXIndex(this.mMinX);
        Entry entryForXIndex2 = lineDataSet.getEntryForXIndex(this.mMaxX);
        int max = Math.max(lineDataSet.getEntryPosition(entryForXIndex) - (entryForXIndex == entryForXIndex2 ? 1 : 0), 0);
        int min = Math.min(Math.max(max + 2, lineDataSet.getEntryPosition(entryForXIndex2) + 1), list.size());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        float cubicIntensity = lineDataSet.getCubicIntensity();
        this.cubicPath.reset();
        int ceil = (int) Math.ceil((double) ((((float) (min - max)) * phaseX) + ((float) max)));
        if (ceil - max >= 2) {
            list.get(max);
            Entry entry = list.get(max);
            Entry entry2 = list.get(max);
            int i3 = max + 1;
            Entry entry3 = list.get(i3);
            this.cubicPath.moveTo((float) entry2.getXIndex(), entry2.getVal() * phaseY);
            this.cubicPath.cubicTo(((float) entry.getXIndex()) + (((float) (entry2.getXIndex() - entry.getXIndex())) * cubicIntensity), (entry.getVal() + ((entry2.getVal() - entry.getVal()) * cubicIntensity)) * phaseY, ((float) entry2.getXIndex()) - (((float) (entry3.getXIndex() - entry2.getXIndex())) * cubicIntensity), (entry2.getVal() - ((entry3.getVal() - entry2.getVal()) * cubicIntensity)) * phaseY, (float) entry2.getXIndex(), entry2.getVal() * phaseY);
            int i4 = 1;
            int min2 = Math.min(ceil, list.size() - 1);
            int i5 = i3;
            while (i5 < min2) {
                Entry entry4 = list.get(i5 == i4 ? 0 : i5 - 2);
                Entry entry5 = list.get(i5 - 1);
                Entry entry6 = list.get(i5);
                int i6 = i5 + 1;
                Entry entry7 = list.get(i6);
                this.cubicPath.cubicTo(((float) entry5.getXIndex()) + (((float) (entry6.getXIndex() - entry4.getXIndex())) * cubicIntensity), (entry5.getVal() + ((entry6.getVal() - entry4.getVal()) * cubicIntensity)) * phaseY, ((float) entry6.getXIndex()) - (((float) (entry7.getXIndex() - entry5.getXIndex())) * cubicIntensity), (entry6.getVal() - ((entry7.getVal() - entry5.getVal()) * cubicIntensity)) * phaseY, (float) entry6.getXIndex(), entry6.getVal() * phaseY);
                min2 = min2;
                i5 = i6;
                i4 = 1;
            }
            if (ceil > list.size() - 1) {
                if (list.size() >= 3) {
                    i2 = list.size() - 3;
                    i = 2;
                } else {
                    i = 2;
                    i2 = list.size() - 2;
                }
                Entry entry8 = list.get(i2);
                Entry entry9 = list.get(list.size() - i);
                Entry entry10 = list.get(list.size() - 1);
                this.cubicPath.cubicTo(((float) entry9.getXIndex()) + (((float) (entry10.getXIndex() - entry8.getXIndex())) * cubicIntensity), (entry9.getVal() + ((entry10.getVal() - entry8.getVal()) * cubicIntensity)) * phaseY, ((float) entry10.getXIndex()) - (((float) (entry10.getXIndex() - entry9.getXIndex())) * cubicIntensity), (entry10.getVal() - ((entry10.getVal() - entry9.getVal()) * cubicIntensity)) * phaseY, (float) entry10.getXIndex(), entry10.getVal() * phaseY);
            }
        }
        if (lineDataSet.isDrawFilledEnabled()) {
            this.cubicFillPath.reset();
            this.cubicFillPath.addPath(this.cubicPath);
            drawCubicFill(this.mBitmapCanvas, lineDataSet, this.cubicFillPath, transformer, entryForXIndex.getXIndex(), entryForXIndex.getXIndex() + ceil);
        }
        this.mRenderPaint.setColor(lineDataSet.getColor());
        this.mRenderPaint.setStyle(Paint.Style.STROKE);
        transformer.pathValueToPixel(this.cubicPath);
        this.mBitmapCanvas.drawPath(this.cubicPath, this.mRenderPaint);
        this.mRenderPaint.setPathEffect(null);
    }

    protected void drawCubicFill(Canvas canvas, LineDataSet lineDataSet, Path path, Transformer transformer, int i, int i2) {
        if (i2 - i > 1) {
            float fillLinePosition = lineDataSet.getFillFormatter().getFillLinePosition(lineDataSet, this.mChart);
            path.lineTo((float) (i2 - 1), fillLinePosition);
            path.lineTo((float) i, fillLinePosition);
            path.close();
            transformer.pathValueToPixel(path);
            drawFilledPath(canvas, path, lineDataSet.getFillColor(), lineDataSet.getFillAlpha());
        }
    }

    protected void drawLinear(Canvas canvas, LineDataSet lineDataSet, List<Entry> list) {
        int indexOfDataSet = this.mChart.getLineData().getIndexOfDataSet(lineDataSet);
        Transformer transformer = this.mChart.getTransformer(lineDataSet.getAxisDependency());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        this.mRenderPaint.setStyle(Paint.Style.STROKE);
        Canvas canvas2 = lineDataSet.isDashedLineEnabled() ? this.mBitmapCanvas : canvas;
        Entry entryForXIndex = lineDataSet.getEntryForXIndex(this.mMinX);
        Entry entryForXIndex2 = lineDataSet.getEntryForXIndex(this.mMaxX);
        int max = Math.max(lineDataSet.getEntryPosition(entryForXIndex) - (entryForXIndex == entryForXIndex2 ? 1 : 0), 0);
        int min = Math.min(Math.max(max + 2, lineDataSet.getEntryPosition(entryForXIndex2) + 1), list.size());
        int i = ((min - max) * 4) - 4;
        LineBuffer lineBuffer = this.mLineBuffers[indexOfDataSet];
        lineBuffer.setPhases(phaseX, phaseY);
        lineBuffer.limitFrom(max);
        lineBuffer.limitTo(min);
        lineBuffer.feed(list);
        transformer.pointValuesToPixel(lineBuffer.buffer);
        if (lineDataSet.getColors().size() > 1) {
            int i2 = 0;
            while (i2 < i && this.mViewPortHandler.isInBoundsRight(lineBuffer.buffer[i2])) {
                int i3 = i2 + 2;
                if (this.mViewPortHandler.isInBoundsLeft(lineBuffer.buffer[i3])) {
                    int i4 = i2 + 1;
                    if ((this.mViewPortHandler.isInBoundsTop(lineBuffer.buffer[i4]) || this.mViewPortHandler.isInBoundsBottom(lineBuffer.buffer[i2 + 3])) && (this.mViewPortHandler.isInBoundsTop(lineBuffer.buffer[i4]) || this.mViewPortHandler.isInBoundsBottom(lineBuffer.buffer[i2 + 3]))) {
                        this.mRenderPaint.setColor(lineDataSet.getColor((i2 / 4) + max));
                        canvas2.drawLine(lineBuffer.buffer[i2], lineBuffer.buffer[i4], lineBuffer.buffer[i3], lineBuffer.buffer[i2 + 3], this.mRenderPaint);
                    }
                }
                i2 += 4;
            }
        } else {
            this.mRenderPaint.setColor(lineDataSet.getColor());
            canvas2.drawLines(lineBuffer.buffer, 0, i, this.mRenderPaint);
        }
        this.mRenderPaint.setPathEffect(null);
        if (lineDataSet.isDrawFilledEnabled() && list.size() > 0) {
            drawLinearFill(canvas, lineDataSet, list, max, min, transformer);
        }
    }

    protected void drawLinearFill(Canvas canvas, LineDataSet lineDataSet, List<Entry> list, int i, int i2, Transformer transformer) {
        Path generateFilledPath = generateFilledPath(list, lineDataSet.getFillFormatter().getFillLinePosition(lineDataSet, this.mChart), i, i2);
        transformer.pathValueToPixel(generateFilledPath);
        drawFilledPath(canvas, generateFilledPath, lineDataSet.getFillColor(), lineDataSet.getFillAlpha());
    }

    protected void drawFilledPath(Canvas canvas, Path path, int i, int i2) {
        canvas.save();
        canvas.clipPath(path);
        canvas.drawColor((i2 << 24) | (i & ViewCompat.MEASURED_SIZE_MASK));
        canvas.restore();
    }

    private Path generateFilledPath(List<Entry> list, float f, int i, int i2) {
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        Path path = new Path();
        path.moveTo((float) list.get(i).getXIndex(), f);
        path.lineTo((float) list.get(i).getXIndex(), list.get(i).getVal() * phaseY);
        double d = (double) ((((float) (i2 - i)) * phaseX) + ((float) i));
        int ceil = (int) Math.ceil(d);
        for (int i3 = i + 1; i3 < ceil; i3++) {
            Entry entry = list.get(i3);
            path.lineTo((float) entry.getXIndex(), entry.getVal() * phaseY);
        }
        path.lineTo((float) list.get(Math.max(Math.min(((int) Math.ceil(d)) - 1, list.size() - 1), 0)).getXIndex(), f);
        path.close();
        return path;
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        int i;
        float[] fArr;
        if (((float) this.mChart.getLineData().getYValCount()) < ((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleX()) {
            List<T> dataSets = this.mChart.getLineData().getDataSets();
            for (int i2 = 0; i2 < dataSets.size(); i2++) {
                LineDataSet lineDataSet = (LineDataSet) dataSets.get(i2);
                if (lineDataSet.isDrawValuesEnabled() && lineDataSet.getEntryCount() != 0) {
                    applyValueTextStyle(lineDataSet);
                    Transformer transformer = this.mChart.getTransformer(lineDataSet.getAxisDependency());
                    int circleSize = (int) (lineDataSet.getCircleSize() * 1.75f);
                    if (!lineDataSet.isDrawCirclesEnabled()) {
                        circleSize /= 2;
                    }
                    List<? extends Entry> yVals = lineDataSet.getYVals();
                    Entry entryForXIndex = lineDataSet.getEntryForXIndex(this.mMinX);
                    Entry entryForXIndex2 = lineDataSet.getEntryForXIndex(this.mMaxX);
                    int max = Math.max(lineDataSet.getEntryPosition(entryForXIndex) - (entryForXIndex == entryForXIndex2 ? 1 : 0), 0);
                    float[] generateTransformedValuesLine = transformer.generateTransformedValuesLine(yVals, this.mAnimator.getPhaseX(), this.mAnimator.getPhaseY(), max, Math.min(Math.max(max + 2, lineDataSet.getEntryPosition(entryForXIndex2) + 1), yVals.size()));
                    int i3 = 0;
                    while (i3 < generateTransformedValuesLine.length) {
                        float f = generateTransformedValuesLine[i3];
                        float f2 = generateTransformedValuesLine[i3 + 1];
                        if (!this.mViewPortHandler.isInBoundsRight(f)) {
                            break;
                        }
                        if (!this.mViewPortHandler.isInBoundsLeft(f) || !this.mViewPortHandler.isInBoundsY(f2)) {
                            i = i3;
                            fArr = generateTransformedValuesLine;
                        } else {
                            Entry entry = (Entry) yVals.get((i3 / 2) + max);
                            i = i3;
                            fArr = generateTransformedValuesLine;
                            drawValue(canvas, lineDataSet.getValueFormatter(), entry.getVal(), entry, i2, f, f2 - ((float) circleSize));
                        }
                        i3 = i + 2;
                        generateTransformedValuesLine = fArr;
                    }
                }
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
        drawCircles(canvas);
    }

    protected void drawCircles(Canvas canvas) {
        float f;
        this.mRenderPaint.setStyle(Paint.Style.FILL);
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        List<T> dataSets = this.mChart.getLineData().getDataSets();
        int i = 0;
        int i2 = 0;
        while (i2 < dataSets.size()) {
            LineDataSet lineDataSet = (LineDataSet) dataSets.get(i2);
            if (lineDataSet.isVisible() && lineDataSet.isDrawCirclesEnabled()) {
                this.mCirclePaintInner.setColor(lineDataSet.getCircleHoleColor());
                Transformer transformer = this.mChart.getTransformer(lineDataSet.getAxisDependency());
                List<Entry> yVals = lineDataSet.getYVals();
                Entry entryForXIndex = lineDataSet.getEntryForXIndex(this.mMinX < 0 ? 0 : this.mMinX);
                Entry entryForXIndex2 = lineDataSet.getEntryForXIndex(this.mMaxX);
                int max = Math.max(lineDataSet.getEntryPosition(entryForXIndex) - (entryForXIndex == entryForXIndex2 ? 1 : 0), i);
                int min = Math.min(Math.max(max + 2, lineDataSet.getEntryPosition(entryForXIndex2) + 1), yVals.size());
                CircleBuffer circleBuffer = this.mCircleBuffers[i2];
                circleBuffer.setPhases(phaseX, phaseY);
                circleBuffer.limitFrom(max);
                circleBuffer.limitTo(min);
                circleBuffer.feed(yVals);
                transformer.pointValuesToPixel(circleBuffer.buffer);
                float circleSize = lineDataSet.getCircleSize() / 2.0f;
                int ceil = ((int) Math.ceil((double) ((((float) (min - max)) * phaseX) + ((float) max)))) * 2;
                int i3 = 0;
                while (i3 < ceil) {
                    float f2 = circleBuffer.buffer[i3];
                    float f3 = circleBuffer.buffer[i3 + 1];
                    if (!this.mViewPortHandler.isInBoundsRight(f2)) {
                        break;
                    }
                    if (!this.mViewPortHandler.isInBoundsLeft(f2) || !this.mViewPortHandler.isInBoundsY(f3)) {
                        f = phaseX;
                    } else {
                        int circleColor = lineDataSet.getCircleColor((i3 / 2) + max);
                        this.mRenderPaint.setColor(circleColor);
                        f = phaseX;
                        canvas.drawCircle(f2, f3, lineDataSet.getCircleSize(), this.mRenderPaint);
                        if (lineDataSet.isDrawCircleHoleEnabled() && circleColor != this.mCirclePaintInner.getColor()) {
                            canvas.drawCircle(f2, f3, circleSize, this.mCirclePaintInner);
                        }
                    }
                    i3 += 2;
                    phaseX = f;
                }
            }
            i2++;
            phaseX = phaseX;
            i = 0;
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        for (int i = 0; i < highlightArr.length; i++) {
            LineDataSet lineDataSet = (LineDataSet) this.mChart.getLineData().getDataSetByIndex(highlightArr[i].getDataSetIndex());
            if (lineDataSet != null && lineDataSet.isHighlightEnabled()) {
                int xIndex = highlightArr[i].getXIndex();
                float f = (float) xIndex;
                if (f <= this.mChart.getXChartMax() * this.mAnimator.getPhaseX()) {
                    float yValForXIndex = lineDataSet.getYValForXIndex(xIndex);
                    if (yValForXIndex != Float.NaN) {
                        float[] fArr = {f, yValForXIndex * this.mAnimator.getPhaseY()};
                        this.mChart.getTransformer(lineDataSet.getAxisDependency()).pointValuesToPixel(fArr);
                        drawHighlightLines(canvas, fArr, lineDataSet);
                    }
                }
            }
        }
    }

    public void releaseBitmap() {
        Bitmap bitmap = this.mDrawBitmap;
        if (bitmap != null) {
            bitmap.recycle();
            this.mDrawBitmap = null;
        }
    }
}
