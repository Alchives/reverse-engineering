package com.chipsea.code.util;

import java.util.Random;

/* loaded from: classes.dex */
public class RandomNumberGenerator {
    private static final int LENGTH = 8;

    public static long generateNumber() {
        int i = 10;
        int[] iArr = new int[10];
        for (int i2 = 0; i2 < 10; i2++) {
            iArr[i2] = i2;
        }
        Random random = new Random();
        int[] iArr2 = new int[8];
        for (int i3 = 0; i3 < 8; i3++) {
            int nextInt = random.nextInt(i);
            iArr2[i3] = iArr[nextInt];
            swap(nextInt, i - 1, iArr);
            i--;
        }
        String str = "";
        for (int i4 = 0; i4 < 8; i4++) {
            str = str + iArr2[i4];
        }
        return Long.parseLong(str);
    }

    private static void swap(int i, int i2, int[] iArr) {
        int i3 = iArr[i];
        iArr[i] = iArr[i2];
        iArr[i2] = i3;
    }

    public static String generateNumber2() {
        int[] iArr = new int[8];
        int i = 0;
        while (i < 8) {
            iArr[i] = new Random().nextInt(10);
            int i2 = iArr[i];
            int i3 = 0;
            while (true) {
                if (i3 >= i) {
                    break;
                } else if (iArr[i3] == i2) {
                    i--;
                    break;
                } else {
                    i3++;
                }
            }
            i++;
        }
        String str = "";
        for (int i4 = 0; i4 < 8; i4++) {
            str = str + iArr[i4];
        }
        return str;
    }
}
