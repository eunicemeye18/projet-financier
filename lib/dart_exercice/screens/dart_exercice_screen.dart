import 'dart:math';

import 'package:flutter/material.dart';
// import 'dart:math';

class DartExerciceScreen extends StatefulWidget {
  const DartExerciceScreen({super.key});

  @override
  State<DartExerciceScreen> createState() => _DartExerciceScreenState();
}

class _DartExerciceScreenState extends State<DartExerciceScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fistNumberController = TextEditingController();
  // final TextEditingController _secondNumberController = TextEditingController();
  // final TextEditingController _threeNumberController = TextEditingController();
  final List<TextEditingController> numberListController = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  int limite = 0;
  List<int> number = [];
  int? result;
  String? text;
  int sumList = 0;
  bool estP = false;
  double note = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: limite < 10 ? 
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Nombre Magic",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Vous avez seulement 5 essais",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(controller: _fistNumberController, decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
                    ),
                    // Expanded(
                    //   child: TextFormField(controller: _secondNumberController),
                    // ),
                    // Expanded(
                    //   child: TextFormField(controller: _threeNumberController),
                    // ),
                  ],
                ),
                // Row(
                //   children: List.generate(
                //     numberListController.length,
                //     (index) => Expanded(
                //       child: TextFormField(
                //         controller: numberListController[index],
                //       ),
                //     ),
                //   ),
                // ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // result = addTwoNumbers(
                    //   int.parse(_fistNumberController.text),
                    //   int.parse(_secondNumberController.text),
                    // );
                    text = magicNumber(
                      // listConvertion(numberListController),
                      int.parse(_fistNumberController.text),
                      // int.parse(_secondNumberController.text) as double,
                      // int.parse(_threeNumberController.text) as String,
                    );
                    setState(() {
                      limite ++;
                    });
                  },
                  child: Text("Résultats"),
                ),
                const SizedBox(height: 20),
                if (text != null)
                  Text(
                    // "Le nombre d'occurence est $result",

                    // estP
                    //     ? "Ce nombre est parfait"
                    //     : "Ce nombre n'est pas parfait",
                    text!,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
              ],
            ) : Text(
                "Formulaire bloqué, revenez plus tard",
                style: TextStyle(fontSize: 25),
              ),
          ),
        ),
      ),
    );
    //);
  }

  // int addTwoNumbers(int fistNumber, int secondNumber) {
  //   return fistNumber + secondNumber;
  // }

  // String isPeer(int num1, int num2) {
  //   int somme = num1 + num2;
  //   if (somme % 2 == 0) {
  //     return "La somme de $num1 et de $num2 est Pair";
  //   } else {
  //     return "La somme de $num1 et de $num2 est Impair";
  //   }
  // }

  // String addiction(int nbr) {
  //   int sommes = 0;
  //   for (int i = 0; i <= nbr; i++) {
  //     sommes += i;
  //   }
  //   return "La somme est $sommes";
  // }

  //équation du second degré
  // String equation(double a, double b, double c) {
  //   double delta = b * b - 4 * a * c;
  //   if (delta > 0) {
  //     double racineDelta = pow(delta, 0.5).toDouble();
  //     double x1 = (-b - racineDelta) / (2 * a);
  //     double x2 = (-b + racineDelta) / (2 * a);
  //     return "Deux solutions : x1 = $x1 et x2 = $x2";
  //   } else if (delta == 0) {
  //     double x = -b / (2 * a);
  //     return "Une solution : x = $x";
  //   } else {
  //     return "Pas de solution réelle";
  //   }
  // }

  //pourcentage de réduction
  // String pourcentageDeReduction(
  //   double prix,
  //   double pourcentage,
  //   double prixFinal,
  // ) {
  //   if (prix > 0 && pourcentage > 0) {
  //     prixFinal = prix * (1 - pourcentage / 100);
  //   }
  //   return "Le prix après réduction est : $prixFinal";
  // }

  //convertis heure en seconde
  // String convertion(int heure, int min, int seconde) {
  //   int totalSeconde = (heure * 3600) + (min * 60) + seconde;
  //   return
  //   "La convertion de $heure h:$min m:$seconde s en seconde est $totalSeconde";
  // }

  //nombre premier
  // bool estPremier(int n) {
  //   if (n <= 1) {
  //     return false;
  //   }
  //   for (int i = 2; i <= (n / i); i++) {
  //     if (n % i == 0) {
  //       return false;
  //     }
  //   }
  //   return true;
  // }
  //somme des diviseurs  d'un nombre
  // int sommeDiviseurs(int n) {
  //   int somme = 0;
  //   for (int i = 1; i <= (n / 2); i++) {
  //     if (n % i == 0) {
  //       somme += i;
  //     }
  //   }
  //   return somme;
  // }

  //somme des éléments d'un tableau
  // int sumListElement(List<TextEditingController> numberListController) {
  //   List<int> numberList = [];
  //   int somme = 0;
  //   for (int i = 0; i <= (numberListController.length - 1); i++) {
  //     numberList.add(int.parse(numberListController[i].text));
  //   }

  //   for (int i = 0; i <= (numberList.length - 1); i++) {
  //     somme += numberList[i];
  //   }
  //   return somme;
  // }

  //si un nombre est dans une liste
  // bool findTheNumber(List<int> numberList, int nbre) {
  //   List<int> numberList = [];
  //   for (int i = 0; i <= (numberListController.length - 1); i++) {
  //     numberList.add(int.parse(numberListController[i].text));
  //   }

  //   for (int i = 0; i <= (numberList.length - 1); i++) {
  //     if (nbre == numberList[i]) return true;
  //   }
  //   return false;
  // }

  List<int> listConvertion(List<TextEditingController> numberList) {
    List<int> numberList = [];
    for (int i = 0; i <= (numberListController.length - 1); i++) {
      numberList.add(int.parse(numberListController[i].text));
    }
    return numberList;
  }

  //programme qui prend un tableau et inverse le tableau
  // List<int> reverseTheList(List<int> numberList1) {
  //   List<int> numberList2 = [];
  //   for (int i = numberList1.length - 1; i >= 0; i--) {
  //     numberList2.add(numberList1[i]);
  //   }
  //   return numberList2;
  // }

  //calcule de moyenne
  // double moyenneStudent(List<int> notes) {
  //   double somme = 0;
  //   double moyenne = 0;
  //   for (int i = 0; i <= (notes.length - 1); i++) {
  //     somme += notes[i];
  //   }
  //   moyenne = somme / notes.length;
  //   return moyenne;
  // }

  //nombres amicaux
  // bool friendlyNumbers(int num1, int num2) {
  //   return sommeDiviseurs(num1) == num2 && sommeDiviseurs(num2) == num1;
  // }

  //fizzbuzz
  // String comparaison(int n) {
  //   if (n % 3 == 0) {
  //     return "FIZZ";
  //   } else if (n % 5 == 0) {
  //     return "BUZZ";
  //   } else if (n % 3 == 0 && n % 5 == 0) {
  //     return "FIZZBUZZ";
  //   } else {
  //     return "Le nombre n'est divisible par aucun de ces nombres";
  //   }
  // }

  //nombre parfait
  // bool perfectNumber(int num) {
  //   if(sommeDiviseurs(num) == num){
  //     return true;
  //   } else {
  //     return false;
  //   }
  // }

  // qui prend une liste d'entier et renvoie une liste d'entier pair

  // List<int> peerNumberList(List<int> numberList) {
  //   List<int> numberList2 = [];
  //   for (int i = 0; i < numberList.length; i++) {
  //     int value = numberList[i];
  //   if (value % 2 == 0 && !numberList2.contains(value)) {
  //     numberList2.add(value);
  //     }
  //   }
  //   return numberList2;
  // }

  // nombre d'occurence d'un nombre
  // int numberOccurences(List<int> listInt, int occurence) {
  //   int n = 0;
  //   for (int i = 0; i <= listInt.length - 1; i++) {
  //     if (listInt[i] == occurence) {
  //       n++;
  //     }
  //   }
  //   return n;
  // }

  // entre trois nombre lequel est le plus grand
  // String comparaison(int num1, int num2, int num3) {
  //   if (num1 >= num2 && num1 >= num3) {
  //     return "$num1 est le plus grand";
  //   } else if (num2 >= num1 && num2 >= num3) {
  //     return "$num2 est le plus grand";
  //   } else {
  //     return "$num3 est le plus grand";
  //   }
  // }

  //calcul mental
  // double calculMental(double a, double b, String operateur) {
  //   if (operateur == '+') {
  //     return a + b;
  //   } else if (operateur == '-') {
  //     return a - b;
  //   } else if (operateur == '*') {
  //     return a * b;
  //   } else if (operateur == '/') {
  //     if (b != 0) {
  //       return a / b;
  //     } else {
  //       return 0;
  //     }
  //   } else {
  //     return a + b;
  //   }
  // }

  //nombre magic
  String magicNumber(int num) {
    Random ramdom = Random();
    int number = ramdom.nextInt(1000);
    if (number == num) {
      return "Félicitation";
    } else if (number > num) {
      return "Votre nombre est trop petit";
    } else if (number < num) {
      return "Votre nombre est trop grand";
    } else {
      return "Essayez encore";
    }
  }
  //simulateure de prêt
  // String moneyLoan(int num) {
  //   Random ramdom = Random();
  //   int number = ramdom.nextInt(1000);
  //   if (number == num) {
  //     return "Félicitation votre prêt a été éffectuer avec succès";
  //   } else if (number > num) {
  //     return "Félicitation votre prêt a été éffectuer avec succès";
  //   } else if (number < num) {
  //     return "Désolée le montant que vous demander est trop élévée";
  //   } else {
  //     return "Vous ne pouvez pas souscrire à ce prêt";
  //   }
  // }
  //pierre feuille ciseaux
  // String game(String choiceUsers) {
  //   Random ramdom = Random();
  //   List<String>  choices=["Pierre", "Feuille", "Ciseaux"] ;
  //   String computerChoice = choices[ramdom.nextInt(computerChoice.length)];
  //   if (computerChoice == choiceUsers) {
  //     return "Egalité";
  //   } else if (choiceUsers == "Pierre" && computerChoice == "Ciseaux") || (choiceUsers == "Feuille" && computerChoice == "Pierre") || (choiceUsers == "Ciseaux" && computerChoice == "Feuille") {
  //     return "Vous avez Gagné";
  //   } else {
  //     return "Vous avez perdue";
  //   }
  // }


  //supprime un nombre dans une liste
}
