package com.chipsea.btcontrol.activity.family;

import android.content.ContentResolver;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.provider.MediaStore;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Toast;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.activity.CropImageActivity;
import com.chipsea.btcontrol.adapter.AboutMeAdapter;
import com.chipsea.btcontrol.helper.HttpsBusiness;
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
public class FamilyMemberActivity extends CommonActivity implements AdapterView.OnItemClickListener, ApiImplListener, OnChangedListener {
    private static final int FLAG_ABLUM = 0;
    public static final String FLAG_ABLUM_NAME = "ablum";
    private static final int FLAG_PHOTO = 1;
    public static final String FLAG_PHOTO_NAME = "photo";
    public static final String FLAG_PICTURE_INTENT = "picture";
    private static final int FLAG_RESULT = 2;
    private static final int FLAG_ROLE = 3;
    private static final String TAG = "FamilyMemberActivity";
    private Uri imageUri = Uri.fromFile(new File(FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME));
    private AboutMeAdapter mAboutMeAdapter;
    private HttpsBusiness mApi;
    private RoleInfo mCurInfo;
    private DataEngine mDataEngine;
    private DateSelectDialog mDateSelectDialog;
    private HeadPhotoDialog mHeadPhotoDialog;
    private HeightSelectDialog mHeightSelectDialog;
    private LoadDialog mLoadDialog;
    private NickNameDialog mNickNameDialog;
    private STWeightSelectDialog mStWeightSelectDialog;
    private ViewHolder mViewHolder;

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        ListView aboutList;

