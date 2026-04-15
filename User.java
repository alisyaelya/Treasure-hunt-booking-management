package model;

import java.io.Serializable;

public class User implements Serializable {
    
    private static final long serialVersionUID = 1L;
    private int userID;
    private String username;
    private String email;
    private String password;
    private String phoneNo;

    // Default constructor
    public User() {
    }

    // Parameterized constructor
    public User(int userID, String username, String email, String password, String phoneNo) {
        this.userID = userID;
        this.username = username;
        this.email = email;
        this.password = password;
        this.phoneNo = phoneNo;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhoneNo() {
        return phoneNo;
    }

    public void setPhoneNo(String phoneNo) {
        this.phoneNo = phoneNo;
    }

    @Override
    public String toString() {
        return "User [userID=" + userID + ", username=" + username + ", email=" + email + ", password=" + password + ", phoneNo=" + phoneNo + "]";
    }

    public static long getSerialversionuid() {
        return serialVersionUID;
    }
}
