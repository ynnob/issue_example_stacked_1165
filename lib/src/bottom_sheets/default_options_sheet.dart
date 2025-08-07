import 'package:flutter/cupertino.dart';
import 'package:stacked_services/stacked_services.dart';
import 'widget/bottom_sheet_tile.dart';

import 'models/bottom_sheet_data.dart';

class DefaultOptionsSheet extends StatelessWidget {
  final Function(SheetResponse<int>) completer;
  final SheetRequest<List<BottomSheetData>> request;

  const DefaultOptionsSheet({
    super.key,
    required this.completer,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    if (request.data == null || request.data!.isEmpty) {
      return const Center(
        child: Text("Error loading Data"),
      );
    }

    List<BottomSheetTile> tiles = [];
    for (var i = 0; i < request.data!.length; i++) {
      tiles.add(BottomSheetTile(
          bottomSheetData: request.data![i],
          onPressed: () =>
              completer(SheetResponse(data: request.data![i].id))));
    }

    return CupertinoActionSheet(
        cancelButton: CupertinoActionSheetAction(
          child: const Text('Abbrechen'),
          onPressed: () => Navigator.of(context)
              .pop(), // completer(SheetResponse(confirmed: false)),
        ),
        actions: tiles);
  }
}
