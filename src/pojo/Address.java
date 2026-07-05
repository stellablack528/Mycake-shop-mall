package pojo;

import java.util.Date;

public class Address {
    private int id;
    private int userId;
    private String receiverName;
    private String receiverPhone;
    private String province;
    private String city;
    private String district;
    private String detailAddress;
    private int isDefault; // 1为默认，0为普通
    private Date createTime;

    // 无参构造
    public Address() {}

    // 全参构造
    public Address(int id, int userId, String receiverName, String receiverPhone, String province, String city, String district, String detailAddress, int isDefault) {
        this.id = id;
        this.userId = userId;
        this.receiverName = receiverName;
        this.receiverPhone = receiverPhone;
        this.province = province;
        this.city = city;
        this.district = district;
        this.detailAddress = detailAddress;
        this.isDefault = isDefault;
    }


    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getReceiverName() { return receiverName; }
    public void setReceiverName(String receiverName) { this.receiverName = receiverName; }

    public String getReceiverPhone() { return receiverPhone; }
    public void setReceiverPhone(String receiverPhone) { this.receiverPhone = receiverPhone; }

    public String getProvince() { return province; }
    public void setProvince(String province) { this.province = province; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getDistrict() { return district; }
    public void setDistrict(String district) { this.district = district; }

    public String getDetailAddress() { return detailAddress; }
    public void setDetailAddress(String detailAddress) { this.detailAddress = detailAddress; }

    public int getIsDefault() { return isDefault; }
    public void setIsDefault(int isDefault) { this.isDefault = isDefault; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    // ===== JSTL / EL 别名 —— 兼容 profile.jsp 中的 ${addr.consignee} 和 ${addr.phone} =====
    public String getConsignee() { return receiverName; }
    public void setConsignee(String consignee) { this.receiverName = consignee; }

    public String getPhone() { return receiverPhone; }
    public void setPhone(String phone) { this.receiverPhone = phone; }
}
