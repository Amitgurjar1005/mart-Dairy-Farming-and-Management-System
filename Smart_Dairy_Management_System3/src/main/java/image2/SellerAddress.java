package image2;

import javax.persistence.Entity;
import javax.persistence.Id;
@Entity
public class SellerAddress {
	 @Id
	   private String sellerid;
	    private String streetAddress;
	    private String city;
	    private String state;
	    private String postalCode;
	    private String country;
		public String getSellerid() {
			return sellerid;
		}
		public void setSellerid(String sellerid) {
			this.sellerid = sellerid;
		}
		public String getStreetAddress() {
			return streetAddress;
		}
		public void setStreetAddress(String streetAddress) {
			this.streetAddress = streetAddress;
		}
		public String getCity() {
			return city;
		}
		public void setCity(String city) {
			this.city = city;
		}
		public String getState() {
			return state;
		}
		public void setState(String state) {
			this.state = state;
		}
		public String getPostalCode() {
			return postalCode;
		}
		public void setPostalCode(String postalCode) {
			this.postalCode = postalCode;
		}
		public String getCountry() {
			return country;
		}
		public void setCountry(String country) {
			this.country = country;
		}
	    
}