        private ViewHolder() {
        }
    }

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mCurInfo = (RoleInfo) getIntent().getSerializableExtra(RoleInfo.ROLE_KEY);
        setContentSubView(R.layout.activity_about_me, this.mCurInfo.getNickname());
        initView();
        initValue();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        cancel();
    }

    private void initValue() {
        this.mAboutMeAdapter = new AboutMeAdapter(this, this.mCurInfo);
        this.mViewHolder.aboutList.setAdapter((ListAdapter) this.mAboutMeAdapter);
        this.mAboutMeAdapter.setOnChangedListener(this);
        HttpsBusiness httpsBusiness = new HttpsBusiness(this);
        this.mApi = httpsBusiness;
        httpsBusiness.setApiImplListener(this);
        this.mLoadDialog = LoadDialog.getShowDialog(this);
    }

    private void initView() {
        this.mDataEngine = DataEngine.getInstance(this);
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.aboutList = (ListView) findViewById(R.id.about_me_listview);
        this.mViewHolder.aboutList.setOnItemClickListener(this);
        setTouchView(this.mViewHolder.aboutList);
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
            if (PrefsUtil.getInstance(this).getIntWeightUnit() == 1403) {
                onSTWeightSelectDialog();
            } else {
                onWeightGoal();
            }
        }
    }

    /* access modifiers changed from: private */
    public void upLoadRole(String str, String str2) {
        if (this.mApi != null) {
            this.mLoadDialog.show();
        }
        this.mApi.updateRole(str, str2, this.mCurInfo.getId());
    }

    private void onSTWeightSelectDialog() {
        STWeightSelectDialog sTWeightSelectDialog = new STWeightSelectDialog(this, StandardUtil.getInstance(this).getWeightExchangeValue(this.mCurInfo.getWeight_goal(), "", (byte) 1), STWeightSelectDialog.MODE_EDIT_TARGET_WEIGHT, this.mCurInfo);
        this.mStWeightSelectDialog = sTWeightSelectDialog;
        sTWeightSelectDialog.showAtLocation(this.mViewHolder.aboutList, 80, 0, 0);
        this.mStWeightSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.family.FamilyMemberActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FamilyMemberActivity.this.upLoadRole("weight_goal", WeightUnitUtil.ST2KG(FamilyMemberActivity.this.mStWeightSelectDialog.getStValue() + ":" + ((float) FamilyMemberActivity.this.mStWeightSelectDialog.getLbValue())) + "");
            }
        });
    }

    private void onWeightGoal() {
        Intent intent = new Intent(this, WeightGoalActivity.class);
        intent.putExtra(RoleInfo.ROLE_KEY, this.mCurInfo);
        startActivityForResult(intent, 3);
        overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        Bitmap bitmapFromUri;
        super.onActivityResult(i, i2, intent);
        if (i2 != -1) {
            return;
        }
        if (i != 0) {
            if (i == 1) {
                Uri uri = FileUtil.uri;
                this.imageUri = uri;
                if (uri != null) {
                    Intent intent2 = new Intent(this, CropImageActivity.class);
                    intent2.putExtra("picture", "photo");
                    startActivityForResult(intent2, 2);
                }
            } else if (i != 2) {
                if (i == 3) {
                    RoleInfo roleInfo = (RoleInfo) intent.getSerializableExtra(RoleInfo.ROLE_KEY);
                    this.mCurInfo = roleInfo;
                    AboutMeAdapter aboutMeAdapter = this.mAboutMeAdapter;
                    if (aboutMeAdapter != null) {
                        aboutMeAdapter.updata(roleInfo);
                    }
                }
            } else if (this.imageUri != null) {
                this.mLoadDialog.show();
                this.mApi.updateIcon(this.mCurInfo.getId(), FileUtil.PATH_PICTURE + "/" + FileUtil.PICTURE_TMP_IMAGE_NAME);
            }
        } else if (intent != null && (bitmapFromUri = getBitmapFromUri(intent.getData(), getContentResolver())) != null) {
            ImageUtil.savePhotoToSDCard(ImageUtil.comp(bitmapFromUri), FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME);
            if (bitmapFromUri != null && !bitmapFromUri.isRecycled()) {
                bitmapFromUri.recycle();
            }
            Intent intent3 = new Intent(this, CropImageActivity.class);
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

    private void onHeightSelectDialog() {
        int lengthUnit = this.mDataEngine.getLengthUnit();
        this.mHeightSelectDialog = null;
        HeightSelectDialog heightSelectDialog = new HeightSelectDialog(this, this.mCurInfo.getHeight(), lengthUnit == 1400 ? 1 : 0);
        this.mHeightSelectDialog = heightSelectDialog;
        heightSelectDialog.showAtLocation(this.mViewHolder.aboutList, 80, 0, 0);
        this.mHeightSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.family.FamilyMemberActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str;
                if (FamilyMemberActivity.this.mHeightSelectDialog.getMode() == 1) {
                    str = FamilyMemberActivity.this.mHeightSelectDialog.getModeMitr() + "";
                } else {
                    str = FamilyMemberActivity.this.mHeightSelectDialog.getModeInch() + "";
                }
                if (!str.equals(FamilyMemberActivity.this.mCurInfo.getHeight() + "")) {
                    FamilyMemberActivity.this.upLoadRole("height", str);
                }
            }
        });
    }

    private void onDateSelectDialog() {
        this.mDateSelectDialog = null;
        DateSelectDialog dateSelectDialog = new DateSelectDialog(this, this.mCurInfo.getBirthday());
        this.mDateSelectDialog = dateSelectDialog;
        dateSelectDialog.showAtLocation(this.mViewHolder.aboutList, 80, 0, 0);
        this.mDateSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.family.FamilyMemberActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String date = FamilyMemberActivity.this.mDateSelectDialog.getDate();
                if (!FamilyMemberActivity.this.mCurInfo.getBirthday().equals(date)) {
                    FamilyMemberActivity.this.upLoadRole("birthday", date);
                }
            }
        });
    }

    private void onNickNameDialog() {
        if (this.mNickNameDialog == null) {
            this.mNickNameDialog = new NickNameDialog(this, (int) (((float) this.mViewHolder.aboutList.getWidth()) * 0.8f), -2);
        }
        this.mNickNameDialog.setText(this.mCurInfo.getNickname());
        this.mNickNameDialog.showDialog();
        this.mNickNameDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.family.FamilyMemberActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str = FamilyMemberActivity.this.mNickNameDialog.getText() + "";
                if (!FamilyMemberActivity.this.mCurInfo.getNickname().equals(str)) {
                    FamilyMemberActivity.this.upLoadRole("nickname", str);
                }
            }
        });
    }

    private void onHeadPhotoDialog() {
        if (this.mHeadPhotoDialog == null) {
            this.mHeadPhotoDialog = new HeadPhotoDialog(this, (int) (((float) this.mViewHolder.aboutList.getWidth()) * 0.8f), -2);
        }
        this.mHeadPhotoDialog.showDialog();
        this.mHeadPhotoDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.family.FamilyMemberActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (FamilyMemberActivity.this.mHeadPhotoDialog.getMode() == 0) {
                    FileUtil.startActionCapture(FamilyMemberActivity.this, new File(FileUtil.PATH_PICTURE, FileUtil.PICTURE_TMP_IMAGE_NAME), 1);
                } else if (FamilyMemberActivity.this.mHeadPhotoDialog.getMode() == 1) {
                    Intent intent = new Intent("android.intent.action.GET_CONTENT", (Uri) null);
                    intent.setType("image/*");
                    FamilyMemberActivity.this.startActivityForResult(intent, 0);
                }
            }
        });
    }

    private void show(String str) {
        Toast.makeText(this, str, 0).show();
    }

    private void cancel() {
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
        closeLoadDialog();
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

    private void closeLoadDialog() {
        LoadDialog loadDialog = this.mLoadDialog;
        if (loadDialog != null) {
            loadDialog.dismiss();
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onSuccess(Object obj, Type type) {
        closeLoadDialog();
        if (this.mCurInfo != null || type == JsonRoleInfo.getType()) {
            Gson gson = new Gson();
            JsonRoleInfo jsonRoleInfo = (JsonRoleInfo) gson.fromJson(gson.toJson(obj), (Class<Object>) JsonRoleInfo.class);
            this.mCurInfo.setModify_time(jsonRoleInfo.getModify_time());
            if (jsonRoleInfo.getBirthday() != null) {
                this.mCurInfo.setBirthday(jsonRoleInfo.getBirthday());
                AboutMeAdapter aboutMeAdapter = this.mAboutMeAdapter;
                if (aboutMeAdapter != null) {
                    aboutMeAdapter.updata(this.mCurInfo);
                }
            }
            if (jsonRoleInfo.getHeight() != null) {
                this.mCurInfo.setHeight((int) Float.parseFloat(jsonRoleInfo.getHeight()));
                AboutMeAdapter aboutMeAdapter2 = this.mAboutMeAdapter;
                if (aboutMeAdapter2 != null) {
                    aboutMeAdapter2.updata(this.mCurInfo);
                }
            }
            if (jsonRoleInfo.getNickname() != null) {
                this.mCurInfo.setNickname(jsonRoleInfo.getNickname());
                setTitle(jsonRoleInfo.getNickname());
            }
            if (jsonRoleInfo.getWeight_goal() != null) {
                this.mCurInfo.setWeight_goal(Float.parseFloat(jsonRoleInfo.getWeight_goal()));
                AboutMeAdapter aboutMeAdapter3 = this.mAboutMeAdapter;
                if (aboutMeAdapter3 != null) {
                    aboutMeAdapter3.updata(this.mCurInfo);
                }
            }
            if (jsonRoleInfo.getIcon_image_path() != null) {
                this.mCurInfo.setIcon_image_path(jsonRoleInfo.getIcon_image_path());
                AboutMeAdapter aboutMeAdapter4 = this.mAboutMeAdapter;
                if (aboutMeAdapter4 != null) {
                    aboutMeAdapter4.updata(this.mCurInfo);
                }
            }
            if (jsonRoleInfo.getSex() != null) {
                this.mCurInfo.setSex(jsonRoleInfo.getSex());
                AboutMeAdapter aboutMeAdapter5 = this.mAboutMeAdapter;
                if (aboutMeAdapter5 != null) {
                    aboutMeAdapter5.updata(this.mCurInfo);
                }
            }
            LogUtil.i("role", "修改后的角色信息:" + this.mCurInfo.toString());
            this.mDataEngine.updateRole(this.mCurInfo);
            if (this.mCurInfo.getId() == DataEngine.getInstance(this).getCurRole().getId()) {
                DataEngine.getInstance(this).setRole(this.mCurInfo);
            }
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onFailure(String str, int i) {
        closeLoadDialog();
        show(str);
        AboutMeAdapter aboutMeAdapter = this.mAboutMeAdapter;
        if (aboutMeAdapter != null) {
            aboutMeAdapter.updata(this.mCurInfo);
        }
    }
}
