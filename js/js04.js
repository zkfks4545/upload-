let a = 1,
  b = "1";

let c = a + b;
console.log(c);
console.log(typeof c);

console.log(a / b); // 다이나믹하게 타입이 결정됨

let d = a / b;
console.log(d);
console.log(typeof d);

console.log("---------------------");

// + -

let hi = "hi~~~~~";
let hi2 = "hello~~";

console.log(hi - hi2);
// NaN = Not a Number

let x = 1;
x += 1;
console.log(x);

x++;
console.log(x);

x--;
console.log(x);
