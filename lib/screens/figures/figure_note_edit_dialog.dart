import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kalis/core/utils/firestore_write_utils.dart';
import 'package:kalis/l10n/app_localizations.dart';
import 'package:kalis/models/figure_model.dart';
import 'package:kalis/providers/core_providers.dart';

class FigureNoteEditDialog extends ConsumerStatefulWidget {
  final FigureModel figure;

  const FigureNoteEditDialog({super.key, required this.figure});

  @override
  ConsumerState<FigureNoteEditDialog> createState() =>
      _FigureNoteEditDialogState();
}

class _FigureNoteEditDialogState extends ConsumerState<FigureNoteEditDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.figure.note);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lbl = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(lbl.editFigureNote),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 6,
        decoration: InputDecoration(hintText: lbl.figureNoteHint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(lbl.buttonCancel),
        ),
        FilledButton(onPressed: _save, child: Text(lbl.buttonSave)),
      ],
    );
  }

  void _save() {
    final repository = ref.read(figureRepositoryProvider);
    if (repository == null) return;

    final note = _controller.text.trim();
    detachFirestoreWrite(
      repository.update(widget.figure.copyWith(note: note)),
      operation: 'updating a figure note',
    );
    Navigator.of(context).pop(note);
  }
}
