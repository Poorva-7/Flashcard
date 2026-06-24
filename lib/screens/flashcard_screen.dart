import 'package:flutter/material.dart';
import 'package:flashcard/models/flashcard.dart';
import 'package:flashcard/utils/profile_manager.dart';

class FlashcardHomePage extends StatefulWidget {
  final FlashcardCategory category;

  const FlashcardHomePage({super.key, required this.category});

  @override
  State<FlashcardHomePage> createState() => _FlashcardHomePageState();
}

class _FlashcardHomePageState extends State<FlashcardHomePage> {
  late List<Flashcard> _flashcards;

  int _currentIndex = 0;
  bool _showAnswer = false;

  @override
  void initState() {
    super.initState();
    _loadFlashcards();
    profileManager.updateStreakIfNeeded();
  }

  void _loadFlashcards() {
    _flashcards = initialFlashcards
        .where((map) => map['category'] == widget.category.name)
        .map((map) {
      return Flashcard(
        question: map['question']!,
        answer: map['answer']!,
        category: FlashcardCategory.values.firstWhere(
          (e) => e.name == map['category'],
          orElse: () => FlashcardCategory.generalKnowledge,
        ),
      );
    }).toList();
    _currentIndex = 0;
    _showAnswer = false;
  }

  void _nextCard() {
    if (_currentIndex < _flashcards.length - 1) {
      profileManager.addScore(2);
      setState(() {
        _currentIndex++;
        _showAnswer = false;
      });
    }
  }

  void _previousCard() {
    if (_currentIndex > 0) {
      profileManager.addScore(2);
      setState(() {
        _currentIndex--;
        _showAnswer = false;
      });
    }
  }

  void _toggleAnswer() {
    profileManager.addScore(5);
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  void _addFlashcard() {
    _showFlashcardDialog();
  }

  void _editFlashcard() {
    _showFlashcardDialog(
      question: _flashcards[_currentIndex].question,
      answer: _flashcards[_currentIndex].answer,
      isEdit: true,
    );
  }

  void _deleteFlashcard() {
    setState(() {
      if (_flashcards.length > 1) {
        _flashcards.removeAt(_currentIndex);
        if (_currentIndex >= _flashcards.length) {
          _currentIndex = _flashcards.length - 1;
        }
        _showAnswer = false;
      }
    });
  }

  Future<void> _showFlashcardDialog({
    String? question,
    String? answer,
    bool isEdit = false,
  }) async {
    final TextEditingController questionController = TextEditingController(text: question ?? '');
    final TextEditingController answerController = TextEditingController(text: answer ?? '');

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? 'Edit Flashcard' : 'Add Flashcard'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: 'Question',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: 'Answer',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text(isEdit ? 'Update' : 'Add')),
        ],
      ),
    );

    if (result == true && mounted) {
      setState(() {
        final categoryName = widget.category.name;

        if (isEdit) {
          _flashcards[_currentIndex] = Flashcard(
            question: questionController.text.trim(),
            answer: answerController.text.trim(),
            category: widget.category,
          );
        } else {
          _flashcards.add(Flashcard(
            question: questionController.text.trim(),
            answer: answerController.text.trim(),
            category: widget.category,
          ));
          _currentIndex = _flashcards.length - 1;
        }
        _showAnswer = false;

        initialFlashcards.add({
          "question": questionController.text.trim(),
          "answer": answerController.text.trim(),
          "category": categoryName,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final flashcard = _flashcards[_currentIndex];
    final isDeleteDisabled = _flashcards.length <= 1;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(categoryNames[widget.category]!),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Card ${_currentIndex + 1} of ${_flashcards.length}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 32),
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primaryContainer,
                        Theme.of(context).colorScheme.secondaryContainer,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          _showAnswer ? 'Answer' : 'Question',
                          style: Theme.of(context).textTheme.labelLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _showAnswer ? flashcard.answer : flashcard.question,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _toggleAnswer,
                icon: Icon(_showAnswer ? Icons.visibility : Icons.visibility_off),
                label: Text(_showAnswer ? 'Hide Answer' : 'Show Answer'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _currentIndex > 0 ? _previousCard : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton.icon(
                      onPressed: _currentIndex < _flashcards.length - 1 ? _nextCard : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton.filled(
                  onPressed: _addFlashcard,
                  icon: const Icon(Icons.add),
                  tooltip: 'Add Flashcard',
                ),
                IconButton.filled(
                  onPressed: _editFlashcard,
                  icon: const Icon(Icons.edit),
                  tooltip: 'Edit',
                ),
                IconButton(
                  onPressed: isDeleteDisabled ? null : _deleteFlashcard,
                  icon: const Icon(Icons.delete),
                  tooltip: 'Delete',
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
                      if (states.contains(WidgetState.disabled)) {
                        return Theme.of(context).colorScheme.surfaceContainerHighest;
                      }
                      return Colors.redAccent;
                    }),
                    foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
                      if (states.contains(WidgetState.disabled)) {
                        return Theme.of(context).colorScheme.onSurfaceVariant;
                      }
                      return Colors.white;
                    }),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}