package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.data.BubbleData;
import com.github.mikephil.charting.data.BubbleDataSet;
import com.github.mikephil.charting.data.BubbleEntry;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.BubbleDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class BubbleChartRenderer extends DataRenderer {
    protected BubbleDataProvider mChart;
    private float[] sizeBuffer = new float[4];
    private float[] pointBuffer = new float[2];
    private float[] _hsvBuffer = new float[3];

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
    }

    public BubbleChartRenderer(BubbleDataProvider bubbleDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = bubbleDataProvider;
        this.mRenderPaint.setStyle(Paint.Style.FILL);
        this.mHighlightPaint.setStyle(Paint.Style.STROKE);
        this.mHighlightPaint.setStrokeWidth(Utils.convertDpToPixel(1.5f));
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        for (T t : this.mChart.getBubbleData().getDataSets()) {
            if (t.isVisible() && t.getEntryCount() > 0) {
                drawDataSet(canvas, t);
            }
        }
    }

    protected float getShapeSize(float f, float f2, float f3) {
        return f3 * (f2 == 0.0f ? 1.0f : (float) Math.sqrt((double) (f / f2)));
    }

    protected void drawDataSet(Canvas canvas, BubbleDataSet bubbleDataSet) {
        Transformer transformer = this.mChart.getTransformer(bubbleDataSet.getAxisDependency());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        List yVals = bubbleDataSet.getYVals();
        Entry entryForXIndex = bubbleDataSet.getEntryForXIndex(this.mMinX);
        Entry entryForXIndex2 = bubbleDataSet.getEntryForXIndex(this.mMaxX);
        char c = 0;
        int max = Math.max(bubbleDataSet.getEntryPosition(entryForXIndex), 0);
        int min = Math.min(bubbleDataSet.getEntryPosition(entryForXIndex2) + 1, yVals.size());
        float[] fArr = this.sizeBuffer;
        fArr[0] = 0.0f;
        fArr[2] = 1.0f;
        transformer.pointValuesToPixel(fArr);
        float[] fArr2 = this.sizeBuffer;
        float min2 = Math.min(Math.abs(this.mViewPortHandler.contentBottom() - this.mViewPortHandler.contentTop()), Math.abs(fArr2[2] - fArr2[0]));
        int i = max;
        while (i < min) {
            BubbleEntry bubbleEntry = (BubbleEntry) yVals.get(i);
            this.pointBuffer[c] = (((float) (bubbleEntry.getXIndex() - max)) * phaseX) + ((float) max);
            this.pointBuffer[1] = bubbleEntry.getVal() * phaseY;
            transformer.pointValuesToPixel(this.pointBuffer);
            float shapeSize = getShapeSize(bubbleEntry.getSize(), bubbleDataSet.getMaxSize(), min2) / 2.0f;
            if (this.mViewPortHandler.isInBoundsTop(this.pointBuffer[1] + shapeSize) && this.mViewPortHandler.isInBoundsBottom(this.pointBuffer[1] - shapeSize) && this.mViewPortHandler.isInBoundsLeft(this.pointBuffer[c] + shapeSize)) {
                if (this.mViewPortHandler.isInBoundsRight(this.pointBuffer[c] - shapeSize)) {
                    this.mRenderPaint.setColor(bubbleDataSet.getColor(bubbleEntry.getXIndex()));
                    float[] fArr3 = this.pointBuffer;
                    canvas.drawCircle(fArr3[c], fArr3[1], shapeSize, this.mRenderPaint);
                } else {
                    return;
                }
            }
            i++;
            c = 0;
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        int i;
        float[] fArr;
        BubbleData bubbleData = this.mChart.getBubbleData();
        if (bubbleData != null && bubbleData.getYValCount() < ((int) Math.ceil((double) (((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleX())))) {
            List<T> dataSets = bubbleData.getDataSets();
            float calcTextHeight = (float) Utils.calcTextHeight(this.mValuePaint, "1");
            for (int i2 = 0; i2 < dataSets.size(); i2++) {
                BubbleDataSet bubbleDataSet = (BubbleDataSet) dataSets.get(i2);
                if (bubbleDataSet.isDrawValuesEnabled() && bubbleDataSet.getEntryCount() != 0) {
                    applyValueTextStyle(bubbleDataSet);
                    float phaseX = this.mAnimator.getPhaseX();
                    float phaseY = this.mAnimator.getPhaseY();
                    float f = phaseX == 1.0f ? phaseY : phaseX;
                    int valueTextColor = bubbleDataSet.getValueTextColor();
                    this.mValuePaint.setColor(Color.argb(Math.round(f * 255.0f), Color.red(valueTextColor), Color.green(valueTextColor), Color.blue(valueTextColor)));
                    List<? extends Entry> yVals = bubbleDataSet.getYVals();
                    Entry entryForXIndex = bubbleDataSet.getEntryForXIndex(this.mMinX);
                    Entry entryForXIndex2 = bubbleDataSet.getEntryForXIndex(this.mMaxX);
                    int entryPosition = bubbleDataSet.getEntryPosition(entryForXIndex);
                    float[] generateTransformedValuesBubble = this.mChart.getTransformer(bubbleDataSet.getAxisDependency()).generateTransformedValuesBubble(yVals, phaseX, phaseY, entryPosition, Math.min(bubbleDataSet.getEntryPosition(entryForXIndex2) + 1, bubbleDataSet.getEntryCount()));
                    int i3 = 0;
                    while (i3 < generateTransformedValuesBubble.length) {
                        float f2 = generateTransformedValuesBubble[i3];
                        float f3 = generateTransformedValuesBubble[i3 + 1];
                        if (!this.mViewPortHandler.isInBoundsRight(f2)) {
                            break;
                        }
                        if (!this.mViewPortHandler.isInBoundsLeft(f2) || !this.mViewPortHandler.isInBoundsY(f3)) {
                            i = i3;
                            fArr = generateTransformedValuesBubble;
                        } else {
                            BubbleEntry bubbleEntry = (BubbleEntry) yVals.get((i3 / 2) + entryPosition);
                            i = i3;
                            fArr = generateTransformedValuesBubble;
                            drawValue(canvas, bubbleDataSet.getValueFormatter(), bubbleEntry.getSize(), bubbleEntry, i2, f2, f3 + (0.5f * calcTextHeight));
                        }
                        i3 = i + 2;
                        generateTransformedValuesBubble = fArr;
                    }
                }
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        Highlight[] highlightArr2 = highlightArr;
        BubbleData bubbleData = this.mChart.getBubbleData();
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        int length = highlightArr2.length;
        char c = 0;
        int i = 0;
        while (i < length) {
            Highlight highlight = highlightArr2[i];
            BubbleDataSet bubbleDataSet = (BubbleDataSet) bubbleData.getDataSetByIndex(highlight.getDataSetIndex());
            if (bubbleDataSet != null && bubbleDataSet.isHighlightEnabled()) {
                Entry entryForXIndex = bubbleDataSet.getEntryForXIndex(this.mMinX);
                Entry entryForXIndex2 = bubbleDataSet.getEntryForXIndex(this.mMaxX);
                int entryPosition = bubbleDataSet.getEntryPosition(entryForXIndex);
                int min = Math.min(bubbleDataSet.getEntryPosition(entryForXIndex2) + 1, bubbleDataSet.getEntryCount());
                BubbleEntry bubbleEntry = (BubbleEntry) bubbleData.getEntryForHighlight(highlight);
                if (bubbleEntry != null && bubbleEntry.getXIndex() == highlight.getXIndex()) {
                    Transformer transformer = this.mChart.getTransformer(bubbleDataSet.getAxisDependency());
                    float[] fArr = this.sizeBuffer;
                    fArr[c] = 0.0f;
                    fArr[2] = 1.0f;
                    transformer.pointValuesToPixel(fArr);
                    float[] fArr2 = this.sizeBuffer;
                    float min2 = Math.min(Math.abs(this.mViewPortHandler.contentBottom() - this.mViewPortHandler.contentTop()), Math.abs(fArr2[2] - fArr2[c]));
                    this.pointBuffer[0] = (((float) (bubbleEntry.getXIndex() - entryPosition)) * phaseX) + ((float) entryPosition);
                    this.pointBuffer[1] = bubbleEntry.getVal() * phaseY;
                    transformer.pointValuesToPixel(this.pointBuffer);
                    float shapeSize = getShapeSize(bubbleEntry.getSize(), bubbleDataSet.getMaxSize(), min2) / 2.0f;
                    if (this.mViewPortHandler.isInBoundsTop(this.pointBuffer[1] + shapeSize) && this.mViewPortHandler.isInBoundsBottom(this.pointBuffer[1] - shapeSize) && this.mViewPortHandler.isInBoundsLeft(this.pointBuffer[0] + shapeSize)) {
                        if (this.mViewPortHandler.isInBoundsRight(this.pointBuffer[0] - shapeSize)) {
                            if (highlight.getXIndex() >= entryPosition && highlight.getXIndex() < min) {
                                int color = bubbleDataSet.getColor(bubbleEntry.getXIndex());
                                Color.RGBToHSV(Color.red(color), Color.green(color), Color.blue(color), this._hsvBuffer);
                                float[] fArr3 = this._hsvBuffer;
                                fArr3[2] = fArr3[2] * 0.5f;
                                this.mHighlightPaint.setColor(Color.HSVToColor(Color.alpha(color), this._hsvBuffer));
                                this.mHighlightPaint.setStrokeWidth(bubbleDataSet.getHighlightCircleWidth());
                                float[] fArr4 = this.pointBuffer;
                                canvas.drawCircle(fArr4[0], fArr4[1], shapeSize, this.mHighlightPaint);
                                i++;
                                highlightArr2 = highlightArr;
                                c = 0;
                            }
                        } else {
                            return;
                        }
                    }
                }
            }
            i++;
            highlightArr2 = highlightArr;
            c = 0;
        }
    }
}
