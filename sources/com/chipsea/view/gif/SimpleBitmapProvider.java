package com.chipsea.view.gif;

import android.graphics.Bitmap;
import com.chipsea.view.gif.GifDecoder;

/* loaded from: classes.dex */
final class SimpleBitmapProvider implements GifDecoder.BitmapProvider {
    @Override // com.chipsea.view.gif.GifDecoder.BitmapProvider
    public void release(byte[] bArr) {
    }

    @Override // com.chipsea.view.gif.GifDecoder.BitmapProvider
    public void release(int[] iArr) {
    }

    @Override // com.chipsea.view.gif.GifDecoder.BitmapProvider
    public Bitmap obtain(int i, int i2, Bitmap.Config config) {
        return Bitmap.createBitmap(i, i2, config);
    }

    @Override // com.chipsea.view.gif.GifDecoder.BitmapProvider
    public void release(Bitmap bitmap) {
        bitmap.recycle();
    }

    @Override // com.chipsea.view.gif.GifDecoder.BitmapProvider
    public byte[] obtainByteArray(int i) {
        return new byte[i];
    }

    @Override // com.chipsea.view.gif.GifDecoder.BitmapProvider
    public int[] obtainIntArray(int i) {
        return new int[i];
    }
}
