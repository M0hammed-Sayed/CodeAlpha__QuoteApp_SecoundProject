import 'package:quote_app/Model/QuoteModel.dart';

abstract class QuoteState {}

class QuoteInitial extends QuoteState {}

class QuoteLoaded extends QuoteState {
  final List<QuoteModel> quotes;
  final QuoteModel currentQuote;

  QuoteLoaded({required this.quotes, required this.currentQuote});
}
