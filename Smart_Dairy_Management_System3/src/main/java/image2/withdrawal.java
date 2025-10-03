package image2;

import javax.persistence.Entity;
import javax.persistence.Id;

@Entity
public class withdrawal {
     @Id
    private  String farmerid;
     private String acountno;
    private  String ifsccode;
     private String   Adharcard;
	public String getFarmerid() {
		return farmerid;
	}
	public void setFarmerid(String farmerid) {
		this.farmerid = farmerid;
	}
	public String getAcountno() {
		return acountno;
	}
	public void setAcountno(String acountno) {
		this.acountno = acountno;
	}
	public String getIfsccode() {
		return ifsccode;
	}
	public void setIfsccode(String ifsccode) {
		this.ifsccode = ifsccode;
	}
	public String getAdharcard() {
		return Adharcard;
	}
	public void setAdharcard(String adharcard) {
		Adharcard = adharcard;
	}
	@Override
	public String toString() {
		return "withdrawal [farmerid=" + farmerid + ", acountno=" + acountno + ", ifsccode=" + ifsccode + ", Adharcard="
				+ Adharcard + "]";
	}     
}
