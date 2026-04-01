import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslimapp/cubit/cubit-get-muslam.dart';
import 'package:muslimapp/cubit/cubit-model-muslem.dart';
import 'package:muslimapp/pages/info-data.dart';
import 'package:muslimapp/pages/no-data.dart';
import 'package:muslimapp/pages/search-viwe.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "اذان اليوم",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return Searchviwe();
                  },
                ),
              );
            },
            icon: Icon(Icons.search, size: 30),
          ),
        ],
      ),
      body: BlocBuilder<getdatacubit, getmuslemstate>(
        builder: (context, State) {
          if (State is nodatastate) {
            return Nodata();
          } else if (State is infodatastate) {
            return Infodata();
          } else {
            return Text("error");
          }
        },
      ),
    );
  }
}
