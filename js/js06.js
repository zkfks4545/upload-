/*
80점이상 : 상
60점이상 : 중
나머지 : 하
*/

let score = 80;

let mark = score >= 80 ? "上" : score >= 60 ? "中" : "下";
console.log(mark);

let ifmark;
if (score >= 80) {
  ifmark = "上";
} else if (score >= 60) {
  ifmark = "中";
} else {
  ifmark = "下";
}
console.log(mark);

// printf

let a = 6,
  b = "후히히";

console.log("a = " + a + "b = " + b);
console.log(`a = ${a} b = ${b}`);
console.log("a = %d b = %s", a, b);
