package com.chipsea.code.util;

import android.content.Context;
import android.util.Log;
import com.fasterxml.jackson.core.util.MinimalPrettyPrinter;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

/* loaded from: classes.dex */
public class TimeUtil {
    private static final String TAG = "TimeUtil";
    public static final String TIME_FORMAT1 = "yyyy-MM-dd HH:mm:ss";

    public static String formatReportDate(Context context, String str) {
        Date date;
        try {
            date = new SimpleDateFormat(TIME_FORMAT1).parse(str);
        } catch (ParseException e) {
            e.printStackTrace();
            date = null;
        }
        String str2 = "" + dateFormatChange(str, TIME_FORMAT1, "yyyy/MM/dd HH:mm");
        if (LanguageUIUtil.getInstance(context).isChinese()) {
            return str2;
        }
        getDate(str);
        return DateFormat.getDateInstance(2, Locale.getDefault()).format(date) + "  " + dateFormatChange(str, TIME_FORMAT1, "HH:mm");
    }

    public static String getRoleSyncTime(String str) {
        return getDateForSubDay(5, -Math.abs(30), getCurDateAndTime(), TIME_FORMAT1);
    }

    public static String getGapTime(long j) {
        long j2 = j / 1000;
        long j3 = j2 / 86400;
        long j4 = j2 - (86400 * j3);
        long j5 = j4 / 3600;
        return j3 + "日" + j5 + "时" + ((j4 - (3600 * j5)) / 60) + "分钟前";
    }

