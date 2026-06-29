import 'dart:io';

class Question {
  String question;
  List<String> options;
  int correctAnswer;

  Question(this.question, this.options, this.correctAnswer);
}

void main(){
  List<Question> questions=[
    Question("What is the capital of Pakistan?", ["1. Lahore","2. Islamabad","3. Karachi","4. Peshawar"], 2),
    Question("Which language is used in Flutter?", ["1. Java","2. Python","3. Dart","4. C++"], 3),
    Question("How many days are there in a week?", ["1. 5","2. 7","3. 8","4. 10"], 2),
    Question("What is 5+5?", ["1. 10","2. 12","3. 15","4. 20"], 1),
    Question("Which planet is known as the Red Planet?", ["1. Earth","2. Mars","3. Venus","4. Jupiter"], 2),
  ];

  int score=0;

  for(Question q in questions){
    print("\n${q.question}");


  for(String option in q.options) {
    print(option);
  }
  stdout.write("Enter your answere: ");

  try{
    int answer=int.parse(stdin.readLineSync()!);

    if(answer==q.correctAnswer){
      print("Correct!");
      score++;
    } else{
      print("Wrong!");
    }
  } catch(e){
    print("Invalid input");
  }
}

print("\nQuiz Finished");
print("Your Score: $score/${questions.length}");
}