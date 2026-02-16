import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Presentation/QuotePage.dart';
import 'Conteroller/quote_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => QuoteBloc(),
      child: const QuoteApp(),
    ),
  );
}

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Quote App",
      home: QuotePage(),
    );
  }
}
