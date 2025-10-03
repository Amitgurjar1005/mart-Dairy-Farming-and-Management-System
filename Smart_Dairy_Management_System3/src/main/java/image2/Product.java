package image2;

import java.sql.Blob;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Product {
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
private String productName;    // Name of product
   private String productCompany;    // Category/type of product
   private int quantity;       // Quantity available
   private double unitPrice;      // Price per unit
   private String description; 
   private String  uniqueid;
   public String getUnique() {
	return uniqueid;
}
public void setUnique(String unique) {
	this.uniqueid = unique;
}
private Blob Stage1;
   private Blob Stage3;
   private Blob video;
   private Blob Stage2;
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

public String getProductCompany() {
	return productCompany;
}
public void setProductCompany(String productCompany) {
	this.productCompany = productCompany;
}
public double getQuantity() {
	return quantity;
}
public void setQuantity(double quantity) {
	this.quantity = (int) quantity;
}
public double getUnitPrice() {
	return unitPrice;
}
public void setUnitPrice(double unitPrice) {
	this.unitPrice = unitPrice;
}
public String getDescription() {
	return description;
}
public void setDescription(String description) {
	this.description = description;
}
public Blob getStage1() {
	return Stage1;
}
public void setStage1(Blob stage1) {
	Stage1 = stage1;
}
public Blob getStage3() {
	return Stage3;
}
public void setStage3(Blob stage3) {
	Stage3 = stage3;
}
public Blob getVideo() {
	return video;
}
public void setVideo(Blob video) {
	this.video = video;
}
public Blob getStage2() {
	return Stage2;
}
public void setStage2(Blob stage2) {
	Stage2 = stage2;
}
}  
