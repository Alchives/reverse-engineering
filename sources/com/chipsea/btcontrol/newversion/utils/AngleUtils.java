package com.chipsea.btcontrol.newversion.utils;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.chipsea.btlib.util.LogUtil;
import com.chipsea.code.util.ScreenUtils;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class AngleUtils {
    private static final String TAG = "AngleUtils";

    public static List<String> getAngle() {
        ArrayList arrayList = new ArrayList();
        float f = 10.0f;
        for (int i = 0; i <= 30; i++) {
            float f2 = 0.0f;
            for (int i2 = 0; i2 < 10; i2++) {
                float f3 = f + f2;
                if (((double) f3) > 40.0d) {
                    break;
                }
                arrayList.add(getOneValue(f3) + "");
                f2 += 0.1f;
            }
            f += 1.0f;
        }
        return arrayList;
    }

    public static List<String> getCorlor(List<String> list) {
        ArrayList arrayList = new ArrayList();
        for (String str : list) {
            arrayList.add("#4DC433");
        }
        return arrayList;
    }

    public static float getOneValue(float f) {
        return new BigDecimal((double) f).setScale(1, 4).floatValue();
    }

    public static boolean isSlideToBottom(RecyclerView recyclerView) {
        if (recyclerView != null && recyclerView.computeVerticalScrollExtent() + recyclerView.computeVerticalScrollOffset() >= recyclerView.computeVerticalScrollRange()) {
            return true;
        }
        return false;
    }

    public static void showShare(View view, Activity activity) {
        String filePath = ScreenUtils.getFilePath(activity, view);
        Bitmap decodeFile = BitmapFactory.decodeFile(filePath);
        LogUtil.i(TAG, "filePath:" + filePath);
        LogUtil.i(TAG, "bitmap:" + decodeFile.toString());
    }
}
