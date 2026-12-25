
import 'dart:io';

void main() {
  
  List<Map<String, dynamic>> questions = [
    {
      "question": "What is the capital of India?",
      "options": ["Jaipur", "Kolkata", "New Delhi", "Hyderabad"],
      "answer": "New Delhi"
    },
    {
      "question": "Who is our current  prime minister",
      "options": ["modiji","aravindji","vijayji","alakhji"],
      "answer": "modiji"
    },
    {
      "question": "What is the  extension of dart",
      "options": [".d",".dart",".dd",".dt"],
      "answer": ".dart"
    },
    {
      "question": "What is pyhton extension ",
      "options": [".p",".python",".ptn",".py"],
      "answer": ".py"
    },
   
  ];
  Set<int> attemptedquestions = {};

  int score = 0;

  print("==================================");
  print("     welcome to smart quiz      ");
  print("==================================");

  print("Total Questions: ${questions.length}");

  print("\nPress ENTER to start the quiz.");
  stdin.readLineSync();


  for (int i = 0; i < questions.length; i++) {
    print("\n----------------------------------");
    print("Question ${i + 1}: ${questions[i]["question"]}");
    print("----------------------------------");

    for (int j = 0; j < questions[i]["options"].length; j++) {
      print("${j + 1}. ${questions[i]["options"][j]}");
    }
    print("\nEnter your answer (1-4):");

    String? userInput = stdin.readLineSync();
    int? choice = int.tryParse(userInput ?? "");

  
    while (choice == null || choice < 1 || choice > 4) {
      print("Enter the correct option from 1 to 4 only /n");
      userInput = stdin.readLineSync();
      choice = int.tryParse(userInput ?? "");
    }

    
    attemptedquestions.add(i);

    String selectedAnswer = questions[i]["options"][choice - 1];

    if (selectedAnswer == questions[i]["answer"]) {
      print("Correct Answer!");
      score++;
    } else {
      print("Wrong Answer!");
      print("Correct Answer: ${questions[i]["answer"]}");
    }
  }

 

  print("Total Questions: ${questions.length}");
  print("Attempted Questions: ${attemptedquestions.length}");
  print("Correct Answers: $score");
  print("Wrong Answers: ${questions.length - score}");

  double percentage = (score / questions.length) * 100;

  print("Your Score: ${percentage.toStringAsFixed(2)}%");

  if (percentage >= 90) {
    print("Excellent! Great Job!");
  } 
  else if (percentage >= 75) {
    print("Good! Keep Practicing!");
  }
   else {
    print("Keep Learning! You Can Improve!");
  }

 
 print("Quiz done");
}

git init
git add .
git commit -m "Created Dart Quiz Application"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main