class Question {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}
final List<Question> jsQuestions = [
  Question(
    question: "خروجی عبارت: console.log(typeof NaN) چیست؟",
    options: ["number", "NaN", "undefined", "object"],
    correctAnswerIndex: 0,
  ),
  Question(
    question: "نتیجه:  '5' - 2  در جاوااسکریپت چیست؟",
    options: ["7", "3", "52", "خطا"],
    correctAnswerIndex: 1,
  ),
  Question(
    question: "کدام نوع داده در جاوااسکریپت primitive است؟",
    options: ["Array", "Object", "Boolean", "Function"],
    correctAnswerIndex: 2,
  ),
  Question(
    question: "کدام دستور برای تعریف متغیر ثابت استفاده می‌شود؟",
    options: ["let", "const", "var", "static"],
    correctAnswerIndex: 1,
  ),
  Question(
    question: "خروجی:  typeof []  چیست؟",
    options: ["array", "object", "list", "undefined"],
    correctAnswerIndex: 1,
  ),
  Question(
    question: "کدام تابع برای تبدیل string به عدد صحیح است؟",
    options: ["parseInt()", "stringToInt()", "convert()", "toInt()"],
    correctAnswerIndex: 0,
  ),
  Question(
    question: "کدام مقدار falsy نیست؟",
    options: ["0", "null", "undefined", "[]"],
    correctAnswerIndex: 3,
  ),
  Question(
    question: "کدام ویژگی برای طول آرایه است؟",
    options: ["size()", "count", "length", "index"],
    correctAnswerIndex: 2,
  ),
  Question(
    question: "نتیجه:  '2' + 2 چیست؟",
    options: ["4", "22", "NaN", "خطا"],
    correctAnswerIndex: 1,
  ),
  Question(
    question: "در جاوااسکریپت تابع زیر چیست؟ ()=>{}",
    options: ["regular function", "arrow function", "lambda-java", "anonymous class"],
    correctAnswerIndex: 1,
  ),
];
