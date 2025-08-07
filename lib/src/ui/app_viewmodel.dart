import 'dart:async';

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class AppViewModel extends FutureViewModel<void> {
  @override
  Future<void> futureToRun() => initApp();

  Future<void> initApp() async {
    // await Navigator.of(
    //   StackedService.navigatorKey!.currentContext!,
    // ).pushReplacement(
    //   MaterialPageRoute(builder: (context) => const LoginView()),
    // );
  }
}
