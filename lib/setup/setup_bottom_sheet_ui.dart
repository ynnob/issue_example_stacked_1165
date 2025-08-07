import 'package:stacked_services/stacked_services.dart';
import '../src/app.locator.dart';
import '../src/bottom_sheets/default_options_sheet.dart';
import '../src/bottom_sheets/models/bottom_sheet_data.dart';

import '../enums/bottom_sheet_type.dart';

void setupBottomSheetUi() {
  final bottomSheetService = loc<BottomSheetService>();

  final Map<dynamic, SheetBuilder> builders = {
    BottomSheetType.defaultSheet: (context, request, completer) =>
        DefaultOptionsSheet(
          completer: completer,
          request: request as SheetRequest<List<BottomSheetData>>,
        ),
    // @stacked-bottom-sheet-builder
  };

  bottomSheetService.setCustomSheetBuilders(builders);
}
