console.log("11111111");
/*
    논리(비교) 연산자 = bool
    <, >, ...
*/

let x = 10,
  y = 20;

console.log(x < y);
console.log(x > y);

/*
    결합 연산자 : 논리연산자에 섞어쓰는거
    &&, ||, !(Not)
*/

console.log(x < y && y != x);
console.log(x < y || y < x);
console.log(!(x < y));

// 삼항연산자
// 조건 ? true : false

let age = 11;
// 나이가 10을 넘으면 welcome 아니면 go home
let result = age < 5 ? "welcome" : "go home";
console.log(result);

// 입장료
let cost = 10000;
// 나이가 10을 넘으면 1000원 아니면 500원 할인
let dc = age > 10 ? "1000" : "500";
// 총금액
console.log("총 금액 : " + (cost - dc) + "원");
//결과출력
// 총금액 : OO원

// 같다 ==, ===
// 값비교, 타입까지 비교

let stringNum = "10";
let numberNum = 10;

console.log(stringNum == numberNum);
console.log(stringNum != numberNum);

console.log(stringNum === numberNum);
console.log(stringNum !== numberNum);

// object
let me1 = { name: "kim", age: 10 };
console.log(me1);
console.log(typeof me1);

let me2 = { name: "kim", age: 10 };
let me3 = me1;

console.log(me1 == me2);
console.log(me1 === me2);
console.log(me1 == me3);
console.log(me1 === me3);

console.log("-------------------");

console.log(0 == false);
console.log(0 === false);

console.log("" == false);
console.log("" === false);

console.log(null == undefined);
console.log(null === undefined);

console.log(null == 0);
console.log(null === 0);

console.log(undefined == 0);
console.log(undefined === 0);

console.log(typeof null);
console.log(typeof undefined);
console.log(typeof NaN);

console.log(1 == true);
console.log(10 == true);
console.log(Boolean(10));
console.log(Boolean(-1));
