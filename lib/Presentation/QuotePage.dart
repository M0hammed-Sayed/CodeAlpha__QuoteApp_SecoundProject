import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Conteroller/quote_bloc.dart';
import '../Conteroller/quote_event.dart';
import '../Conteroller/quote_state.dart';
import '../Model/QuoteModel.dart';

class QuotePage extends StatelessWidget {
  const QuotePage({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalMargin = 24.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Quote App",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFa8edea), Color(0xFFfed6e3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFa8edea), Color(0xFFfed6e3), Color(0xFFf5f7fa)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<QuoteBloc, QuoteState>(
            builder: (context, state) {
              if (state is QuoteLoaded && state.quotes.isNotEmpty) {
                final currentQuote = state.currentQuote;

                final buttonWidth = MediaQuery.of(context).size.width - (horizontalMargin * 2);

                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Quote Card
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                '"${currentQuote.text}"',
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                  fontStyle: FontStyle.italic,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                currentQuote.author.isNotEmpty ? '- ${currentQuote.author}' : '',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black54,
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Buttons
                        Column(
                          children: [
                            _gradientButton(
                              text: "New Quote",
                              colors: [Color(0xFFF6EF65), Color(0xFFf5f7fa)],
                              onTap: () => context.read<QuoteBloc>().add(NextQuote()),
                              width: buttonWidth,
                            ),
                            const SizedBox(height: 12),
                            _gradientButton(
                              text: "Add Quote",
                              colors: [Color(0xFF65F687), Color(0xFFa8edea)],
                              onTap: () => _showAddQuoteDialog(context, buttonWidth),
                              width: buttonWidth,
                            ),
                            const SizedBox(height: 12),
                            _gradientButton(
                              text: "Delete Quote",
                              colors: [Color(0xFFFF7E5F), Color(0xFFfed6e3)],
                              onTap: () {
                                context.read<QuoteBloc>().add(DeleteQuote(currentQuote));
                              },
                              width: buttonWidth,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }

              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Gradient Button Widget
  Widget _gradientButton({
    required String text,
    required List<Color> colors,
    required VoidCallback onTap,
    double? width,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ),
      ),
    );
  }

  // Add Quote Dialog
  void _showAddQuoteDialog(BuildContext context, double width) {
    final textController = TextEditingController();
    final authorController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: width,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFa8edea), Color(0xFFfed6e3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Add New Quote",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: textController,
                    decoration: InputDecoration(
                      hintText: "Quote",
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: authorController,
                    decoration: InputDecoration(
                      hintText: "Author",
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _gradientButton(
                    text: "Add",
                    colors: [Color(0xFFa8edea), Color(0xFFfed6e3)],
                    onTap: () {
                      if (textController.text.isNotEmpty &&
                          authorController.text.isNotEmpty) {
                        context.read<QuoteBloc>().add(
                          AddQuote(
                            QuoteModel(
                              text: textController.text,
                              author: authorController.text,
                            ),
                          ),
                        );
                        Navigator.pop(ctx);
                      }
                    },
                    width: width,
                  ),
                  const SizedBox(height: 12),
                  _gradientButton(
                    text: "Cancel",
                    colors: [Colors.grey, Colors.grey],
                    onTap: () => Navigator.pop(ctx),
                    width: width,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
