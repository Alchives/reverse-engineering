package zrc.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.Log;
import android.util.TypedValue;
import android.widget.Toast;

/* loaded from: classes.dex */
public class SimpleHeader implements Headable {
    private float mCircleRadius;
    private float mFontOffset;
    private int mHeight;
    private String mMsg;
    private Paint mPaint;
    private float mPointRadius;
    private float PI = 3.1415927f;
    private int mState = 0;
    private int mPice = 6;
    private int mTime = 0;
    private boolean isClipCanvas = true;
    private int mTextColor = -1;
    private int mPointColor = -1;

    public SimpleHeader(Context context) {
        this.mHeight = 0;
        this.mPointRadius = 0.0f;
        this.mCircleRadius = 0.0f;
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.FILL);
        this.mPaint.setTextSize((float) ((int) TypedValue.applyDimension(2, 20.0f, context.getResources().getDisplayMetrics())));
        this.mPaint.setTextAlign(Paint.Align.CENTER);
        this.mFontOffset = (-(this.mPaint.getFontMetrics().top + this.mPaint.getFontMetrics().bottom)) / 2.0f;
        this.mHeight = (int) TypedValue.applyDimension(1, 45.0f, context.getResources().getDisplayMetrics());
        float applyDimension = TypedValue.applyDimension(1, 2.5f, context.getResources().getDisplayMetrics());
        this.mPointRadius = applyDimension;
        this.mCircleRadius = applyDimension * 3.5f;
    }

    public void setTextColor(int i) {
        this.mTextColor = i;
    }

    public void setCircleColor(int i) {
        this.mPointColor = i;
    }

    public void setIsClipCanvas(boolean z) {
        this.isClipCanvas = z;
    }

    @Override // zrc.widget.Headable
    public void stateChange(int i, String str) {
        if (this.mState != i) {
            this.mTime = 0;
        }
        this.mState = i;
        this.mMsg = str;
        Log.d("zzSTATE", i + "");
    }

    @Override // zrc.widget.Headable
    public int getState() {
        return this.mState;
    }

    @Override // zrc.widget.Headable
    public boolean draw(Canvas canvas, int i, int i2, int i3, int i4) {
        boolean z;
        double d;
        double d2;
        float f;
        int i5;
        int i6;
        int i7;
        double d3;
        double d4;
        int i8;
        int i9 = i3 - i;
        int i10 = this.mHeight;
        int i11 = i4 - i2;
        canvas.save();
        if (this.isClipCanvas) {
            canvas.clipRect(i + 5, 1, i3 + 5, i4 - 1);
        }
        int i12 = this.mState;
        float f2 = 180.0f;
        int i13 = 360;
        if (i12 != 1) {
            if (i12 != 2) {
                int i14 = 3;
                if (i12 != 3) {
                    int i15 = 4;
                    if ((i12 == 4 || i12 == 5) && i11 >= 10) {
                        this.mPaint.setColor(this.mPointColor);
                        int i16 = 0;
                        while (true) {
                            int i17 = this.mPice;
                            if (i16 >= i17) {
                                break;
                            }
                            if (i11 < (i10 * 3) / i15) {
                                i8 = ((i11 * 16) / i10) - i14;
                            } else {
                                i8 = ((i11 * 300) / i10) - 217;
                            }
                            float f3 = (((float) (-(((i13 / i17) * i16) - i8))) * this.PI) / f2;
                            float f4 = 1.0f;
                            if (i11 <= i10) {
                                float f5 = 1.0f - (((float) i11) / ((float) i10));
                                f4 = 1.0f - (f5 * f5);
                            }
                            int i18 = i9 / 2;
                            float f6 = (float) i18;
                            double d5 = (double) (f6 - (f4 * (f6 - this.mCircleRadius)));
                            double d6 = (double) f3;
                            canvas.drawCircle((float) (((double) i18) + (Math.cos(d6) * d5)), ((float) (((double) (i11 / 2)) + (d5 * Math.sin(d6)))) + ((float) i2), this.mPointRadius, this.mPaint);
                            i16++;
                            i15 = 4;
                            f2 = 180.0f;
                            i13 = 360;
                            i14 = 3;
                        }
                    }
                    z = false;
                    canvas.restore();
                    return z;
                }
            }
            int i19 = this.mTime;
            String str = "加载成功";
            String str2 = "加载失败";
            if (i19 < 30) {
                this.mPaint.setColor(this.mPointColor);
                int i20 = 0;
                while (true) {
                    int i21 = this.mPice;
                    if (i20 >= i21) {
                        break;
                    }
                    float f7 = this.mCircleRadius;
                    double d7 = (double) (f7 + (((float) i19) * f7));
                    double d8 = (double) ((((float) (-(((360 / i21) * i20) - (this.mTime * 10)))) * this.PI) / 180.0f);
                    float cos = (float) (((double) (i9 / 2)) + (Math.cos(d8) * d7));
                    if (i11 < i10) {
                        d3 = (double) (i11 - (i10 / 2));
                        d4 = Math.sin(d8);
                    } else {
                        d3 = (double) (i11 / 2);
                        d4 = Math.sin(d8);
                    }
                    canvas.drawCircle(cos, ((float) (d3 + (d7 * d4))) + ((float) i2), this.mPointRadius, this.mPaint);
                    i20++;
                    str2 = str2;
                }
                this.mPaint.setColor(this.mTextColor);
                this.mPaint.setAlpha((i19 * 255) / 30);
                String str3 = this.mMsg;
                if (str3 != null) {
                    str = str3;
                    i6 = 2;
                } else {
                    i6 = 2;
                    if (this.mState != 2) {
                        str = str2;
                    }
                }
                if (i11 < i10) {
                    i7 = i11 - (i10 / i6);
                } else {
                    i7 = i11 / i6;
                }
                canvas.drawText(str, (float) (i9 / i6), ((float) i7) + ((float) i2) + this.mFontOffset, this.mPaint);
            } else {
                this.mPaint.setColor(this.mTextColor);
                String str4 = this.mMsg;
                if (str4 != null) {
                    str = str4;
                } else if (this.mState != 2) {
                    str = str2;
                }
                if (i11 < i10) {
                    f = (float) (i11 - (i10 / 2));
                    this.mPaint.setAlpha((i11 * 255) / i10);
                    i5 = 2;
                } else {
                    i5 = 2;
                    f = (float) (i11 / 2);
                }
                canvas.drawText(str, (float) (i9 / i5), f + ((float) i2) + this.mFontOffset, this.mPaint);
            }
            this.mTime++;
        } else {
            this.mPaint.setColor(this.mPointColor);
            int i22 = 0;
            while (true) {
                int i23 = this.mPice;
                if (i22 >= i23) {
                    break;
                }
                double d9 = (double) this.mCircleRadius;
                double d10 = (double) ((((float) (-(((360 / i23) * i22) - (this.mTime * 5)))) * this.PI) / 180.0f);
                float cos2 = (float) (((double) (i9 / 2)) + (Math.cos(d10) * d9));
                if (i11 < i10) {
                    d = (double) (i11 - (i10 / 2));
                    d2 = Math.sin(d10);
                } else {
                    d = (double) (i11 / 2);
                    d2 = Math.sin(d10);
                }
                canvas.drawCircle(cos2, ((float) (d + (d9 * d2))) + ((float) i2), this.mPointRadius, this.mPaint);
                i22++;
            }
            this.mTime++;
        }
        z = true;
        canvas.restore();
        return z;
    }

    @Override // zrc.widget.Headable
    public void toastResultInOtherWay(Context context, int i) {
        if (i != 2 && i == 3) {
            String str = this.mMsg;
            if (str == null) {
                str = "加载失败";
            }
            Toast.makeText(context, str, 0).show();
        }
    }

    @Override // zrc.widget.Headable
    public int getHeight() {
        return this.mHeight;
    }
}
