function call() {
  const nameEl = document.getElementById("name-input");
  const idEl = document.querySelector("#id-input");
  const pwEl = document.querySelector("#pw-input");

  console.log(nameEl);
  console.log(idEl);
  console.log(pwEl);

  if (nameEl.value == "") {
    alert("must write name");
    nameEl.focus();
    return;
  }
  if (idEl.value == "") {
    alert("must write id");
    idEl.focus();
    return;
  }
  if (pwEl.value == "") {
    alert("must write pw");
    pwEl.focus();
    return;
  }
  location.href =
    "test3.html?name=" +
    nameEl.value +
    "&id=" +
    idEl.value +
    "&pw=" +
    pwEl.value;
}