    public static long getGapDays(String str, String str2) {
        Date date;
        if (str == null || str.equals("") || str2 == null || str2.equals("")) {
            return 0;
        }
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Date date2 = null;
        try {
            date = simpleDateFormat.parse(str);
            try {
                date2 = simpleDateFormat.parse(str2);
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            date = null;
        }
        return Math.abs(date.getTime() - date2.getTime()) / 86400000;
    }

    public static long compareTime(String str, String str2) {
        Date date;
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Date date2 = null;
        try {
            date = simpleDateFormat.parse(str);
            try {
                date2 = simpleDateFormat.parse(str2);
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            date = null;
        }
        return date.getTime() - date2.getTime();
    }

    public static long getGapWeeks(String str, String str2) {
        return getGapDays(str, str2) / 7;
    }

    public static long getGapMoths(String str, String str2) {
        return getGapDays(str, str2) / 30;
    }

    public static long getGapYears(String str, String str2) {
        return getGapDays(str, str2) / 365;
    }

    public static String dateFormatChange(String str, String str2, String str3) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(str2, Locale.getDefault());
        try {
            return new SimpleDateFormat(str3, Locale.getDefault()).format(simpleDateFormat.parse(str));
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String dataChange(String str) {
        String[] split = str.split("");
        String replace = split[0].replace("-", "/");
        String[] split2 = split[1].split(":");
        return replace + MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR + (split2[0] + ":" + split2[1]);
    }

    public static String getCurrentTime(String str) {
        return new SimpleDateFormat(str, Locale.getDefault()).format(new Date(System.currentTimeMillis()));
    }

    public static int getQuarterWeekIndex(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
            int i = instance.get(2) + 1;
            if (!(i == 1 || i == 2 || i == 3)) {
                if (!(i == 4 || i == 5 || i == 6)) {
                    if (!(i == 7 || i == 8 || i == 9)) {
                        if (i != 10 && i != 11 && i != 12) {
                            return -1;
                        }
                        long gapDays = getGapDays(str, getWeekDateRange(instance.get(1) + "-10-01")[1]);
                        if (gapDays >= 0) {
                            return (int) (gapDays / 7);
                        }
                        return -1;
                    }
                    long gapDays2 = getGapDays(str, getWeekDateRange(instance.get(1) + "-07-01")[1]);
                    if (gapDays2 >= 0) {
                        return (int) (gapDays2 / 7);
                    }
                    return -1;
                }
                long gapDays3 = getGapDays(getWeekDateRange(instance.get(1) + "-04-01")[1], str);
                if (gapDays3 >= 0) {
                    return (int) (gapDays3 / 7);
                }
                return -1;
            }
            long gapDays4 = getGapDays(getWeekDateRange(instance.get(1) + "-01-01")[1], str);
            if (gapDays4 >= 0) {
                return (int) (gapDays4 / 7);
            }
            return -1;
        } catch (ParseException e) {
            e.printStackTrace();
            return -1;
        }
    }

    public static int getWeekInyear(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
            return instance.get(3);
        } catch (ParseException e) {
            e.printStackTrace();
            return 1;
        }
    }

    public static ArrayList<String> getMonthDateInYear(String str) {
        ArrayList<String> arrayList = new ArrayList<>();
        String str2 = str + "-01-01";
        int i = 0;
        while (i < 12) {
            String dateForSubDay = getDateForSubDay(2, 1, str2, "yyyy-MM-dd");
            arrayList.add(dateFormatChange(str2, "yyyy-MM-dd", "MM月dd日") + "~" + dateFormatChange(getDateForSubDay(5, -1, dateForSubDay, "yyyy-MM-dd"), "yyyy-MM-dd", "MM月dd日"));
            i++;
            str2 = dateForSubDay;
        }
        return arrayList;
    }

    public static int getDaysWithDate(String str) {
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).parse(str));
            instance.set(1, instance.get(1));
            instance.set(2, instance.get(2));
            instance.set(5, 1);
            instance.roll(5, -1);
            return instance.get(5);
        } catch (ParseException e) {
            e.printStackTrace();
            return 30;
        }
    }

    public static int getDaysByYearMonth(int i, int i2) {
        Calendar instance = Calendar.getInstance();
        instance.set(1, i);
        instance.set(2, i2 - 1);
        instance.set(5, 1);
        instance.roll(5, -1);
        return instance.get(5);
    }

    public static ArrayList<String> getWeekDateInYear(String str) {
        ArrayList<String> arrayList = new ArrayList<>();
        String str2 = str + "-01-01";
        int week = getWeek(str2);
        String dateForSubDay = getDateForSubDay(5, -(week - 1), str2, "yyyy-MM-dd");
        String dateForSubDay2 = getDateForSubDay(6, 7 - week, str2, "yyyy-MM-dd");
        arrayList.add(dateFormatChange(dateForSubDay, "yyyy-MM-dd", "MM月dd日") + "~" + dateFormatChange(dateForSubDay2, "yyyy-MM-dd", "MM月dd日"));
        String str3 = "";
        for (int i = 0; i < 365; i++) {
            int i2 = i % 7;
            if (i2 == 0) {
                str3 = getDateForSubDay(6, 1, dateForSubDay2, "yyyy-MM-dd");
            }
            if (i2 == 6) {
                dateForSubDay2 = getDateForSubDay(6, 7, dateForSubDay2, "yyyy-MM-dd");
                arrayList.add(dateFormatChange(str3, "yyyy-MM-dd", "MM月dd日") + "~" + dateFormatChange(dateForSubDay2, "yyyy-MM-dd", "MM月dd日"));
            }
        }
        return arrayList;
    }

    public static ArrayList<String> getQuarterDateInYear(String str) {
        ArrayList<String> arrayList = new ArrayList<>();
        String str2 = str + "-01-01";
        int i = 0;
        while (i < 4) {
            String dateForSubDay = getDateForSubDay(2, 3, str2, "yyyy-MM-dd");
            arrayList.add(dateFormatChange(str2, "yyyy-MM-dd", "MM月dd日") + "~" + dateFormatChange(getDateForSubDay(5, -1, dateForSubDay, "yyyy-MM-dd"), "yyyy-MM-dd", "MM月dd日"));
            i++;
            str2 = dateForSubDay;
        }
        return arrayList;
    }

    public static String[] getQuarterDateRange(String str) {
        Object obj;
        Object obj2;
        Object obj3;
        Object obj4;
        String[] strArr = new String[2];
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
            int i = instance.get(1);
            int i2 = instance.get(2) + 1;
            if (i2 == 1 || i2 == 2 || i2 == 3) {
                strArr[0] = i + "-01-01";
                int daysByYearMonth = getDaysByYearMonth(i, 3);
                StringBuilder append = new StringBuilder().append(i).append("-03-");
                if (daysByYearMonth < 10) {
                    obj = "0" + daysByYearMonth;
                } else {
                    obj = Integer.valueOf(daysByYearMonth);
                }
                strArr[1] = append.append(obj).toString();
            } else if (i2 == 4 || i2 == 5 || i2 == 6) {
                strArr[0] = i + "-04-01";
                int daysByYearMonth2 = getDaysByYearMonth(i, 6);
                StringBuilder append2 = new StringBuilder().append(i).append("-06-");
                if (daysByYearMonth2 < 10) {
                    obj2 = "0" + daysByYearMonth2;
                } else {
                    obj2 = Integer.valueOf(daysByYearMonth2);
                }
                strArr[1] = append2.append(obj2).toString();
            } else if (i2 == 7 || i2 == 8 || i2 == 9) {
                strArr[0] = i + "-07-01";
                int daysByYearMonth3 = getDaysByYearMonth(i, 9);
                StringBuilder append3 = new StringBuilder().append(i).append("-09-");
                if (daysByYearMonth3 < 10) {
                    obj3 = "0" + daysByYearMonth3;
                } else {
                    obj3 = Integer.valueOf(daysByYearMonth3);
                }
                strArr[1] = append3.append(obj3).toString();
            } else if (i2 == 10 || i2 == 11 || i2 == 12) {
                strArr[0] = i + "-10-01";
                int daysByYearMonth4 = getDaysByYearMonth(i, 12);
                StringBuilder append4 = new StringBuilder().append(i).append("-12-");
                if (daysByYearMonth4 < 10) {
                    obj4 = "0" + daysByYearMonth4;
                } else {
                    obj4 = Integer.valueOf(daysByYearMonth4);
                }
                strArr[1] = append4.append(obj4).toString();
            }
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return strArr;
    }

    public static String[] getMonthDateRange(String str) {
        int daysWithDate = getDaysWithDate(str);
        String dateFormatChange = dateFormatChange(str, "yyyy-MM-dd", "yyyy-MM");
        return new String[]{dateFormatChange + "-01", dateFormatChange + "-" + daysWithDate};
    }

    public static String[] getWeekDateRange(String str) {
        int week = getWeek(str);
        return new String[]{getDateForSubDay(5, -(week - 1), str, "yyyy-MM-dd"), getDateForSubDay(6, 7 - week, str, "yyyy-MM-dd")};
    }

    public static String getSyncMonth(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(TIME_FORMAT1, Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
        } catch (ParseException e) {
            e.printStackTrace();
        }
        instance.add(2, -2);
        return new SimpleDateFormat(TIME_FORMAT1, Locale.getDefault()).format(instance.getTime());
    }

    public static String minusOneDay(String str) {
        return getDateForSubDay(5, -1, str, "yyyy-MM-dd");
    }

    public static String minusDay(String str, int i) {
        return getDateForSubDay(5, -i, str, "yyyy-MM-dd");
    }

    public static String addOneDay(String str) {
        return getDateForSubDay(5, 1, str, "yyyy-MM-dd");
    }

    public static int getCurWeekIndex() {
        Calendar instance = Calendar.getInstance();
        instance.setTime(new Date());
        return instance.get(3) - 1;
    }

    public static int getCurMonthIndex() {
        Calendar instance = Calendar.getInstance();
        instance.setTime(new Date());
        return instance.get(2);
    }

    public static int getCurQuarterIndex() {
        Calendar instance = Calendar.getInstance();
        instance.setTime(new Date());
        return instance.get(2) / 3;
    }

    public static int getWeek(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return instance.get(7);
    }

    public static int[] getDate(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return new int[]{instance.get(5), instance.get(2), instance.get(1)};
    }

    public static int getCurrentMonthDay() {
        Calendar instance = Calendar.getInstance();
        instance.set(5, 1);
        instance.roll(5, -1);
        return instance.get(5);
    }

    public static String getDateForSubDay(int i, int i2, String str, String str2) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Calendar instance = Calendar.getInstance();
        try {
            instance.setTime(simpleDateFormat.parse(str));
        } catch (ParseException e) {
            e.printStackTrace();
        }
        instance.add(i, i2);
        return new SimpleDateFormat(str2, Locale.getDefault()).format(instance.getTime());
    }

    public static boolean isSameWeek(String str, String str2) {
        Date date;
        Calendar instance;
        Calendar instance2;
        Exception e;
        if (!str.equals("") && !str2.equals("")) {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
            Date date2 = null;
            try {
                date = simpleDateFormat.parse(str);
            } catch (Exception e2) {
                e = e2;
                date = null;
            }
            try {
                date2 = simpleDateFormat.parse(str2);
            } catch (Exception e3) {
                e = e3;
                e.printStackTrace();
                instance = Calendar.getInstance();
                instance2 = Calendar.getInstance();
                instance.setTime(date);
                instance2.setTime(date2);
                if (instance.get(1) - instance2.get(1) != 0) {
                }
                return false;
            }
            instance = Calendar.getInstance();
            instance2 = Calendar.getInstance();
            instance.setTime(date);
            instance2.setTime(date2);
            if (instance.get(1) - instance2.get(1) != 0 && instance.get(3) == instance2.get(3)) {
                return true;
            }
        }
        return false;
    }

    public static boolean isSameMonth(String str, String str2) {
        Date date;
        Calendar instance;
        Calendar instance2;
        Exception e;
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        Date date2 = null;
        try {
            date = simpleDateFormat.parse(str);
        } catch (Exception e2) {
            e = e2;
            date = null;
        }
        try {
            date2 = simpleDateFormat.parse(str2);
        } catch (Exception e3) {
            e = e3;
            e.printStackTrace();
            instance = Calendar.getInstance();
            instance2 = Calendar.getInstance();
            instance.setTime(date);
            instance2.setTime(date2);
            return instance.get(1) - instance2.get(1) != 0 ? false : false;
        }
        instance = Calendar.getInstance();
        instance2 = Calendar.getInstance();
        instance.setTime(date);
        instance2.setTime(date2);
        if (instance.get(1) - instance2.get(1) != 0 && instance.get(2) == instance2.get(2)) {
            return true;
        }
    }

    /* JADX WARNING: Removed duplicated region for block: B:11:0x0036  */
    /* JADX WARNING: Removed duplicated region for block: B:14:0x0043 A[ORIG_RETURN, RETURN] */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public static boolean isSameQuarter(java.lang.String r3, java.lang.String r4) {
        /*
            java.text.SimpleDateFormat r0 = new java.text.SimpleDateFormat
            java.util.Locale r1 = java.util.Locale.getDefault()
            java.lang.String r2 = "yyyy-MM-dd"
            r0.<init>(r2, r1)
            r1 = 0
            java.util.Date r3 = r0.parse(r3)     // Catch: Exception -> 0x0017
            java.util.Date r1 = r0.parse(r4)     // Catch: Exception -> 0x0015
            goto L_0x001c
        L_0x0015:
            r4 = move-exception
            goto L_0x0019
        L_0x0017:
            r4 = move-exception
            r3 = r1
        L_0x0019:
            r4.printStackTrace()
        L_0x001c:
            java.util.Calendar r4 = java.util.Calendar.getInstance()
            java.util.Calendar r0 = java.util.Calendar.getInstance()
            r4.setTime(r3)
            r0.setTime(r1)
            r3 = 1
            int r1 = r4.get(r3)
            int r2 = r0.get(r3)
            int r1 = r1 - r2
            if (r1 != 0) goto L_0x0043
            r1 = 2
            int r4 = r4.get(r1)
            int r0 = r0.get(r1)
            int r0 = r0 - r4
            if (r0 > 0) goto L_0x0043
            return r3
        L_0x0043:
            r3 = 0
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.util.TimeUtil.isSameQuarter(java.lang.String, java.lang.String):boolean");
    }

    public static String getCurDateAndTime() {
        return new SimpleDateFormat(TIME_FORMAT1, Locale.getDefault()).format(new Date(System.currentTimeMillis()));
    }

    public static String parseTimes(long j) {
        return new SimpleDateFormat(TIME_FORMAT1, Locale.getDefault()).format(new Date(j));
    }

    public static String parseTimes(long j, String str) {
        return new SimpleDateFormat(str, Locale.getDefault()).format(new Date(j));
    }

    public static String getCurDate() {
        return new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).format(new Date(System.currentTimeMillis()));
    }

    public static int getAgeThroughBirthday(String str) {
        return Integer.valueOf(getCurDate().substring(0, 4)).intValue() - Integer.valueOf(str.substring(0, 4)).intValue();
    }

    public static long getTimestamp(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(TIME_FORMAT1);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone("GMT+8"));
        Date date = new Date();
        try {
            date = simpleDateFormat.parse(str);
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return date.getTime();
    }

    public static String dateTimeChange(Date date) {
        Calendar instance = Calendar.getInstance();
        instance.setTime(date);
        String str = instance.get(1) + "-" + getMonth(instance.get(2) + 1) + "-" + getDay(instance.get(5)) + MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR + getHour(instance.get(11)) + ":" + getMinute(instance.get(12)) + ":" + getSecond(instance.get(13));
        Log.i(TAG, "createDate2:" + str);
        return str;
    }

    private static String getSecond(int i) {
        if (i < 10) {
            return "0" + i;
        }
        return i + "";
    }

    private static String getMinute(int i) {
        if (i < 10) {
            return "0" + i;
        }
        return i + "";
    }

    private static String getHour(int i) {
        if (i < 10) {
            return "0" + i;
        }
        return i + "";
    }

    private static String getDay(int i) {
        if (i < 10) {
            return "0" + i;
        }
        return i + "";
    }

    private static String getMonth(int i) {
        if (i < 10) {
            return "0" + i;
        }
        return i + "";
    }
}
