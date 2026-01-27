package com.chipsea.view.gif;

import android.graphics.Bitmap;
import android.os.Build;
import android.util.Log;
import com.chipsea.btlib.model.DataType;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.Iterator;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class GifDecoder {
    private static final int BYTES_PER_INTEGER = 4;
    private static final int DISPOSAL_BACKGROUND = 2;
    private static final int DISPOSAL_NONE = 1;
    private static final int DISPOSAL_PREVIOUS = 3;
    private static final int DISPOSAL_UNSPECIFIED = 0;
    private static final int INITIAL_FRAME_POINTER = -1;
    private static final int MAX_STACK_SIZE = 4096;
    private static final int NULL_CODE = -1;
    static final int STATUS_FORMAT_ERROR = 1;
    static final int STATUS_OK = 0;
    static final int STATUS_OPEN_ERROR = 2;
    static final int STATUS_PARTIAL_DECODE = 3;
    private static final String TAG = "GifDecoder";
    private static final int WORK_BUFFER_SIZE = 16384;
    private int[] act;
    private BitmapProvider bitmapProvider;
    private byte[] block;
    private int downsampledHeight;
    private int downsampledWidth;
    private int framePointer;
    private GifHeader header;
    private boolean isFirstFrameTransparent;
    private byte[] mainPixels;
    private int[] mainScratch;
    private GifHeaderParser parser;
    private byte[] pixelStack;
    private short[] prefix;
    private Bitmap previousImage;
    private ByteBuffer rawData;
    private int sampleSize;
    private boolean savePrevious;
    private int status;
    private byte[] suffix;
    private byte[] workBuffer;
    private int workBufferPosition;
    private int workBufferSize;

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface BitmapProvider {
        Bitmap obtain(int i, int i2, Bitmap.Config config);

        byte[] obtainByteArray(int i);

        int[] obtainIntArray(int i);

        void release(Bitmap bitmap);

        void release(byte[] bArr);

        void release(int[] iArr);
    }

    GifDecoder(BitmapProvider bitmapProvider, GifHeader gifHeader, ByteBuffer byteBuffer) {
        this(bitmapProvider, gifHeader, byteBuffer, 1);
    }

    GifDecoder(BitmapProvider bitmapProvider, GifHeader gifHeader, ByteBuffer byteBuffer, int i) {
        this(bitmapProvider);
        setData(gifHeader, byteBuffer, i);
    }

    GifDecoder(BitmapProvider bitmapProvider) {
        this.workBufferSize = 0;
        this.workBufferPosition = 0;
        this.bitmapProvider = bitmapProvider;
        this.header = new GifHeader();
    }

    /* access modifiers changed from: package-private */
    public GifDecoder() {
        this(new SimpleBitmapProvider());
    }

    /* access modifiers changed from: package-private */
    public int getWidth() {
        return this.header.width;
    }

    /* access modifiers changed from: package-private */
    public int getHeight() {
        return this.header.height;
    }

    ByteBuffer getData() {
        return this.rawData;
    }

    int getStatus() {
        return this.status;
    }

    /* access modifiers changed from: package-private */
    public void advance() {
        this.framePointer = (this.framePointer + 1) % this.header.frameCount;
    }

    int getDelay(int i) {
        if (i < 0 || i >= this.header.frameCount) {
            return -1;
        }
        return this.header.frames.get(i).delay;
    }

    /* access modifiers changed from: package-private */
    public int getNextDelay() {
        int i;
        if (this.header.frameCount <= 0 || (i = this.framePointer) < 0) {
            return 0;
        }
        return getDelay(i);
    }

    /* access modifiers changed from: package-private */
    public int getFrameCount() {
        return this.header.frameCount;
    }

    int getCurrentFrameIndex() {
        return this.framePointer;
    }

    void resetFrameIndex() {
        this.framePointer = -1;
    }

    int getLoopCount() {
        return this.header.loopCount;
    }

    int getByteSize() {
        return this.rawData.limit() + this.mainPixels.length + (this.mainScratch.length * 4);
    }

    /* access modifiers changed from: package-private */
    public synchronized Bitmap getNextFrame() {
        GifFrame gifFrame;
        if (this.header.frameCount <= 0 || this.framePointer < 0) {
            String str = TAG;
            if (Log.isLoggable(str, 3)) {
                Log.d(str, "unable to decode frame, frameCount=" + this.header.frameCount + " framePointer=" + this.framePointer);
            }
            this.status = 1;
        }
        int i = this.status;
        if (!(i == 1 || i == 2)) {
            int i2 = 0;
            this.status = 0;
            GifFrame gifFrame2 = this.header.frames.get(this.framePointer);
            int i3 = this.framePointer - 1;
            if (i3 >= 0) {
                gifFrame = this.header.frames.get(i3);
            } else {
                gifFrame = this.header.frames.get(getFrameCount() - 1);
            }
            int i4 = this.header.bgColor;
            if (gifFrame2.lct == null) {
                this.act = this.header.gct;
            } else {
                this.act = gifFrame2.lct;
                if (this.header.bgIndex == gifFrame2.transIndex) {
                    this.header.bgColor = 0;
                }
            }
            if (gifFrame2.transparency) {
                int i5 = this.act[gifFrame2.transIndex];
                this.act[gifFrame2.transIndex] = 0;
                i2 = i5;
            }
            if (this.act == null) {
                String str2 = TAG;
                if (Log.isLoggable(str2, 3)) {
                    Log.d(str2, "No Valid Color Table");
                }
                this.status = 1;
                return null;
            }
            Bitmap pixels = setPixels(gifFrame2, gifFrame);
            if (gifFrame2.transparency) {
                this.act[gifFrame2.transIndex] = i2;
            }
            this.header.bgColor = i4;
            return pixels;
        }
        String str3 = TAG;
        if (Log.isLoggable(str3, 3)) {
            Log.d(str3, "Unable to decode frame, status=" + this.status);
        }
        return null;
    }

    int read(InputStream inputStream, int i) {
        if (inputStream != null) {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(i > 0 ? i + 4096 : 16384);
                byte[] bArr = new byte[16384];
                while (true) {
                    int read = inputStream.read(bArr, 0, 16384);
                    if (read == -1) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                byteArrayOutputStream.flush();
                read(byteArrayOutputStream.toByteArray());
            } catch (IOException e) {
                Log.w(TAG, "Error reading data from stream", e);
            }
        } else {
            this.status = 2;
        }
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException e2) {
                Log.w(TAG, "Error closing stream", e2);
            }
        }
        return this.status;
    }

    void clear() {
        this.header = null;
        byte[] bArr = this.mainPixels;
        if (bArr != null) {
            this.bitmapProvider.release(bArr);
        }
        int[] iArr = this.mainScratch;
        if (iArr != null) {
            this.bitmapProvider.release(iArr);
        }
        Bitmap bitmap = this.previousImage;
        if (bitmap != null) {
            this.bitmapProvider.release(bitmap);
        }
        this.previousImage = null;
        this.rawData = null;
        this.isFirstFrameTransparent = false;
        byte[] bArr2 = this.block;
        if (bArr2 != null) {
            this.bitmapProvider.release(bArr2);
        }
        byte[] bArr3 = this.workBuffer;
        if (bArr3 != null) {
            this.bitmapProvider.release(bArr3);
        }
    }

    synchronized void setData(GifHeader gifHeader, byte[] bArr) {
        setData(gifHeader, ByteBuffer.wrap(bArr));
    }

    synchronized void setData(GifHeader gifHeader, ByteBuffer byteBuffer) {
        setData(gifHeader, byteBuffer, 1);
    }

    synchronized void setData(GifHeader gifHeader, ByteBuffer byteBuffer, int i) {
        if (i > 0) {
            int highestOneBit = Integer.highestOneBit(i);
            this.status = 0;
            this.header = gifHeader;
            this.isFirstFrameTransparent = false;
            this.framePointer = -1;
            ByteBuffer asReadOnlyBuffer = byteBuffer.asReadOnlyBuffer();
            this.rawData = asReadOnlyBuffer;
            asReadOnlyBuffer.position(0);
            this.rawData.order(ByteOrder.LITTLE_ENDIAN);
            this.savePrevious = false;
            Iterator<GifFrame> it = gifHeader.frames.iterator();
            while (true) {
                if (it.hasNext()) {
                    if (it.next().dispose == 3) {
                        this.savePrevious = true;
                        break;
                    }
                } else {
                    break;
                }
            }
            this.sampleSize = highestOneBit;
            this.mainPixels = this.bitmapProvider.obtainByteArray(gifHeader.width * gifHeader.height);
            this.mainScratch = this.bitmapProvider.obtainIntArray((gifHeader.width / highestOneBit) * (gifHeader.height / highestOneBit));
            this.downsampledWidth = gifHeader.width / highestOneBit;
            this.downsampledHeight = gifHeader.height / highestOneBit;
        } else {
            throw new IllegalArgumentException("Sample size must be >=0, not: " + i);
        }
    }

    private GifHeaderParser getHeaderParser() {
        if (this.parser == null) {
            this.parser = new GifHeaderParser();
        }
        return this.parser;
    }

    /* access modifiers changed from: package-private */
    public synchronized int read(byte[] bArr) {
        GifHeader parseHeader = getHeaderParser().setData(bArr).parseHeader();
        this.header = parseHeader;
        if (bArr != null) {
            setData(parseHeader, bArr);
        }
        return this.status;
    }

    private Bitmap setPixels(GifFrame gifFrame, GifFrame gifFrame2) {
        int i;
        Bitmap bitmap;
        int i2;
        int[] iArr = this.mainScratch;
        int i3 = 3;
        int i4 = 2;
        int i5 = 0;
        if (gifFrame2 != null && gifFrame2.dispose > 0) {
            if (gifFrame2.dispose == 2) {
                if (!gifFrame.transparency) {
                    i2 = this.header.bgColor;
                } else {
                    if (this.framePointer == 0) {
                        this.isFirstFrameTransparent = true;
                    }
                    i2 = 0;
                }
                Arrays.fill(iArr, i2);
            } else if (gifFrame2.dispose == 3 && (bitmap = this.previousImage) != null) {
                int i6 = this.downsampledWidth;
                bitmap.getPixels(iArr, 0, i6, 0, 0, i6, this.downsampledHeight);
            }
        }
        decodeBitmapData(gifFrame);
        int i7 = gifFrame.ih / this.sampleSize;
        int i8 = gifFrame.iy / this.sampleSize;
        int i9 = gifFrame.iw / this.sampleSize;
        int i10 = gifFrame.ix / this.sampleSize;
        int i11 = 8;
        boolean z = this.framePointer == 0;
        int i12 = 0;
        int i13 = 1;
        while (i5 < i7) {
            if (gifFrame.interlace) {
                if (i12 >= i7) {
                    i13++;
                    if (i13 == i4) {
                        i12 = 4;
                    } else if (i13 == i3) {
                        i11 = 4;
                        i12 = 2;
                    } else if (i13 == 4) {
                        i11 = 2;
                        i12 = 1;
                    }
                }
                i = i12 + i11;
            } else {
                i = i12;
                i12 = i5;
            }
            int i14 = i12 + i8;
            if (i14 < this.downsampledHeight) {
                int i15 = this.downsampledWidth;
                int i16 = i14 * i15;
                int i17 = i16 + i10;
                int i18 = i17 + i9;
                if (i16 + i15 < i18) {
                    i18 = i16 + i15;
                }
                int i19 = this.sampleSize * i5 * gifFrame.iw;
                int i20 = ((i18 - i17) * this.sampleSize) + i19;
                int i21 = i17;
                while (i21 < i18) {
                    int averageColorsNear = averageColorsNear(i19, i20, gifFrame.iw);
                    if (averageColorsNear != 0) {
                        iArr[i21] = averageColorsNear;
                    } else if (!this.isFirstFrameTransparent && z) {
                        this.isFirstFrameTransparent = true;
                    }
                    i19 += this.sampleSize;
                    i21++;
                    i7 = i7;
                }
            }
            i5++;
            i7 = i7;
            i12 = i;
            i3 = 3;
            i4 = 2;
        }
        if (this.savePrevious && (gifFrame.dispose == 0 || gifFrame.dispose == 1)) {
            if (this.previousImage == null) {
                this.previousImage = getNextBitmap();
            }
            Bitmap bitmap2 = this.previousImage;
            int i22 = this.downsampledWidth;
            bitmap2.setPixels(iArr, 0, i22, 0, 0, i22, this.downsampledHeight);
        }
        Bitmap nextBitmap = getNextBitmap();
        int i23 = this.downsampledWidth;
        nextBitmap.setPixels(iArr, 0, i23, 0, 0, i23, this.downsampledHeight);
        return nextBitmap;
    }

    private int averageColorsNear(int i, int i2, int i3) {
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        for (int i9 = i; i9 < this.sampleSize + i; i9++) {
            byte[] bArr = this.mainPixels;
            if (i9 >= bArr.length || i9 >= i2) {
                break;
            }
            int i10 = this.act[bArr[i9] & DataType.EXTEND];
            if (i10 != 0) {
                i4 += (i10 >> 24) & 255;
                i5 += (i10 >> 16) & 255;
                i6 += (i10 >> 8) & 255;
                i7 += i10 & 255;
                i8++;
            }
        }
        int i11 = i + i3;
        for (int i12 = i11; i12 < this.sampleSize + i11; i12++) {
            byte[] bArr2 = this.mainPixels;
            if (i12 >= bArr2.length || i12 >= i2) {
                break;
            }
            int i13 = this.act[bArr2[i12] & DataType.EXTEND];
            if (i13 != 0) {
                i4 += (i13 >> 24) & 255;
                i5 += (i13 >> 16) & 255;
                i6 += (i13 >> 8) & 255;
                i7 += i13 & 255;
                i8++;
            }
        }
        if (i8 == 0) {
            return 0;
        }
        return ((i4 / i8) << 24) | ((i5 / i8) << 16) | ((i6 / i8) << 8) | (i7 / i8);
    }

    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:84:0x00f7 */
    /* JADX DEBUG: Multi-variable search result rejected for r3v21, resolved type: short[] */
    /* JADX DEBUG: Multi-variable search result rejected for r2v13, resolved type: short */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARNING: Removed duplicated region for block: B:62:0x013f A[LOOP:4: B:61:0x013d->B:62:0x013f, LOOP_END] */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private void decodeBitmapData(com.chipsea.view.gif.GifFrame r27) {
        /*
        // Method dump skipped, instructions count: 377
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.gif.GifDecoder.decodeBitmapData(com.chipsea.view.gif.GifFrame):void");
    }

    private void readChunkIfNeeded() {
        if (this.workBufferSize <= this.workBufferPosition) {
            if (this.workBuffer == null) {
                this.workBuffer = this.bitmapProvider.obtainByteArray(16384);
            }
            this.workBufferPosition = 0;
            int min = Math.min(this.rawData.remaining(), 16384);
            this.workBufferSize = min;
            this.rawData.get(this.workBuffer, 0, min);
        }
    }

    private int readByte() {
        try {
            readChunkIfNeeded();
            byte[] bArr = this.workBuffer;
            int i = this.workBufferPosition;
            this.workBufferPosition = i + 1;
            return bArr[i] & DataType.EXTEND;
        } catch (Exception unused) {
            this.status = 1;
            return 0;
        }
    }

    private int readBlock() {
        int readByte = readByte();
        if (readByte > 0) {
            try {
                if (this.block == null) {
                    this.block = this.bitmapProvider.obtainByteArray(255);
                }
                int i = this.workBufferSize;
                int i2 = this.workBufferPosition;
                int i3 = i - i2;
                if (i3 >= readByte) {
                    System.arraycopy(this.workBuffer, i2, this.block, 0, readByte);
                    this.workBufferPosition += readByte;
                } else if (this.rawData.remaining() + i3 >= readByte) {
                    System.arraycopy(this.workBuffer, this.workBufferPosition, this.block, 0, i3);
                    this.workBufferPosition = this.workBufferSize;
                    readChunkIfNeeded();
                    int i4 = readByte - i3;
                    System.arraycopy(this.workBuffer, 0, this.block, i3, i4);
                    this.workBufferPosition += i4;
                } else {
                    this.status = 1;
                }
            } catch (Exception e) {
                Log.w(TAG, "Error Reading Block", e);
                this.status = 1;
            }
        }
        return readByte;
    }

    private Bitmap getNextBitmap() {
        Bitmap obtain = this.bitmapProvider.obtain(this.downsampledWidth, this.downsampledHeight, this.isFirstFrameTransparent ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
        setAlpha(obtain);
        return obtain;
    }

    private static void setAlpha(Bitmap bitmap) {
        if (Build.VERSION.SDK_INT >= 12) {
            bitmap.setHasAlpha(true);
        }
    }
}
