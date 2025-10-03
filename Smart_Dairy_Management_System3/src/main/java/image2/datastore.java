
package image2;

import java.sql.Blob;

import javax.persistence.Entity;

import javax.persistence.Id;




@Entity
public class datastore {
 @Id
	String code;
	String name;
    int age;
   private Blob picture;
   private Blob video;
    
	public datastore() {
	super();
}
	public datastore(String code, String name, int age, Blob picture, Blob video) {
	super();
	this.code = code;
	this.name = name;
	this.age = age;
	this.picture = picture;
	this.video = video;
}
	public Blob getVideo() {
	return video;
}
public void setVideo(Blob video) {
	this.video = video;
}
	
	public datastore(String code, String name, int age, Blob picture) {
	super();
	this.code = code;
	this.name = name;
	this.age = age;
	this.picture = picture;
}
	public Blob getPicture() {
	return picture;
}
public void setPicture(Blob picture) {
	this.picture = picture;
}
	public String getCode() {
		return code;
	}
	public void setCode(String code) {
		this.code = code;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public int getAge() {
		return age;
	}
	@Override
	public String toString() {
		return "datastore [code=" + code + ", name=" + name + ", age=" + age + ", picture=" + picture + "]";
	}
	

	public void setAge(int age) {
		this.age = age;
	}
}
