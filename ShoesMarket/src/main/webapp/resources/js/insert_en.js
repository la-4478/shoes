function CheckAddShoes(){
	
	var s_name = document.getElementById("s_name");
	var s_maker = document.getElementById("s_maker");
	var s_description = document.getElementById("s_description");
	var s_price = document.getElementById("s_price");
	var s_filename = document.getElementById("s_filename");
	var filename=s_filename.value.split('\\').pop();
	var fileOnlyname=filename.split('.').slice(0, -1).join('.');
	
	//신발 사진 null일때 반환
	if(fileOnlyname.length == 0) {
		alert("[Shoes Code] \n Select a photo of shoes.");
		return false;
	}
	
	//신발 사진 영어 확인
	if(!check(/^[a-z|A-z]*$/, {value: fileOnlyname} , "[Shoes Code] Please select only photos with English text."))
	return false;
	
	//신발 이름 길이 확인
	if(s_name.value.length < 4 || s_name.value.length > 50){
		alert("[Shoe name] \n Please enter at least 4 to 50 characters.");
		s_name.focus();
		return false;
	}
	
	//메이커명 영어인지 확인
	if(!check(/^[a-z|A-z]*$/, s_maker, "[Maker Name] Please enter the maker name in English only.")){
	s_maker.focus();
	return false;
	}
	//메이커명 길이 확인
	if(s_maker.value.length < 4 || s_maker.value.length > 30){
		alert("[Maker Name] \nPlease enter at least 4 to 30 characters.");
		s_maker.focus();
		return false;
	}
	
	if(!check(/^[0-9]*$/, s_price, "[Shoes Price] Please enter only numbers for price."))
	return false;
	
	//가격 null일때 반환
	if(s_price.value.length == 0) {
		alert("[Shoes Price] \n Enter the shoe price.");
		s_price.focus();
		return false;
	}
	
	//가격이 -일때 반환
	if(s_price.value < 0 ){
		alert("[Shoes Price] \n Negative numbers cannot be entered.");
		s_price.focus();
		return false;
	}
	
	if(s_description.value.length == 0){
		alert("[Product Description] \n Please enter the product description.");
		s_description.focus();
		return false;
	}
		function check(regExp, e, msg){
		if(regExp.test(e.value)){
			return true;
		}
		alert(msg);
		e.focus();
		return false;
	}
	document.addshoes_en.submit();
	
}