import 'dart:convert';
import 'dart:io';

import 'package:imc_app/classes/calculate_imc.dart';
import 'package:imc_app/classes/pessoa.dart';
import 'package:imc_app/exception/invalid_name_exception.dart';

void getUserIMC() {
  try {
    print('Digite o seu nome:');
    var userName = stdin.readLineSync(encoding: utf8);

    print('Digite seu peso: (Ex.: 65)');
    var userWeight = double.parse(
      stdin.readLineSync(encoding: utf8).toString(),
    );

    print('Digite sua altura: (Ex.: 1.70)');
    var userHeight = double.parse(
      stdin.readLineSync(encoding: utf8).toString(),
    );

    if (userName == null || userName.isEmpty) throw InvalidNameException();

    var userPessoa = Pessoa(userName, userWeight, userHeight);

    print('Calcular seu IMC? Digite "S" ou "N"');
    var answer = stdin.readLineSync(encoding: utf8);

    if (answer!.toLowerCase() == 's') {
      var resultIMC = CalculateImc.calculate(
        userPessoa.getWeight(),
        userPessoa.getHeight(),
      );

      print(
        ' >>>> O usuario ${userPessoa.getName()} tem o IMC = $resultIMC <<<<',
      );
    }
  } on InvalidNameException {
    print(InvalidNameException());
  } catch (error) {
    print(error);
  }
}
