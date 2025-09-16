package shoes;

import java.io.Serializable;

public class Shoes implements Serializable {
	private String s_name;
	private String s_maker;
	private int s_price;
	private String s_description;
	private String s_filename;
	private int quantity;
	
	public Shoes() {
		super();
	}
	public Shoes(String s_name, String s_maker, int s_price) {
		this.s_name = s_name;
		this.s_maker = s_maker;
		this.s_price = s_price;
	}
	public String getS_name() {
		return s_name;
	}
	public String getS_maker() {
		return s_maker;
	}
	public void setS_maker(String s_maker) {
		this.s_maker = s_maker;
	}
	public int getS_price() {
		return s_price;
	}
	public void setS_price(int s_price) {
		this.s_price = s_price;
	}
	public String getS_description() {
		return s_description;
	}
	public void setS_description(String s_description) {
		this.s_description = s_description;
	}
	public String getS_filename() {
		return s_filename;
	}
	public void setS_filename(String s_filename) {
		this.s_filename = s_filename;
	}
	public void setS_name(String s_name) {
		this.s_name = s_name;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}


}
