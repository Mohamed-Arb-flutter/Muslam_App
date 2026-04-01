import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslimapp/cubit/cubit-get-muslam.dart';
import 'package:muslimapp/pages/home-page.dart';

void main() {
  runApp(const muslimapp());
}

class muslimapp extends StatelessWidget {
  const muslimapp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getdatacubit(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homepage()),
    );
  }
}
