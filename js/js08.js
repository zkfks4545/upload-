console.log("08");

// 배열
console.log([1, 2, 3]);

printInfo();

function printInfo() {
  console.log("asdf");
  console.log(20);
}

function print2Dan() {
  for (let i = 1; i < 10; i++) {
    console.log(`${2} * ${i} = ${2 * i}`);
  }
}

function add(a, b) {
  console.log(a + b);
}

function printDan(a) {
  for (let i = 1; i < 10; i++) {
    console.log(`${a} * ${i} = ${a * i}`);
  }
}

function printDan2() {
  const a = document.getElementById("i");
  console.log(a);
  console.log(typeof a.value);
  console.log(i.value);
  printDan(i.value);
  a.value = "";
  a.focus();
}

function guguDan3() {
  //   let i2Input = document.getElementById("i2");
  //   let i2Input = document.querySelector("#i2");
  let i2Input = document.myForm.myInput;
  console.log(i2Input.value);

  return false;
}
