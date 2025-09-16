function CheckAddRegister(){
	
	var id = document.getElementById("id");
	var pw = document.getElementById("pw");
	var email = document.getElementById("email");
	var phone = document.getElementById("phone");
	var address = document.getElementById("address");
	
	//아이디 영어와 숫자 확인
	if(!check(/^[a-zA-Z0-9]*$/, id , "아이디는 영어와 숫자만 입력해주세요"))
	return false;
	
	//아이디 길이 확인
	if(id.value.length < 4 || id.value.length > 20){
		alert("아이디는 4글자 이상 20글자 미만으로 입력해주세요");
		id.focus();
		return false;
	}
	
	//비밀번호가 영어와 숫자인지 확인
	if(!check(/^[a-zA-Z0-9]*$/, pw, "비밀번호는 영어와 숫자만 입력해주세요")){
	pw.focus();
	return false;
	}
	//비밀번호 길이 확인
	if(pw.value.length < 10 || pw.value.length > 20){
		alert("비밀번호는 10글자 이상 20미만으로 입력해주세요");
		pw.focus();
		return false;
	}
	
	//이메일이 비어있을때 반환
	if(email.value.length == 0) {
		alert("이메일을 입력해주세요");
		email.focus();
		return false;
	}
	
	//이메일 형식 확인
	if(!check(/^[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z])*\.[a-zA-Z]{2,3}$/i,
	 email, "이메일형식이 다릅니다"))
	return false;
	
	
	//전화번호 확인
	if(!check(/^010\d{8}$/
	, phone, "전화번호 형식이 다릅니다(하이픈제외 11자입니다)" ))
	return false;
	
	if(address.value.length == 0 ){
		alert("주소를 입력해주세요")
		address.focus();
		return false
	}
	
	if(address.value.length < 5 || address.value.length > 50){
 	 alert("주소는 5글자 이상 50글자 이하로 입력해주세요");
  	address.focus();
 	 return false;
	}
	
	if(!check(/^[가-힣0-9]*$/, address, "주소는 한글만 입력해 주세요"))
	return false;
	
		function check(regExp, e, msg){
		if(regExp.test(e.value)){
			return true;
		}
		alert(msg);
		e.focus();
		return false;
	}
	document.forms["register"].submit()
}