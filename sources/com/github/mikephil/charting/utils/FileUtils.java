package com.github.mikephil.charting.utils;

import android.content.res.AssetManager;
import android.os.Environment;
import android.util.Log;
import com.bumptech.glide.load.Key;
import com.github.mikephil.charting.data.BarEntry;
import com.github.mikephil.charting.data.Entry;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class FileUtils {
    private static final String LOG = "MPChart-FileUtils";

    public static List<Entry> loadEntriesFromFile(String str) {
        File file = new File(Environment.getExternalStorageDirectory(), str);
        ArrayList arrayList = new ArrayList();
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                String[] split = readLine.split("#");
                if (split.length <= 2) {
                    arrayList.add(new Entry(Float.parseFloat(split[0]), Integer.parseInt(split[1])));
                } else {
                    int length = split.length - 1;
                    float[] fArr = new float[length];
                    for (int i = 0; i < length; i++) {
                        fArr[i] = Float.parseFloat(split[i]);
                    }
                    arrayList.add(new BarEntry(fArr, Integer.parseInt(split[split.length - 1])));
                }
            }
        } catch (IOException e) {
            Log.e(LOG, e.toString());
        }
        return arrayList;
    }

    public static List<Entry> loadEntriesFromAssets(AssetManager assetManager, String str) {
        ArrayList arrayList;
        String str2;
        BufferedReader bufferedReader;
        Throwable th;
        IOException e;
        BufferedReader bufferedReader2;
        try {
            str2 = LOG;
            arrayList = new ArrayList();
            bufferedReader = null;
            try {
                try {
                    bufferedReader2 = new BufferedReader(new InputStreamReader(assetManager.open(str), Key.STRING_CHARSET_NAME));
                } catch (IOException e2) {
                    e = e2;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e3) {
            Log.e(str2, e3.toString());
        }
        try {
            for (String readLine = bufferedReader2.readLine(); readLine != null; readLine = bufferedReader2.readLine()) {
                String[] split = readLine.split("#");
                if (split.length <= 2) {
                    arrayList.add(new Entry(Float.parseFloat(split[0]), Integer.parseInt(split[1])));
                } else {
                    int length = split.length - 1;
                    float[] fArr = new float[length];
                    for (int i = 0; i < length; i++) {
                        fArr[i] = Float.parseFloat(split[i]);
                    }
                    arrayList.add(new BarEntry(fArr, Integer.parseInt(split[split.length - 1])));
                }
            }
            bufferedReader2.close();
        } catch (IOException e4) {
            e = e4;
            bufferedReader = bufferedReader2;
            Log.e(str2, e.toString());
            if (bufferedReader != null) {
                bufferedReader.close();
            }
            return arrayList;
        } catch (Throwable th3) {
            th = th3;
            bufferedReader = bufferedReader2;
            if (bufferedReader != null) {
                try {
                    bufferedReader.close();
                } catch (IOException e5) {
                    Log.e(str2, e5.toString());
                }
            }
            throw th;
        }
        return arrayList;
    }

    public static void saveToSdCard(List<Entry> list, String str) {
        File file = new File(Environment.getExternalStorageDirectory(), str);
        if (!file.exists()) {
            try {
                file.createNewFile();
            } catch (IOException e) {
                Log.e(LOG, e.toString());
            }
        }
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file, true));
            for (Entry entry : list) {
                bufferedWriter.append((CharSequence) (entry.getVal() + "#" + entry.getXIndex()));
                bufferedWriter.newLine();
            }
            bufferedWriter.close();
        } catch (IOException e2) {
            Log.e(LOG, e2.toString());
        }
    }

    /* JADX DEBUG: Multi-variable search result rejected for r2v11, resolved type: float */
    /* JADX WARN: Multi-variable type inference failed */
    public static List<BarEntry> loadBarEntriesFromAssets(AssetManager assetManager, String str) {
        Throwable th;
        BufferedReader bufferedReader;
        String str2;
        ArrayList arrayList;
        BufferedReader bufferedReader2;
        IOException e;
        BufferedReader bufferedReader3;
        BufferedReader bufferedReader4;
        try {
            try {
                str2 = LOG;
                arrayList = new ArrayList();
                bufferedReader2 = null;
                bufferedReader4 = null;
                try {
                    bufferedReader3 = new BufferedReader(new InputStreamReader(assetManager.open(str), Key.STRING_CHARSET_NAME));
                } catch (IOException e2) {
                    e = e2;
                }
            } catch (IOException e3) {
                Log.e(str2, e3.toString());
                bufferedReader = bufferedReader;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            String readLine = bufferedReader3.readLine();
            while (readLine != null) {
                String[] split = readLine.split("#");
                float parseFloat = Float.parseFloat(split[0]);
                arrayList.add(new BarEntry(parseFloat, Integer.parseInt(split[1])));
                readLine = bufferedReader3.readLine();
                bufferedReader4 = parseFloat;
            }
            bufferedReader3.close();
            bufferedReader = bufferedReader4;
        } catch (IOException e4) {
            e = e4;
            bufferedReader2 = bufferedReader3;
            Log.e(str2, e.toString());
            bufferedReader = bufferedReader2;
            if (bufferedReader2 != null) {
                bufferedReader2.close();
                bufferedReader = bufferedReader2;
            }
            return arrayList;
        } catch (Throwable th3) {
            th = th3;
            bufferedReader = bufferedReader3;
            if (bufferedReader != null) {
                try {
                    bufferedReader.close();
                } catch (IOException e5) {
                    Log.e(str2, e5.toString());
                }
            }
            throw th;
        }
        return arrayList;
    }
}
