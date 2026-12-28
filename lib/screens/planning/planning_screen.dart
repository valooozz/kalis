import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kalis/core/utils/firestore_write_utils.dart';
import 'package:kalis/l10n/app_localizations.dart';
import 'package:kalis/screens/planning/begin_learning_dialog.dart';
import 'package:kalis/screens/planning/past_planning_dialog.dart';
import 'package:kalis/screens/planning/swap_days_dialog.dart';
import 'package:kalis/screens/planning/training_dates_dialog.dart';
import '../../models/figure_model.dart';
import '../../providers/planning_providers.dart';
import '../../providers/today_providers.dart';
import '../../widgets/figure_square_card.dart';
import '../../providers/core_providers.dart';
import '../../providers/weekly_activities_providers.dart';
import '../../core/utils/date_utils.dart';
import 'add_figure_to_day_dialog.dart';
import 'weekly_activities_dialog.dart';
import '../../widgets/help_dialog_button.dart';

class PlanningScreen extends ConsumerWidget {
  const PlanningScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lbl = AppLocalizations.of(context)!;
    final today = ref.watch(todayProvider);
    final days = List.generate(14, today.addCalendarDays);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 120,
            actions: [
              HelpDialogButton(
                tooltip: lbl.planningHelpTitle,
                title: lbl.planningHelpTitle,
                content: lbl.planningHelpContent,
                closeLabel: lbl.buttonClose,
              ),
              IconButton(
                icon: const Icon(Icons.event_note),
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => const WeeklyActivitiesDialog(),
                ),
                tooltip: lbl.weeklyActivitiesTooltip,
              ),
              IconButton(
                icon: const Icon(Icons.swap_horiz),
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => const SwapDaysDialog(),
                ),
                tooltip: lbl.swapDaysTooltip,
              ),
              IconButton(
                icon: const Icon(Icons.history),
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => const PastPlanningDialog(),
                ),
                tooltip: lbl.pastPlanningTitle,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(lbl.planningScreenTitle),
              titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
            ),
          ),
          for (final day in days) ...[
            _DayHeader(date: day),
            _DayContent(date: day),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}

// Header persistant pour chaque jour
class _DayHeader extends ConsumerWidget {
  final DateTime date;

  const _DayHeader({required this.date});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final lbl = AppLocalizations.of(context)!;
    final isToday = date.isToday;
    final activity = ref
        .watch(weeklyActivitiesProvider)
        .valueOrNull
        ?.activityFor(date)
        .trim();

    return SliverPersistentHeader(
      delegate: _DayHeaderDelegate(
        child: Container(
          color: theme.scaffoldBackgroundColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              GestureDetector(
                onLongPress: () => _clearDay(context, ref, date),
                child: Text(
                  isToday
                      ? lbl.today
                      : date.toShortLabel(Localizations.localeOf(context)),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isToday
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ),
              if (activity != null && activity.isNotEmpty) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      activity,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _clearDay(BuildContext context, WidgetRef ref, DateTime date) {
    detachFirestoreWrite(
      _clearDayAfterCheck(context, ref, date),
      operation: 'clearing planned figures for a day',
    );
  }

  Future<void> _clearDayAfterCheck(
    BuildContext context,
    WidgetRef ref,
    DateTime date,
  ) async {
    final figures = ref.read(figuresForDayProvider(date)).valueOrNull;
    if (figures == null || figures.isEmpty || !context.mounted) return;

    final lbl = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(lbl.clearPlanningDayTitle),
        content: Text(lbl.clearPlanningDayConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(lbl.buttonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(lbl.buttonConfirm),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    final repository = ref.read(trainingPlannedRepositoryProvider);
    if (repository == null) return;
    await repository.removeAllForDate(date);
  }
}

class _DayHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _DayHeaderDelegate({required this.child});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => child;

  @override
  double get maxExtent => 36;

  @override
  double get minExtent => 36;

  @override
  bool shouldRebuild(covariant _DayHeaderDelegate oldDelegate) =>
      oldDelegate.child != child;
}

// Contenu d'un jour : grille de figures + bouton d'ajout
class _DayContent extends ConsumerWidget {
  final DateTime date;

  const _DayContent({required this.date});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final figuresAsync = ref.watch(figuresForDayProvider(date));

    return SliverToBoxAdapter(
      child: figuresAsync.when(
        loading: () => const SizedBox(
          height: 80,
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => Text('Erreur : $e'),
        data: (figures) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...figures.map(
                  (figure) => SizedBox(
                    width: _cardSize(context),
                    height: _cardSize(context),
                    child: FigureSquareCard(
                      figure: figure,
                      onTap: () => _openDatesDialog(context, ref, figure, date),
                      onLongPress: () =>
                          _removeFigure(context, ref, figure, date),
                    ),
                  ),
                ),
                // Bouton d'ajout
                SizedBox(
                  width: _cardSize(context),
                  height: _cardSize(context),
                  child: _AddFigureButton(date: date),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  double _cardSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return (screenWidth - 32 - 16) / 3;
  }

  void _removeFigure(
    BuildContext context,
    WidgetRef ref,
    FigureModel figure,
    DateTime date,
  ) {
    detachFirestoreWrite(
      _removeFigureAfterCheck(context, ref, figure, date),
      operation: 'removing a figure from the plan',
    );
  }

  Future<void> _removeFigureAfterCheck(
    BuildContext context,
    WidgetRef ref,
    FigureModel figure,
    DateTime date,
  ) async {
    final plannedRepository = ref.read(trainingPlannedRepositoryProvider);
    final doneRepository = ref.read(trainingDoneRepositoryProvider);
    if (plannedRepository == null || doneRepository == null) return;

    // Vérification uniquement pour aujourd'hui
    final today = ref.read(todayProvider);
    if (date.isSameDay(today)) {
      final isDone = await doneRepository.exists(figure.id, date);
      if (isDone) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.cannotRemoveDoneFigure,
              ),
            ),
          );
        }
        return;
      }
    }

    await plannedRepository.remove(figure.id, date);
  }

  Future<void> _openDatesDialog(
    BuildContext context,
    WidgetRef ref,
    FigureModel figure,
    DateTime date,
  ) async {
    await showDialog(
      context: context,
      builder: (_) => TrainingDatesDialog(figure: figure, date: date),
    );
  }
}

class _AddFigureButton extends StatelessWidget {
  final DateTime date;

  const _AddFigureButton({required this.date});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: () => showDialog(
          context: context,
          builder: (_) => AddFigureToDayDialog(date: date),
        ),
        onLongPress: () => showDialog(
          context: context,
          builder: (_) => BeginLearningDialog(date: date),
        ),
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Icon(Icons.add, color: theme.colorScheme.primary, size: 32),
        ),
      ),
    );
  }
}
