function Checkshopping(){
	
	var name = document.getElementById("name");
	var shoppingdate = document.getElementById("shoppingdate");
	var zipCode = document.getElementById("zipCode");
	var address = document.getElementById("address");
	
	if(name.value.length == 0) {
		alert("이름을 입력해주세요");
		return false;
	}
	
	if(!check(/^[가-힣]*$/, name, "이름은 한글만 입력해 주세요")){
	name.focus();
	return false;
	}
	
	if(shoppingdate.value.length == 0 ){
		alert("원하는 배송일자를 입력해주세요");
		return false;
	}
	
	if(!check(/^\d{4}\/(0[1-9]|1[0-2])\/(0[1-9]|[12][0-9]|3[1])*$/, shoppingdate, "연도/월/일 순으로 입력해주세요")){
		shoppingdate.focus();
		return false;
	}
	
	if(address.value.length == 0 ){
		alert("주소를 입력해주세요")
		address.focus();
		return false
	}	
	
	if(!check(/^[0-9]*$/, zipCode, "우편번호는 숫자만 입력가능합니다")){
		zipCode.focus();
		return false;
	}
	
	if(zipCode.value.length == 0 ){
		alert("우편번호를 입력해주세요");
		zipCode.focus();
		return false;
		
	}

	if(!check(/^[가-힣a-zA-Z0-9\s\-.,]+$/, address, "주소 입력 양식과 맞지 않습니다.")){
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
	document.forms["shopping"].submit()
	
}