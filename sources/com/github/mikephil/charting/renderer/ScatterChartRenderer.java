package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.ScatterBuffer;
import com.github.mikephil.charting.charts.ScatterChart;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.data.ScatterData;
import com.github.mikephil.charting.data.ScatterDataSet;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.ScatterDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class ScatterChartRenderer extends LineScatterCandleRadarRenderer {
    protected ScatterDataProvider mChart;
    protected ScatterBuffer[] mScatterBuffers;

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
    }

    public ScatterChartRenderer(ScatterDataProvider scatterDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = scatterDataProvider;
        this.mRenderPaint.setStrokeWidth(Utils.convertDpToPixel(1.0f));
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        ScatterData scatterData = this.mChart.getScatterData();
        this.mScatterBuffers = new ScatterBuffer[scatterData.getDataSetCount()];
        for (int i = 0; i < this.mScatterBuffers.length; i++) {
            this.mScatterBuffers[i] = new ScatterBuffer(((ScatterDataSet) scatterData.getDataSetByIndex(i)).getEntryCount() * 2);
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        for (T t : this.mChart.getScatterData().getDataSets()) {
            if (t.isVisible()) {
                drawDataSet(canvas, t);
            }
        }
    }

    protected void drawDataSet(Canvas canvas, ScatterDataSet scatterDataSet) {
        Transformer transformer = this.mChart.getTransformer(scatterDataSet.getAxisDependency());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        List<T> yVals = scatterDataSet.getYVals();
        float scatterShapeSize = scatterDataSet.getScatterShapeSize() / 2.0f;
        ScatterChart.ScatterShape scatterShape = scatterDataSet.getScatterShape();
        ScatterBuffer scatterBuffer = this.mScatterBuffers[this.mChart.getScatterData().getIndexOfDataSet(scatterDataSet)];
        scatterBuffer.setPhases(phaseX, phaseY);
        scatterBuffer.feed(yVals);
        transformer.pointValuesToPixel(scatterBuffer.buffer);
        int i = AnonymousClass1.$SwitchMap$com$github$mikephil$charting$charts$ScatterChart$ScatterShape[scatterShape.ordinal()];
        int i2 = 0;
        if (i == 1) {
            this.mRenderPaint.setStyle(Paint.Style.FILL);
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i3 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i3])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        canvas.drawRect(scatterBuffer.buffer[i2] - scatterShapeSize, scatterBuffer.buffer[i3] - scatterShapeSize, scatterBuffer.buffer[i2] + scatterShapeSize, scatterBuffer.buffer[i3] + scatterShapeSize, this.mRenderPaint);
                    }
                }
                i2 += 2;
            }
        } else if (i == 2) {
            this.mRenderPaint.setStyle(Paint.Style.FILL);
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i4 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i4])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        canvas.drawCircle(scatterBuffer.buffer[i2], scatterBuffer.buffer[i4], scatterShapeSize, this.mRenderPaint);
                    }
                }
                i2 += 2;
            }
        } else if (i == 3) {
            this.mRenderPaint.setStyle(Paint.Style.FILL);
            Path path = new Path();
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i5 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i5])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        path.moveTo(scatterBuffer.buffer[i2], scatterBuffer.buffer[i5] - scatterShapeSize);
                        path.lineTo(scatterBuffer.buffer[i2] + scatterShapeSize, scatterBuffer.buffer[i5] + scatterShapeSize);
                        path.lineTo(scatterBuffer.buffer[i2] - scatterShapeSize, scatterBuffer.buffer[i5] + scatterShapeSize);
                        path.close();
                        canvas.drawPath(path, this.mRenderPaint);
                        path.reset();
                    }
                }
                i2 += 2;
            }
        } else if (i == 4) {
            this.mRenderPaint.setStyle(Paint.Style.STROKE);
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i6 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i6])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        canvas.drawLine(scatterBuffer.buffer[i2] - scatterShapeSize, scatterBuffer.buffer[i6], scatterBuffer.buffer[i2] + scatterShapeSize, scatterBuffer.buffer[i6], this.mRenderPaint);
                        canvas.drawLine(scatterBuffer.buffer[i2], scatterBuffer.buffer[i6] - scatterShapeSize, scatterBuffer.buffer[i2], scatterBuffer.buffer[i6] + scatterShapeSize, this.mRenderPaint);
                    }
                }
                i2 += 2;
            }
        }
    }

    /* access modifiers changed from: package-private */
    /* renamed from: com.github.mikephil.charting.renderer.ScatterChartRenderer$1  reason: invalid class name */
    /* loaded from: classes.dex */
    public static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$github$mikephil$charting$charts$ScatterChart$ScatterShape;

        static {
            int[] iArr = new int[ScatterChart.ScatterShape.values().length];
            $SwitchMap$com$github$mikephil$charting$charts$ScatterChart$ScatterShape = iArr;
            try {
                iArr[ScatterChart.ScatterShape.SQUARE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$github$mikephil$charting$charts$ScatterChart$ScatterShape[ScatterChart.ScatterShape.CIRCLE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$github$mikephil$charting$charts$ScatterChart$ScatterShape[ScatterChart.ScatterShape.TRIANGLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$github$mikephil$charting$charts$ScatterChart$ScatterShape[ScatterChart.ScatterShape.CROSS.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        int i;
        if (((float) this.mChart.getScatterData().getYValCount()) < ((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleX()) {
            List<T> dataSets = this.mChart.getScatterData().getDataSets();
            for (int i2 = 0; i2 < this.mChart.getScatterData().getDataSetCount(); i2++) {
                ScatterDataSet scatterDataSet = (ScatterDataSet) dataSets.get(i2);
                if (scatterDataSet.isDrawValuesEnabled() && scatterDataSet.getEntryCount() != 0) {
                    applyValueTextStyle(scatterDataSet);
                    List<T> yVals = scatterDataSet.getYVals();
                    float[] generateTransformedValuesScatter = this.mChart.getTransformer(scatterDataSet.getAxisDependency()).generateTransformedValuesScatter(yVals, this.mAnimator.getPhaseY());
                    float scatterShapeSize = scatterDataSet.getScatterShapeSize();
                    int i3 = 0;
                    while (((float) i3) < ((float) generateTransformedValuesScatter.length) * this.mAnimator.getPhaseX() && this.mViewPortHandler.isInBoundsRight(generateTransformedValuesScatter[i3])) {
                        if (this.mViewPortHandler.isInBoundsLeft(generateTransformedValuesScatter[i3])) {
                            int i4 = i3 + 1;
                            if (this.mViewPortHandler.isInBoundsY(generateTransformedValuesScatter[i4])) {
                                Entry entry = (Entry) yVals.get(i3 / 2);
                                i = i3;
                                drawValue(canvas, scatterDataSet.getValueFormatter(), entry.getVal(), entry, i2, generateTransformedValuesScatter[i3], generateTransformedValuesScatter[i4] - scatterShapeSize);
                                i3 = i + 2;
                            }
                        }
                        i = i3;
                        i3 = i + 2;
                    }
                }
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        for (int i = 0; i < highlightArr.length; i++) {
            ScatterDataSet scatterDataSet = (ScatterDataSet) this.mChart.getScatterData().getDataSetByIndex(highlightArr[i].getDataSetIndex());
            if (scatterDataSet != null && scatterDataSet.isHighlightEnabled()) {
                int xIndex = highlightArr[i].getXIndex();
                float f = (float) xIndex;
                if (f <= this.mChart.getXChartMax() * this.mAnimator.getPhaseX()) {
                    float yValForXIndex = scatterDataSet.getYValForXIndex(xIndex);
                    if (yValForXIndex != Float.NaN) {
                        float[] fArr = {f, yValForXIndex * this.mAnimator.getPhaseY()};
                        this.mChart.getTransformer(scatterDataSet.getAxisDependency()).pointValuesToPixel(fArr);
                        drawHighlightLines(canvas, fArr, scatterDataSet);
                    }
                }
            }
        }
    }
}
