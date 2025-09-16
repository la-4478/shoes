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
		alert("[신발 코드] \n 신발 사진을 선택하세요");
		return false;
	}
	
	//신발 사진 영어 확인
	if(!check(/^[a-z|A-z]*$/, {value: fileOnlyname} , "[신발 코드] 영어만 입력되있는 사진만 선택해주세요"))
	return false;
	
	//신발 이름 길이 확인
	if(s_name.value.length < 4 || s_name.value.length > 50){
		alert("[신발 이름] \n 최소 4자에서 50자까지 입력하세요");
		s_name.focus();
		return false;
	}
	
	//메이커명 영어인지 확인
	if(!check(/^[a-z|A-z]*$/, s_maker, "[메이커 명] 메이커 명은 영어로만 입력해 주세요")){
	s_maker.focus();
	return false;
	}
	//메이커명 길이 확인
	if(s_maker.value.length < 4 || s_maker.value.length > 30){
		alert("[메이커 명] \n최소 4자에서 30자까지 입력하세요");
		s_maker.focus();
		return false;
	}
	
	if(!check(/^[0-9]*$/, s_price, "[신발 가격] 가격은 숫자만 입력해주세요"))
	return false;
	
	//가격 null일때 반환
	if(s_price.value.length == 0) {
		alert("[신발 가격] \n 신발 가격을 입력하세요");
		s_price.focus();
		return false;
	}
	
	//가격이 -일때 반환
	if(s_price.value < 0 ){
		alert("[가격] \n음수를 입력할수 없습니다.");
		s_price.focus();
		return false;
	}
		
	if(s_description.value.length == 0 ){
		alert("[제품 설명] 제품설명을 입력해주세요");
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
	document.forms["addshoes"].submit()
	
}