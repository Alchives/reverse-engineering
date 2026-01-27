package com.chipsea.btcontrol.activity;

import android.app.Activity;
import android.content.ContentResolver;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.provider.MediaStore;
import android.view.View;
import com.chipsea.code.util.FileUtil;
import com.chipsea.code.util.ImageUtil;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.view.CropImageView;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.io.File;

/* loaded from: classes.dex */
public class CropImageActivity extends Activity implements View.OnClickListener {
    private Uri imageUri = Uri.fromFile(new File(FileUtil.PICTURE_TMP_IMAGE_PATH));
    private ViewHolders mViewHolders;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_crop_image);
        init();
    }

    private void init() {
        Bitmap bitmap = null;
        ViewHolders viewHolders = new ViewHolders();
        this.mViewHolders = viewHolders;
        viewHolders.cropImageView = (CropImageView) findViewById(R.id.cropimage);
        this.mViewHolders.sure = (CustomTextView) findViewById(R.id.sure);
        this.mViewHolders.cancle = (CustomTextView) findViewById(R.id.cancle);
        this.mViewHolders.sure.setOnClickListener(this);
        this.mViewHolders.cancle.setOnClickListener(this);
        String stringExtra = getIntent().getStringExtra("picture");
        if (stringExtra != null) {
            if (stringExtra.equals("photo")) {
                Bitmap bitmapFromUri = getBitmapFromUri(this.imageUri, getContentResolver());
                int readPictureDegree = ImageUtil.readPictureDegree(FileUtil.PICTURE_TMP_IMAGE_PATH);
                if (readPictureDegree == 90 || readPictureDegree == 270) {
                    bitmap = ImageUtil.rotaingImageView(readPictureDegree, ImageUtil.zoomBitmap(bitmapFromUri, ScreenUtils.getScreenHeight(this), ScreenUtils.getScreenWidth(this)));
                } else {
                    bitmap = ImageUtil.zoomBitmap(bitmapFromUri, ScreenUtils.getScreenWidth(this), ScreenUtils.getScreenHeight(this));
                }
                bitmapFromUri.recycle();
            } else if (stringExtra.equals("ablum")) {
                bitmap = BitmapFactory.decodeFile(FileUtil.PATH_PICTURE + "/" + FileUtil.PICTURE_TMP_IMAGE_NAME);
            }
        }
        this.mViewHolders.cropImageView.setDrawable(new BitmapDrawable(getResources(), bitmap), 300, 300);
    }

    public static Bitmap getBitmapFromUri(Uri uri, ContentResolver contentResolver) {
        try {
            return MediaStore.Images.Media.getBitmap(contentResolver, uri);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolders {
        CustomTextView cancle;
        CropImageView cropImageView;
        CustomTextView sure;

        private ViewHolders() {
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Bitmap cropImage;
        if (view == this.mViewHolders.sure && (cropImage = this.mViewHolders.cropImageView.getCropImage()) != null) {
            ImageUtil.savePhotoToSDCard(ImageUtil.comp(cropImage), FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME);
            cropImage.recycle();
            setResult(-1);
        }
        finish();
    }
}
