package com.chipsea.view.edit;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.WindowManager;
import android.widget.EditText;
import com.leaone.btcontrol.view_library.R;
import java.util.Locale;

/* loaded from: classes.dex */
public class CustomEditText extends EditText {
    public static final int EX = 0;
    public static final int HVCN = 1;
    public static final int LT = 3;
    public static final int LTEX = 2;
    private Context mContext;

    public CustomEditText(Context context) {
        super(context);
        this.mContext = context;
    }

    public CustomEditText(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mContext = context;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.CustomTextView);
        setTextSize(obtainStyledAttributes.getInt(R.styleable.CustomTextView_customtTextSize, 35));
        setTypeface(obtainStyledAttributes.getInt(R.styleable.CustomTextView_customtTypeface, 2));
        obtainStyledAttributes.recycle();
    }

    public CustomEditText(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mContext = context;
    }

    public void setTextSize(int i) {
        setTextSize(0, (float) getFontSize(this.mContext, i));
    }

    public void setTypeface(int i) {
        if (i == 0) {
            setTypeface(getExTypeface());
        } else if (i == 1) {
            setTypeface(getHvCnTypeface());
        } else if (i == 2) {
            setTypeface(getLtExTypeface());
        } else if (i == 3) {
            setTypeface(getLtTypeface());
        }
    }

    public Typeface getExTypeface() {
        if (!isChinese()) {
            return Typeface.createFromAsset(this.mContext.getAssets(), "fonts/ex.otf");
        }
        return Typeface.SANS_SERIF;
    }

    public Typeface getHvCnTypeface() {
        if (!isChinese()) {
            return Typeface.createFromAsset(this.mContext.getAssets(), "fonts/hvcn.otf");
        }
        return Typeface.SANS_SERIF;
    }

    public Typeface getLtExTypeface() {
        if (!isChinese()) {
            return Typeface.createFromAsset(this.mContext.getAssets(), "fonts/ltex.otf");
        }
        return Typeface.SANS_SERIF;
    }

    public Typeface getLtTypeface() {
        if (!isChinese()) {
            return Typeface.createFromAsset(this.mContext.getAssets(), "fonts/lt.otf");
        }
        return Typeface.SANS_SERIF;
    }

    private boolean isChinese() {
        return this.mContext.getResources().getConfiguration().locale.getDisplayLanguage().equals(Locale.CHINESE.getDisplayLanguage());
    }

    private int getFontSize(Context context, int i) {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
        return (int) ((((float) i) * ((float) displayMetrics.heightPixels)) / 1280.0f);
    }
}
