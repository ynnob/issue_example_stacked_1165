import 'package:copy_with_extension/copy_with_extension.dart';

part 'canvas_data.g.dart';

@CopyWith(copyWithNull: true)
class CanvasData {
  CanvasData({required this.scale});
  double scale;
}
