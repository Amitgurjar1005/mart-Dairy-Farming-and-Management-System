package image2;

import javax.persistence.Entity;
import javax.persistence.Id;
import java.util.Date;

@Entity
public class Operator {
	@Id
    private String OperatorId;
	private String OperatorName;
    private String  password;
    private String phoneNo;
    private String  email;
    private String registrationDate;
  
     public String getOperatorId() {
		return OperatorId;
	}
	public void setOperatorId(String operatorId) {
		OperatorId = operatorId;
	}
	public String getOperatorName() {
		return OperatorName;
	}
	public void setOperatorName(String operatorName) {
		OperatorName = operatorName;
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
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getRegistrationDate() {
		return registrationDate;
	}
	public void setRegistrationDate(String registrationDate) {
		this.registrationDate = registrationDate;
	}

}
