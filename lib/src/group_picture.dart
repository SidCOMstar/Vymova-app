import 'package:material_ui/material_ui.dart';

import 'pictures.dart';

/// Картинка до групи слів: своя або схожої групи (див. pictures.dart).
/// Поки жодної картинки немає, показуємо [fallback].
class GroupPicture extends StatelessWidget {
  const GroupPicture({
    super.key,
    required this.groupId,
    this.fallback = const SizedBox(),
  });

  final String groupId;
  final Widget fallback;

  @override
  Widget build(BuildContext context) => _picture(pictureIds(groupId), fallback);
}

/// Пробує картинки [ids] по черзі (.webp, потім .png і .jpg), а якщо жодної
/// немає, показує [fallback].
Widget _picture(List<String> ids, Widget fallback) {
  if (ids.isEmpty) return fallback;
  final id = ids.first;
  Widget tryExt(List<String> exts) {
    if (exts.isEmpty) return _picture(ids.sublist(1), fallback);
    return Image.asset(
      'assets/images/$id.${exts.first}',
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => tryExt(exts.sublist(1)),
    );
  }

  return tryExt(const ['webp', 'png', 'jpg']);
}
