import 'package:quote_app/Model/QuoteModel.dart';

abstract class QuoteEvent {}

class NextQuote extends QuoteEvent {}

class AddQuote extends QuoteEvent {
  final QuoteModel quote;
  AddQuote(this.quote);
}

class DeleteQuote extends QuoteEvent {
  final QuoteModel quote;
  DeleteQuote(this.quote);
}
