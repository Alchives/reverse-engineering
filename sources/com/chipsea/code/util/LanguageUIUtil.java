package com.chipsea.code.util;

import android.content.Context;
import com.leaone.btcontrol.code.R;
import java.util.Locale;

/* loaded from: classes.dex */
public class LanguageUIUtil {
    private static final String AGREEMENT_CHINESE = "file:///android_asset/html/agreement.html";
    private static final String AGREEMENT_ENGLISH = "file:///android_asset/html/agreement_en.html";
    private static final String OFFICE_WEB_CHINESE = "http://www.tookok.cn/OKOK1_3/ScaleOfficial/index-mobile.html";
    private static final String OFFICE_WEB_ENGLISH = "http://tookok.cn/OKOK1_3/ScaleOfficial/app/index-mobile_en.html";
    private static LanguageUIUtil instance;
    private static String[] months = {"Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"};
    private Context context;

    public LanguageUIUtil(Context context) {
        this.context = context;
    }

    public static LanguageUIUtil getInstance(Context context) {
        if (instance == null) {
            instance = new LanguageUIUtil(context);
        }
        return instance;
    }

    public String getMonths(int i) {
        return months[i];
    }

    public String getWebUrl() {
        return isChinese() ? OFFICE_WEB_CHINESE : OFFICE_WEB_ENGLISH;
    }

    public String getHtml() {
        return isChinese() ? AGREEMENT_CHINESE : AGREEMENT_ENGLISH;
    }

    public int[] getGuideDrawbleResId() {
        int[] iArr = {R.mipmap.guide_page1, R.mipmap.guide_page2, R.mipmap.guide_page3, R.mipmap.guide_page4};
        if (!isChinese()) {
            return getDisplayLanguage().equalsIgnoreCase("polski") ? new int[]{R.mipmap.guide_page1_en, R.mipmap.guide_page2_polski, R.mipmap.guide_page3_polski, R.mipmap.guide_page4_polski} : getDisplayLanguage().equalsIgnoreCase("français") ? new int[]{R.mipmap.guide_page1_fr, R.mipmap.guide_page2_fr, R.mipmap.guide_page3_fr, R.mipmap.guide_page4_fr} : getDisplayLanguage().equalsIgnoreCase("español") ? new int[]{R.mipmap.guide_page1_es, R.mipmap.guide_page2_es, R.mipmap.guide_page3_es, R.mipmap.guide_page4_es} : getDisplayLanguage().equalsIgnoreCase("Türkçe") ? new int[]{R.mipmap.guide_page1_tr, R.mipmap.guide_page2_tr, R.mipmap.guide_page3_tr, R.mipmap.guide_page4_tr} : new int[]{R.mipmap.guide_page1_en, R.mipmap.guide_page2_en, R.mipmap.guide_page3_en, R.mipmap.guide_page4_en};
        }
        return iArr;
    }

    public int[] getDoundBluetoothDrawbleResId() {
        int[] iArr = {R.mipmap.open_ble_image, R.mipmap.bound_device_search};
        if (!isChinese()) {
            return getDisplayLanguage().equalsIgnoreCase("polski") ? new int[]{R.mipmap.open_ble_image_polski, R.mipmap.bound_device_search_polski} : getDisplayLanguage().equalsIgnoreCase("français") ? new int[]{R.mipmap.open_ble_image_fr, R.mipmap.bound_device_search_fr} : getDisplayLanguage().equalsIgnoreCase("español") ? new int[]{R.mipmap.open_ble_image_es, R.mipmap.bound_device_search_es} : getDisplayLanguage().equalsIgnoreCase("Türkçe") ? new int[]{R.mipmap.open_ble_image_tr, R.mipmap.bound_device_search_tr} : getDisplayLanguage().equalsIgnoreCase("한국어") ? new int[]{R.mipmap.open_ble_image_ko, R.mipmap.bound_device_search_ko} : new int[]{R.mipmap.open_ble_image_en, R.mipmap.bound_device_search_en};
        }
        return iArr;
    }

    public int getRoleDataEmptyDrawbleResId() {
        int i = R.mipmap.dynamic_empty_data_bg;
        if (isChinese()) {
            return i;
        }
        if (getDisplayLanguage().equalsIgnoreCase("polski")) {
            return R.mipmap.dynamic_empty_data_bg_polski;
        }
        if (getDisplayLanguage().equalsIgnoreCase("français")) {
            return R.mipmap.dynamic_empty_data_bg_fr;
        }
        if (getDisplayLanguage().equalsIgnoreCase("español")) {
            return R.mipmap.dynamic_empty_data_bg_es;
        }
        if (getDisplayLanguage().equalsIgnoreCase("Türkçe")) {
            return R.mipmap.dynamic_empty_data_bg_tr;
        }
        if (getDisplayLanguage().equalsIgnoreCase("한국어")) {
            return R.mipmap.dynamic_empty_data_bg_ko;
        }
        return R.mipmap.dynamic_empty_data_bg_en;
    }

    public int getRoleEmptyDrawbleResId() {
        int i = R.mipmap.family_member_empty;
        if (isChinese()) {
            return i;
        }
        if (getDisplayLanguage().equalsIgnoreCase("polski")) {
            return R.mipmap.family_member_empty_polski;
        }
        if (getDisplayLanguage().equalsIgnoreCase("français")) {
            return R.mipmap.family_member_empty_fr;
        }
        if (getDisplayLanguage().equalsIgnoreCase("español")) {
            return R.mipmap.family_member_empty_es;
        }
        if (getDisplayLanguage().equalsIgnoreCase("Türkçe")) {
            return R.mipmap.family_member_empty_tr;
        }
        if (getDisplayLanguage().equalsIgnoreCase("한국어")) {
            return R.mipmap.family_member_empty_ko;
        }
        return R.mipmap.family_member_empty_en;
    }

    public boolean isTurkey() {
        return getDisplayLanguage().equalsIgnoreCase("Türkçe");
    }

    public boolean isChinese() {
        return this.context.getResources().getConfiguration().locale.getDisplayLanguage().equals(Locale.CHINESE.getDisplayLanguage());
    }

    public boolean isJp() {
        return this.context.getResources().getConfiguration().locale.getDisplayLanguage().equals(Locale.JAPAN.getDisplayLanguage());
    }

    public boolean isKo() {
        return this.context.getResources().getConfiguration().locale.getDisplayLanguage().equals(Locale.KOREA.getDisplayLanguage());
    }

    public boolean isRussia() {
        return this.context.getResources().getConfiguration().locale.getDisplayLanguage().equals("русский");
    }

    public String getDisplayLanguage() {
        return this.context.getResources().getConfiguration().locale.getDisplayLanguage();
    }

    public boolean isDanish() {
        return getDisplayLanguage().equals("Dansk");
    }
}
