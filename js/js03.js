let age;
age = 20;

/*
    number, string, boolean, null
    object, undefined, func, ...

*/

// var 문제점

// 1. hoisting(위로 끌어올려짐)

whyNotUse = 1;
var whyNotUse;
console.log(whyNotUse);

// 2. ignore block 영역 무시.

{
  var whyNotUse2;
  whyNotUse2 = 222;

  let why;
  why = 12;

  console.log(whyNotUse2);
  console.log(why);
}
console.log(whyNotUse2);
console.log(why);
