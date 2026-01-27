package com.chipsea.mode.json;

import android.os.Parcel;
import android.os.Parcelable;
import com.chipsea.mode.RoleDataInfo;

/* loaded from: classes.dex */
public class WeightTmpEntity implements Parcelable {
    public static final Parcelable.Creator<WeightTmpEntity> CREATOR = new Parcelable.Creator<WeightTmpEntity>() { // from class: com.chipsea.mode.json.WeightTmpEntity.1
        @Override // android.os.Parcelable.Creator
        public WeightTmpEntity createFromParcel(Parcel parcel) {
            return new WeightTmpEntity(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public WeightTmpEntity[] newArray(int i) {
            return new WeightTmpEntity[i];
        }
    };
    private long account_id;
    private int id;
    private float impedance;
    private byte scaleproperty;
    private String scaleweight;
    private float weight;
    private String weight_time;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // java.lang.Object
    public String toString() {
        return "WeightTmpEntity{id=" + this.id + ", account_id=" + this.account_id + ", weight=" + this.weight + ", weight_time='" + this.weight_time + "', impedance=" + this.impedance + ", scaleweight='" + this.scaleweight + "', scaleproperty=" + ((int) this.scaleproperty) + '}';
    }

    public String getScaleweight() {
        return this.scaleweight;
    }

    public void setScaleweight(String str) {
        this.scaleweight = str;
    }

    public byte getScaleproperty() {
        return this.scaleproperty;
    }

    public void setScaleproperty(byte b) {
        this.scaleproperty = b;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public long getAccount_id() {
        return this.account_id;
    }

    public void setAccount_id(long j) {
        this.account_id = j;
    }

    public float getWeight() {
        return this.weight;
    }

    public void setWeight(float f) {
        this.weight = f;
    }

    public String getWeight_time() {
        return this.weight_time;
    }

    public void setWeight_time(String str) {
        this.weight_time = str;
    }

    public float getImpedance() {
        return this.impedance;
    }

    public void setImpedance(float f) {
        this.impedance = f;
    }

    public WeightTmpEntity() {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.id);
        parcel.writeLong(this.account_id);
        parcel.writeFloat(this.weight);
        parcel.writeString(this.weight_time);
        parcel.writeFloat(this.impedance);
        parcel.writeString(this.scaleweight);
        parcel.writeByte(this.scaleproperty);
    }

    protected WeightTmpEntity(Parcel parcel) {
        this.id = parcel.readInt();
        this.account_id = parcel.readLong();
        this.weight = parcel.readFloat();
        this.weight_time = parcel.readString();
        this.impedance = parcel.readFloat();
        this.scaleweight = parcel.readString();
        this.scaleproperty = parcel.readByte();
    }

    public RoleDataInfo getWeightEntity() {
        RoleDataInfo roleDataInfo = new RoleDataInfo();
        roleDataInfo.setAccount_id((int) this.account_id);
        roleDataInfo.setWeight(this.weight);
        roleDataInfo.setWeight_time(this.weight_time);
        roleDataInfo.setR1(this.impedance);
        roleDataInfo.setScaleProperty(this.scaleproperty);
        roleDataInfo.setScaleWeight(this.scaleweight);
        return roleDataInfo;
    }
}
