package shoes;

import java.util.ArrayList;

public class ShoesRepository {
	
	private ArrayList<Shoes> listOfShoes = new ArrayList<Shoes>();
	private static ShoesRepository instance = new ShoesRepository();
	
	public static ShoesRepository getInstance() {
		return instance;
	}
	
	public ShoesRepository() {
		Shoes shoes = new Shoes("newBalance","MR530EMA", 129000);
		shoes.setS_description("MR530EMA");
		
		listOfShoes.add(shoes);
	}
	
	public ArrayList<Shoes> getAllShoes(){
		return listOfShoes;
	}
	
	public Shoes getShoesByName(String s_name) {
		Shoes ShoesByName = null;
		
		for(int i =0; i<listOfShoes.size(); i++) {
			Shoes shoes = listOfShoes.get(i);
			if(shoes.getS_name() != null && shoes.getS_name() !=null &&
				shoes.getS_name().equals(s_name)) {
					ShoesByName=shoes;
					break;
			}
		}
		return ShoesByName;
	}
}
