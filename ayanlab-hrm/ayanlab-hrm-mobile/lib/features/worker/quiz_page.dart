import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Quiz list + attempt + result (M3-14).
class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    final groups = <String, List<QuizItem>>{};
    for (final q in store.quizzes) {
      groups.putIfAbsent(q.group, () => []).add(q);
    }

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiQuizzes, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          for (final entry in groups.entries) ...[
            Text(entry.key, style: S.section(context)),
            const SizedBox(height: 8),
            for (final q in entry.value)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  q.passed == true
                      ? Icons.check_circle
                      : Icons.add_circle_outline,
                  color: q.passed == true ? S.green : const Color(0xFF0037B0),
                ),
                title: Text(loc.takeQuiz(q.name)),
                subtitle: Text(
                  q.passed == true
                      ? loc.passedScorePercent(q.attemptScore ?? 0)
                      : loc.passScorePercent(q.passScore),
                ),
                onTap: q.passed == true
                    ? null
                    : () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => _QuizAttemptPage(quizId: q.id),
                          ),
                        ),
              ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _QuizAttemptPage extends StatefulWidget {
  const _QuizAttemptPage({required this.quizId});

  final String quizId;

  @override
  State<_QuizAttemptPage> createState() => _QuizAttemptPageState();
}

class _QuizAttemptPageState extends State<_QuizAttemptPage> {
  int? _score;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    QuizItem? quiz;
    for (final q in store.quizzes) {
      if (q.id == widget.quizId) {
        quiz = q;
        break;
      }
    }
    if (quiz == null) {
      return Scaffold(body: Center(child: Text(loc.uiQuizNotFound)));
    }

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(quiz.name, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _score == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    loc.uiMockQuizTapSubmitTo,
                    style: S.caption(context),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () {
                      final result = store.attemptQuiz(widget.quizId, 85);
                      setState(() => _score = result?.attemptScore);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0037B0),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(loc.uiSubmitAnswers),
                  ),
                ],
              )
            : Column(
                children: [
                  Icon(
                    (_score ?? 0) >= quiz.passScore
                        ? Icons.celebration
                        : Icons.sentiment_dissatisfied,
                    size: 64,
                    color: (_score ?? 0) >= quiz.passScore
                        ? S.green
                        : S.danger,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    (_score ?? 0) >= quiz.passScore ? loc.uiPassed : loc.uiNotPassed,
                    style: S.section(context).copyWith(fontSize: 22),
                  ),
                  Text(loc.scoreNeed(_score ?? 0, quiz.passScore),
                      style: S.caption(context)),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => Navigator.pop(context),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0037B0),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(loc.uiDone),
                  ),
                ],
              ),
      ),
    );
  }
}
