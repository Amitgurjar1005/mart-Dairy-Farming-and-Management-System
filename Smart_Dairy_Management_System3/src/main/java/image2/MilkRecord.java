package image2;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class MilkRecord {
	@Id
       @GeneratedValue(strategy = GenerationType.IDENTITY)
	   private int id1;
       private String userid; 
	   public String getUserid() {
		return userid;
	}
	@Override
	public String toString() {
		return "MilkRecord [id1=" + id1 + ", userid=" + userid + ", date=" + date + ", quantity=" + quantity + ", fat="
				+ fat + ", snf=" + snf + ", ph=" + ph + ", ratePerLiter=" + ratePerLiter + ", totalPrice=" + totalPrice
				+ "]";
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public int getId() {
		return id1;
	}
	public void setId(int id) {
		this.id1 = id;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public double getQuantity() {
		return quantity;
	}
	public void setQuantity(double quantity) {
		this.quantity = quantity;
	}
	public double getFat() {
		return fat;
	}
	public void setFat(double fat) {
		this.fat = fat;
	}
	public double getSnf() {
		return snf;
	}
	public void setSnf(double snf) {
		this.snf = snf;
	}
	public double getPh() {
		return ph;
	}
	public void setPh(double ph) {
		this.ph = ph;
	}
	public double getRatePerLiter() {
		return ratePerLiter;
	}
	public void setRatePerLiter(double ratePerLiter) {
		this.ratePerLiter = ratePerLiter;
	}
	public double getTotalPrice() {
		return totalPrice;
	}
	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}
	   private String date;      // Date of milk collection
	   private double quantity;     // Quantity in liters
       private double fat;          // Fat percentage
       private double snf;          // Solids-not-fat percentage
       private double ph;           // Milk pH
       private double ratePerLiter; // Rate per liter in currency
       private double totalPrice;   // Total amount (quantity * rate)
	        
}
