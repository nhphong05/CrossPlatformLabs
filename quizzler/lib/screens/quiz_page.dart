import 'package:flutter/material.dart';

import '../data/questions.dart';
import '../widgets/answer_button.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _questionIndex = 0;
  int _score = 0;
  final List<bool> _answerResults = [];

  bool get _isComplete => _questionIndex >= questions.length;

  void _answer(bool answer) {
    if (_isComplete) return;

    setState(() {
      if (answer == questions[_questionIndex].answer) {
        _score++;
      }
      _answerResults.add(answer == questions[_questionIndex].answer);
      _questionIndex++;
    });
  }

  void _restart() {
    setState(() {
      _questionIndex = 0;
      _score = 0;
      _answerResults.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF102A43),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.quiz_rounded, color: Color(0xFF35C9A5)),
                  const SizedBox(width: 8),
                  const Text(
                    'QUIZZLER',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Điểm: $_score',
                    style: const TextStyle(
                      color: Color(0xFFB8C7D9),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              LinearProgressIndicator(
                value: _isComplete ? 1 : _questionIndex / questions.length,
                minHeight: 6,
                borderRadius: BorderRadius.circular(8),
                backgroundColor: const Color(0xFF334E68),
                color: const Color(0xFF35C9A5),
              ),
              const SizedBox(height: 12),
              Text(
                _isComplete
                    ? 'Hoàn thành ${questions.length} câu hỏi'
                    : 'Câu ${_questionIndex + 1} / ${questions.length}',
                style: const TextStyle(color: Color(0xFFB8C7D9)),
              ),
              Expanded(
                child: Center(
                  child: _isComplete
                      ? _buildResult()
                      : Text(
                          questions[_questionIndex].text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 27,
                            height: 1.45,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
              if (_isComplete)
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: FilledButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('CHƠI LẠI'),
                  ),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: AnswerButton(
                        label: 'ĐÚNG',
                        icon: Icons.check_rounded,
                        color: const Color(0xFF35C9A5),
                        onPressed: () => _answer(true),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: AnswerButton(
                        label: 'SAI',
                        icon: Icons.close_rounded,
                        color: const Color(0xFFFF6B6B),
                        onPressed: () => _answer(false),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  for (final isCorrect in _answerResults)
                    Icon(
                      isCorrect ? Icons.check_circle : Icons.cancel,
                      color: isCorrect
                          ? const Color(0xFF35C9A5)
                          : const Color(0xFFFF6B6B),
                      size: 22,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.emoji_events_rounded,
          size: 76,
          color: Color(0xFFFFD166),
        ),
        const SizedBox(height: 20),
        const Text(
          'Hoàn thành!',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Bạn trả lời đúng $_score / ${questions.length} câu',
          style: const TextStyle(fontSize: 18, color: Color(0xFFB8C7D9)),
        ),
      ],
    );
  }
}
