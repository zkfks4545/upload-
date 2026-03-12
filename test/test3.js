const urlParams = new URL(location.href).searchParams;
const nameVal = urlParams.get("name");
const idVal = urlParams.get("id");
const pwVal = urlParams.get("pw");

console.log(nameVal);
console.log(idVal);
console.log(pwVal);

const bodyEl = document.querySelector("body");
console.log(bodyEl);

// bodyEl.innerHTML = "<h1>이름 : " +  nameVal +   "<br>" +   "아이디 : " + idVal +  "<br>"  "비밀번호 : " + pwVal +"</h1>";

const content = `<h1>이름 : ${nameVal}</h1><h1>아이디 : ${idVal}</h1><h1>비밀번호 : ${pwVal}</h1>`;

document.querySelector("p").innerHTML = content;
