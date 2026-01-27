package com.chipsea.btcontrol.fragment;

import android.content.ContentResolver;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.provider.MediaStore;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Toast;
import com.chipsea.btcontrol.activity.CropImageActivity;
import com.chipsea.btcontrol.activity.family.WeightGoalActivity;
import com.chipsea.btcontrol.adapter.AboutMeAdapter;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.newversion.view.activity.NewMainActivity;
import com.chipsea.btlib.util.WeightUnitUtil;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.listener.OnChangedListener;
import com.chipsea.code.util.FileUtil;
import com.chipsea.code.util.ImageUtil;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.RoleInfo;
import com.chipsea.mode.json.JsonRoleInfo;
import com.chipsea.view.dialog.DateSelectDialog;
import com.chipsea.view.dialog.HeadPhotoDialog;
import com.chipsea.view.dialog.HeightSelectDialog;
import com.chipsea.view.dialog.LoadDialog;
import com.chipsea.view.dialog.NickNameDialog;
import com.chipsea.view.dialog.STWeightSelectDialog;
import com.google.gson.Gson;
import com.leaone.btcontrol.main.R;
import java.io.File;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class AboutMeFragment extends LazyFragment implements View.OnClickListener, AdapterView.OnItemClickListener, ApiImplListener, OnChangedListener {
    private static final int FLAG_ABLUM = 0;
    public static final String FLAG_ABLUM_NAME = "ablum";
    private static final int FLAG_PHOTO = 1;
    public static final String FLAG_PHOTO_NAME = "photo";
    public static final String FLAG_PICTURE_INTENT = "picture";
    private static final int FLAG_RESULT = 2;
    private static final String TAG = "AboutMeFragment";
    private Uri imageUri = Uri.fromFile(new File(FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME));
    private AboutMeAdapter mAboutMeAdapter;
    private HttpsBusiness mApi;
    private DataEngine mDataEngine;
    private DateSelectDialog mDateSelectDialog;
    private HeadPhotoDialog mHeadPhotoDialog;
    private HeightSelectDialog mHeightSelectDialog;
    private LoadDialog mLoadDialog;
    private NickNameDialog mNickNameDialog;
    private STWeightSelectDialog mStWeightSelectDialog;
    private ViewHolder mViewHolder;
    private RoleInfo roleInfo;

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        ListView aboutList;
        ImageView backButton;

        private ViewHolder() {
        }
    }

    @Override // com.chipsea.btcontrol.fragment.LazyFragment, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.mParentView = layoutInflater.inflate(R.layout.fragment_about_me, viewGroup, false);
        this.instance = (NewMainActivity) getActivity();
        initView();
        return this.mParentView;
    }

    @Override // com.chipsea.btcontrol.fragment.LazyFragment, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        initValue();
    }

    @Override // com.chipsea.btcontrol.fragment.LazyFragment, androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        cancel();
    }

    private void initValue() {
        this.roleInfo = this.mDataEngine.getMainRole();
        this.mAboutMeAdapter = new AboutMeAdapter(this.instance, this.roleInfo);
        this.mViewHolder.aboutList.setAdapter((ListAdapter) this.mAboutMeAdapter);
        this.mAboutMeAdapter.setOnChangedListener(this);
        HttpsBusiness httpsBusiness = new HttpsBusiness(this.instance);
        this.mApi = httpsBusiness;
        httpsBusiness.setApiImplListener(this);
    }

    private void initView() {
        this.mDataEngine = DataEngine.getInstance(this.instance);
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.aboutList = (ListView) this.mParentView.findViewById(R.id.about_me_listview);
        this.mViewHolder.backButton = (ImageView) this.mParentView.findViewById(R.id.about_me_back);
        this.mViewHolder.backButton.setOnClickListener(this);
        this.mViewHolder.aboutList.setOnItemClickListener(this);
        this.mLoadDialog = LoadDialog.getShowDialog(this.instance);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.instance == null) {
        }
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
        if (i == 0) {
            onHeadPhotoDialog();
        } else if (i == 1) {
            onNickNameDialog();
        } else if (i == 3) {
            onDateSelectDialog();
        } else if (i == 4) {
            onHeightSelectDialog();
        } else if (i == 5) {
            if (PrefsUtil.getInstance(this.instance).getIntWeightUnit() == 1403) {
                onSTWeightSelectDialog();
            } else {
                onWeightGoal();
            }
        }
    }

    private void onWeightGoal() {
        Intent intent = new Intent(this.instance, WeightGoalActivity.class);
        intent.putExtra(RoleInfo.ROLE_KEY, this.roleInfo);
        this.instance.startActivity(intent);
        this.instance.overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
    }

    private void onSTWeightSelectDialog() {
        STWeightSelectDialog sTWeightSelectDialog = new STWeightSelectDialog(this.instance, StandardUtil.getInstance(this.instance).getWeightExchangeValue(this.roleInfo.getWeight_goal(), "", (byte) 1), STWeightSelectDialog.MODE_EDIT_TARGET_WEIGHT, this.roleInfo);
        this.mStWeightSelectDialog = sTWeightSelectDialog;
        sTWeightSelectDialog.showAtLocation(this.mViewHolder.aboutList, 80, 0, 0);
        this.mStWeightSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.fragment.AboutMeFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AboutMeFragment.this.upLoadRole("weight_goal", WeightUnitUtil.ST2KG(AboutMeFragment.this.mStWeightSelectDialog.getStValue() + ":" + ((float) AboutMeFragment.this.mStWeightSelectDialog.getLbValue())) + "");
            }
        });
    }

    private void onHeightSelectDialog() {
        int lengthUnit = this.mDataEngine.getLengthUnit();
        this.mHeightSelectDialog = null;
        HeightSelectDialog heightSelectDialog = new HeightSelectDialog(this.instance, this.roleInfo.getHeight(), lengthUnit == 1400 ? 1 : 0);
        this.mHeightSelectDialog = heightSelectDialog;
        heightSelectDialog.showAtLocation(this.mViewHolder.aboutList, 80, 0, 0);
        this.mHeightSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.fragment.AboutMeFragment.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str;
                if (AboutMeFragment.this.mHeightSelectDialog.getMode() == 1) {
                    str = AboutMeFragment.this.mHeightSelectDialog.getModeMitr() + "";
                } else {
                    str = AboutMeFragment.this.mHeightSelectDialog.getModeInch() + "";
                }
                if (!str.equals(AboutMeFragment.this.roleInfo.getHeight() + "")) {
                    AboutMeFragment.this.upLoadRole("height", str);
                }
            }
        });
    }

    private void onDateSelectDialog() {
        this.mDateSelectDialog = null;
        DateSelectDialog dateSelectDialog = new DateSelectDialog(this.instance, this.roleInfo.getBirthday());
        this.mDateSelectDialog = dateSelectDialog;
        dateSelectDialog.showAtLocation(this.mViewHolder.aboutList, 80, 0, 0);
        this.mDateSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.fragment.AboutMeFragment.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!AboutMeFragment.this.mDateSelectDialog.getDate().equals(AboutMeFragment.this.roleInfo.getBirthday())) {
                    AboutMeFragment aboutMeFragment = AboutMeFragment.this;
                    aboutMeFragment.upLoadRole("birthday", aboutMeFragment.mDateSelectDialog.getDate());
                }
            }
        });
    }

    private void onNickNameDialog() {
        if (this.mNickNameDialog == null) {
            this.mNickNameDialog = new NickNameDialog(this.instance, (int) (((float) this.mViewHolder.aboutList.getWidth()) * 0.8f), -2);
        }
        this.mNickNameDialog.setText(this.roleInfo.getNickname());
        this.mNickNameDialog.showDialog();
        this.mNickNameDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.fragment.AboutMeFragment.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str = AboutMeFragment.this.mNickNameDialog.getText() + "";
                if (!str.equals(AboutMeFragment.this.roleInfo.getNickname())) {
                    AboutMeFragment.this.upLoadRole("nickname", str);
                }
            }
        });
    }

    /* access modifiers changed from: private */
    public void upLoadRole(String str, String str2) {
        this.mLoadDialog.show();
        HttpsBusiness httpsBusiness = this.mApi;
        if (httpsBusiness != null) {
            httpsBusiness.updateRole(str, str2, this.roleInfo.getId());
        }
    }

    private void onHeadPhotoDialog() {
        if (this.mHeadPhotoDialog == null) {
            this.mHeadPhotoDialog = new HeadPhotoDialog(this.instance, (int) (((float) this.mViewHolder.aboutList.getWidth()) * 0.8f), -2);
        }
        this.mHeadPhotoDialog.showDialog();
        this.mHeadPhotoDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.fragment.AboutMeFragment.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (AboutMeFragment.this.mHeadPhotoDialog.getMode() == 0) {
                    Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
                    intent.putExtra("output", Uri.fromFile(new File(FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME)));
                    AboutMeFragment.this.startActivityForResult(intent, 1);
                } else if (AboutMeFragment.this.mHeadPhotoDialog.getMode() == 1) {
                    Intent intent2 = new Intent("android.intent.action.GET_CONTENT", (Uri) null);
                    intent2.setType("image/*");
                    AboutMeFragment.this.startActivityForResult(intent2, 0);
                }
            }
        });
    }

    private void show(String str) {
        Toast.makeText(this.instance, str, 0).show();
    }

    private void show(int i) {
        Toast.makeText(this.instance, i, 0).show();
    }

    private void cancel() {
        closeLoadDailog();
        HeadPhotoDialog headPhotoDialog = this.mHeadPhotoDialog;
        if (headPhotoDialog != null) {
            headPhotoDialog.dismiss();
        }
        NickNameDialog nickNameDialog = this.mNickNameDialog;
        if (nickNameDialog != null) {
            nickNameDialog.dismiss();
        }
        DateSelectDialog dateSelectDialog = this.mDateSelectDialog;
        if (dateSelectDialog != null) {
            dateSelectDialog.dismiss();
        }
        HeightSelectDialog heightSelectDialog = this.mHeightSelectDialog;
        if (heightSelectDialog != null) {
            heightSelectDialog.dismiss();
        }
    }

    @Override // com.chipsea.code.listener.OnChangedListener
    public void OnChanged(View view, int i) {
        LogUtil.e(TAG, i + "");
        if (i == 1) {
            upLoadRole("sex", "男");
        } else {
            upLoadRole("sex", "女");
        }
    }

    private void closeLoadDailog() {
        LoadDialog loadDialog = this.mLoadDialog;
        if (loadDialog != null) {
            loadDialog.dismiss();
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onSuccess(Object obj, Type type) {
        closeLoadDailog();
        if (obj != null || type == JsonRoleInfo.getType()) {
            Gson gson = new Gson();
            JsonRoleInfo jsonRoleInfo = (JsonRoleInfo) gson.fromJson(gson.toJson(obj), (Class<Object>) JsonRoleInfo.class);
            this.roleInfo.setModify_time(jsonRoleInfo.getModify_time());
            if (jsonRoleInfo.getBirthday() != null) {
                this.roleInfo.setBirthday(jsonRoleInfo.getBirthday());
            }
            if (jsonRoleInfo.getHeight() != null) {
                this.roleInfo.setHeight((int) Float.parseFloat(jsonRoleInfo.getHeight()));
            }
            if (jsonRoleInfo.getNickname() != null) {
                this.roleInfo.setNickname(jsonRoleInfo.getNickname());
            }
            if (jsonRoleInfo.getWeight_goal() != null) {
                this.roleInfo.setWeight_goal(Float.parseFloat(jsonRoleInfo.getWeight_goal()));
            }
            if (jsonRoleInfo.getIcon_image_path() != null) {
                this.roleInfo.setIcon_image_path(jsonRoleInfo.getIcon_image_path());
            }
            if (jsonRoleInfo.getSex() != null) {
                this.roleInfo.setSex(jsonRoleInfo.getSex());
            } else {
                AboutMeAdapter aboutMeAdapter = this.mAboutMeAdapter;
                if (aboutMeAdapter != null) {
                    aboutMeAdapter.updata(this.roleInfo);
                }
            }
            this.mDataEngine.setMainRole(this.roleInfo);
            this.mDataEngine.updateRole(this.roleInfo);
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onFailure(String str, int i) {
        closeLoadDailog();
        show(str);
        AboutMeAdapter aboutMeAdapter = this.mAboutMeAdapter;
        if (aboutMeAdapter != null) {
            aboutMeAdapter.updata(this.roleInfo);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        Bitmap bitmapFromUri;
        super.onActivityResult(i, i2, intent);
        closeLoadDailog();
        if (i2 != -1) {
            return;
        }
        if (i != 0) {
            if (i != 1) {
                if (i == 2 && this.imageUri != null) {
                    this.mLoadDialog.show();
                    this.mApi.updateIcon(this.roleInfo.getId(), FileUtil.PATH_PICTURE + FileUtil.PICTURE_TMP_IMAGE_NAME);
                    this.mApi.setApiImplListener(this);
                }
            } else if (this.imageUri != null) {
                Intent intent2 = new Intent(this.instance, CropImageActivity.class);
                intent2.putExtra("picture", "photo");
                startActivityForResult(intent2, 2);
            }
        } else if (this.imageUri != null && (bitmapFromUri = getBitmapFromUri(intent.getData(), this.instance.getContentResolver())) != null) {
            ImageUtil.savePhotoToSDCard(ImageUtil.comp(bitmapFromUri), FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME);
            if (bitmapFromUri != null && !bitmapFromUri.isRecycled()) {
                bitmapFromUri.recycle();
            }
            Intent intent3 = new Intent(this.instance, CropImageActivity.class);
            intent3.putExtra("picture", "ablum");
            startActivityForResult(intent3, 2);
        }
    }

    public static Bitmap getBitmapFromUri(Uri uri, ContentResolver contentResolver) {
        try {
            return MediaStore.Images.Media.getBitmap(contentResolver, uri);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
