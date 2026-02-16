import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'quote_event.dart';
import 'quote_state.dart';
import '../Model/QuoteModel.dart';

class QuoteBloc extends Bloc<QuoteEvent, QuoteState> {
  final Random _random = Random();

  QuoteBloc() : super(QuoteInitial()) {
    // ✅ Expanded list of initial quotes
    final initialQuotes = [
      QuoteModel(text: "Be yourself; everyone else is already taken.", author: "Oscar Wilde"),
      QuoteModel(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
      QuoteModel(text: "In the middle of every difficulty lies opportunity.", author: "Albert Einstein"),
      QuoteModel(text: "Success is not final, failure is not fatal: It is the courage to continue that counts.", author: "Winston Churchill"),
      QuoteModel(text: "Do what you can, with what you have, where you are.", author: "Theodore Roosevelt"),
      QuoteModel(text: "What we think, we become.", author: "Buddha"),
      QuoteModel(text: "Dream big and dare to fail.", author: "Norman Vaughan"),
      QuoteModel(text: "Happiness is not something ready made. It comes from your own actions.", author: "Dalai Lama"),
      QuoteModel(text: "Believe you can and you're halfway there.", author: "Theodore Roosevelt"),
      QuoteModel(text: "Life is what happens when you're busy making other plans.", author: "John Lennon"),
      QuoteModel(text: "Do not go where the path may lead, go instead where there is no path and leave a trail.", author: "Ralph Waldo Emerson"),
      QuoteModel(text: "It does not matter how slowly you go as long as you do not stop.", author: "Confucius"),
      QuoteModel(text: "Everything you can imagine is real.", author: "Pablo Picasso"),
      QuoteModel(text: "You miss 100% of the shots you don’t take.", author: "Wayne Gretzky"),
      QuoteModel(text: "The journey of a thousand miles begins with one step.", author: "Lao Tzu"),
      QuoteModel(text: "Keep your face always toward the sunshine—and shadows will fall behind you.", author: "Walt Whitman"),
      QuoteModel(text: "The best way to predict the future is to create it.", author: "Peter Drucker"),
      QuoteModel(text: "Act as if what you do makes a difference. It does.", author: "William James"),
      QuoteModel(text: "What lies behind us and what lies before us are tiny matters compared to what lies within us.", author: "Ralph Waldo Emerson"),
      QuoteModel(text: "Do not wait to strike till the iron is hot; but make it hot by striking.", author: "William Butler Yeats"),
      QuoteModel(text: "Don't count the days, make the days count.", author: "Muhammad Ali"),
      QuoteModel(text: "You have within you right now, everything you need to deal with whatever the world can throw at you.", author: "Brian Tracy"),
      QuoteModel(text: "Keep going. Be all in.", author: "Bryan Hutchinson"),
      QuoteModel(text: "It always seems impossible until it’s done.", author: "Nelson Mandela"),
      QuoteModel(text: "Small steps in the right direction can turn out to be the biggest step of your life.", author: "Naeem Callaway"),
      QuoteModel(text: "Everything you’ve ever wanted is on the other side of fear.", author: "George Addair"),
      QuoteModel(text: "The harder you work for something, the greater you'll feel when you achieve it.", author: "Unknown"),
      QuoteModel(text: "Push yourself, because no one else is going to do it for you.", author: "Unknown"),
      QuoteModel(text: "Sometimes later becomes never. Do it now.", author: "Unknown"),
      QuoteModel(text: "Great things never come from comfort zones.", author: "Unknown"),
      QuoteModel(text: "Dream it. Wish it. Do it.", author: "Unknown"),
    ];


    // Emit initial state with a random quote
    if (initialQuotes.isNotEmpty) {
      emit(QuoteLoaded(
        quotes: initialQuotes,
        currentQuote: initialQuotes[_random.nextInt(initialQuotes.length)],
      ));
    } else {
      emit(QuoteLoaded(
        quotes: [],
        currentQuote: QuoteModel(text: "No quotes available", author: ""),
      ));
    }

    // Event handlers
    on<NextQuote>((event, emit) {
      if (state is QuoteLoaded) {
        final currentState = state as QuoteLoaded;
        if (currentState.quotes.isNotEmpty) {
          final next = currentState.quotes[_random.nextInt(currentState.quotes.length)];
          emit(QuoteLoaded(quotes: currentState.quotes, currentQuote: next));
        }
      }
    });

    on<AddQuote>((event, emit) {
      if (state is QuoteLoaded) {
        final currentState = state as QuoteLoaded;
        final updatedQuotes = List<QuoteModel>.from(currentState.quotes)..add(event.quote);
        emit(QuoteLoaded(quotes: updatedQuotes, currentQuote: event.quote));
      }
    });

    on<DeleteQuote>((event, emit) {
      if (state is QuoteLoaded) {
        final currentState = state as QuoteLoaded;
        final updatedQuotes = List<QuoteModel>.from(currentState.quotes)..remove(event.quote);

        QuoteModel currentQuote;
        if (updatedQuotes.isEmpty) {
          currentQuote = QuoteModel(text: "No quotes available", author: "");
        } else {
          currentQuote = updatedQuotes[_random.nextInt(updatedQuotes.length)];
        }

        emit(QuoteLoaded(quotes: updatedQuotes, currentQuote: currentQuote));
      }
    });
  }
}
