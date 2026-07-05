package pojo;

import java.io.Serializable;
import java.math.BigDecimal;

public class User implements Serializable {
    private int id;
    private String username;
    private String email;
    private String password;
    private String birthday;
    private int points;
    private String memberLevel;
    private BigDecimal balance;
    private String createTime;
    private String phone;
    private String gender; // 0-保密 1-男 2-女
    private int role;       // 0-普通用户 1-管理员
    private String avatar;  // 头像URL
    private int status;     // 0-冻结 1-正常

    private  String address;

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public User() {}

    // Getter 和 Setter 方法
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getBirthday() { return birthday; }
    public void setBirthday(String birthday) { this.birthday = birthday; }

    public int getPoints() { return points; }
    public void setPoints(int points) { this.points = points; }

    public String getMemberLevel() { return memberLevel; }
    public void setMemberLevel(String memberLevel) { this.memberLevel = memberLevel; }

    public BigDecimal getBalance() { return balance; }
    public void setBalance(BigDecimal balance) { this.balance = balance; }

    public String getCreateTime() { return createTime; }
    public void setCreateTime(String createTime) { this.createTime = createTime; }


    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    // ===== 管理员相关字段 =====
    public int getRole() { return role; }
    public void setRole(int role) { this.role = role; }

    public boolean isAdmin() { return this.role == 1; }

    public String getAvatar() { return avatar; }
    public void setAvatar(String avatar) { this.avatar = avatar; }

    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }
}
