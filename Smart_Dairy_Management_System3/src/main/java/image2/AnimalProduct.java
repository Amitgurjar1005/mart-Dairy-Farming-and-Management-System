package image2;

import java.sql.Blob;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
@Entity
public class AnimalProduct {
	 @Id  
	 @GeneratedValue(strategy = GenerationType.AUTO)    
	    private int productid;
	    private String operator;
	    public String getOperator() {
			return operator;
		}
		public void setOperator(String operator) {
			this.operator = operator;
		}
		private String productName;
	    private String brand;
	    private double weight;      // in Kg or grams
	    private double price;       // in currency value
	    private String expiryDate;  // could use LocalDate
	    private Blob image;
		public int getProductid() {
			return productid;
		}
		public void setProductid(int productid) {
			this.productid = productid;
		}
		public String getProductName() {
			return productName;
		}
		public void setProductName(String productName) {
			this.productName = productName;
		}
		public String getBrand() {
			return brand;
		}
		public void setBrand(String brand) {
			this.brand = brand;
		}
		public double getWeight() {
			return weight;
		}
		public void setWeight(double weight) {
			this.weight = weight;
		}
		public double getPrice() {
			return price;
		}
		public void setPrice(double price) {
			this.price = price;
		}
		public String getExpiryDate() {
			return expiryDate;
		}
		public void setExpiryDate(String expiryDate) {
			this.expiryDate = expiryDate;
		}
		public Blob getImage() {
			return image;
		}
		public void setImage(Blob image) {
			this.image = image;
		}
	    
}
