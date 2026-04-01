import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslimapp/cubit/cubit-get-muslam.dart';
import 'package:muslimapp/pages/home-page.dart';
import 'package:muslimapp/pages/info-data.dart';

class Searchviwe extends StatelessWidget {
  const Searchviwe({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search City")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Search",
                hintText: "ابحث عن مدينتك...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              onSubmitted: (value) {
                var Getdatacubit = BlocProvider.of<getdatacubit>(context);
                Getdatacubit.getdata(value: value);
                Navigator.of(context).pop(Infodata());
              },
            ),
          ),
        ],
      ),
    );
  }
}
