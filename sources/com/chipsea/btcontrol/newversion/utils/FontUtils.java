package com.chipsea.btcontrol.newversion.utils;

import android.content.Context;
import android.graphics.Typeface;
import android.widget.TextView;

/* loaded from: classes.dex */
public class FontUtils {
    public static void setNumTypeFace(Context context, TextView... textViewArr) {
        Typeface createFromAsset = Typeface.createFromAsset(context.getAssets(), "fonts/DINCond-Black.otf");
        for (TextView textView : textViewArr) {
            if (textView != null) {
                textView.setTypeface(createFromAsset);
            }
        }
    }

    public static void setTextTypeFace(Context context, TextView... textViewArr) {
        Typeface createFromAsset = Typeface.createFromAsset(context.getAssets(), "fonts/DINCond-Medium.otf");
        for (TextView textView : textViewArr) {
            textView.setTypeface(createFromAsset);
        }
    }

    public static int dpToPx(int i, Context context) {
        return (int) ((((float) i) * context.getResources().getDisplayMetrics().density) + (((float) (i >= 0 ? 1 : -1)) * 0.5f));
    }

    public static int spToPx(int i, Context context) {
        return (int) ((context.getResources().getDisplayMetrics().scaledDensity * ((float) i)) + (((float) (i >= 0 ? 1 : -1)) * 0.5f));
    }
}
