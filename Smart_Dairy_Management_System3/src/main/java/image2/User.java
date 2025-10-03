package image2;

import java.sql.Blob;

import javax.persistence.Entity;
import javax.persistence.Id;
@Entity
public class User {
	@Id
	  private String userid;
      private String userName;
      private String Email;
      private  String Mobile;
      private String password;
      private Blob Farmerphoto;
      private String operatorid;
  	

  	public String getOperatorid() {
		return operatorid;
	}
	public void setOperatorid(String operatorid) {
		this.operatorid = operatorid;
	}
	public Blob getFarmerphoto() {
  		return Farmerphoto;
  	}
  	public void setFarmerphoto(Blob farmerphoto) {
  		Farmerphoto = farmerphoto;
  	}
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getUserName() {
		return userName;
	}
	public void setUserName(String userName) {
		this.userName = userName;
	}
	public String getEmail() {
		return Email;
	}
	public void setEmail(String email) {
		Email = email;
	}
	public String getMobile() {
		return Mobile;
	}
	public void setMobile(String mobile) {
		Mobile = mobile;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
}
