import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kalis/core/utils/firestore_write_utils.dart';
import 'package:kalis/l10n/app_localizations.dart';
import '../../models/figure_model.dart';
import '../../models/training_planned_model.dart';
import '../../providers/planning_providers.dart';
import '../../providers/core_providers.dart';
import '../../core/utils/date_utils.dart';
import '../../widgets/figure_card.dart';
import '../../providers/place_providers.dart';

class AddFigureToDayDialog extends ConsumerStatefulWidget {
  final DateTime date;

  const AddFigureToDayDialog({super.key, required this.date});

  @override
  ConsumerState<AddFigureToDayDialog> createState() =>
      _AddFigureToDayDialogState();
}

class _AddFigureToDayDialogState extends ConsumerState<AddFigureToDayDialog> {
  String? _selectedPlaceId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lbl = AppLocalizations.of(context)!;
    final availableAsync = ref.watch(
      availableFiguresForDayProvider((
        date: widget.date,
        placeId: _selectedPlaceId,
      )),
    );
    final showLearned = ref.watch(showLearnedProvider);
    final placesAsync = ref.watch(placesProvider);

    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      title: Row(
        children: [
          Expanded(
            child: Text(
              '${lbl.addFigure}\n${widget.date.toShortLabel(Localizations.localeOf(context))}',
              style: theme.textTheme.titleMedium,
            ),
          ),
          Tooltip(
            message: lbl.showLearnedFigures,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(FigureState.learned.icon),
                SizedBox(width: 8),
                Switch(
                  value: showLearned,
                  onChanged: (_) =>
                      ref.read(showLearnedProvider.notifier).toggle(),
                ),
              ],
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Places chips
            placesAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (places) {
                if (places.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: places.map((p) {
                        final selected = p.id == _selectedPlaceId;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(p.name),
                            selected: selected,
                            showCheckmark: false,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: selected
                                    ? Colors.transparent
                                    : theme.colorScheme.outlineVariant,
                              ),
                            ),
                            selectedColor: theme.colorScheme.primaryContainer,
                            backgroundColor: theme
                                .colorScheme
                                .surfaceContainerHighest
                                .withValues(alpha: 0.4),
                            labelStyle: theme.textTheme.bodyMedium?.copyWith(
                              color: selected
                                  ? theme.colorScheme.onPrimaryContainer
                                  : theme.colorScheme.onSurface,
                              fontWeight: selected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                            onSelected: (v) {
                              setState(
                                () => _selectedPlaceId = v ? p.id : null,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                );
              },
            ),

            const Divider(),
            Flexible(
              child: availableAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Erreur : $e'),
                data: (figures) {
                  if (figures.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        lbl.noFigureAvailable,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: figures.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 4),
                    itemBuilder: (context, index) {
                      final figure = figures[index];
                      return FigureCard(
                        figure: figure,
                        onTap: () => _addFigure(context, ref, figure),
                        referenceDate: widget.date,
                        inkEffect: false,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(lbl.buttonClose),
        ),
      ],
    );
  }

  void _addFigure(
    BuildContext context,
    WidgetRef ref,
    FigureModel figure,
  ) async {
    final repository = ref.read(trainingPlannedRepositoryProvider);
    if (repository == null) return;

    detachFirestoreWrite(
      repository.add(
        TrainingPlannedModel(figureId: figure.id, date: widget.date),
      ),
      operation: 'adding a figure to the plan',
    );
  }
}
