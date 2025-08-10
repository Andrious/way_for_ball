import 'dart:convert';
import '/src/model.dart';
import '/src/view.dart';

///
class LevelTile extends StatelessWidget {
  ///
  const LevelTile(
    this.level, {
    Key? key,
  }) : super(key: key);

  ///
  final String level;

  @override
  Widget build(BuildContext context) {
    final bool isNextLevel =
        int.parse(SharedPrefUtils.playerLevel) + 1 == int.parse(level);
    final bool isUnlocked =
        SharedPrefUtils.getUserStringValue('level$level') != '' || isNextLevel;
    return InkWell(
      onTap: isUnlocked
          ? () {
              Navigator.pop(context);
              Navigator.pushNamed(
                context,
                Screens.puzzle_screen,
                arguments: int.parse(level),
              );
            }
          : null,
      child: Container(
        margin: kIsWeb ? const EdgeInsets.all(10) : null,
        decoration: BoxDecoration(
          color: const Color(0xff356cb1),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isUnlocked)
              Column(
                children: [
                  Text(
                    level,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 28,
                      fontFamily: 'Shizuru',
                    ),
                  ),
                  if (isNextLevel)
                    const Text(
                      '0',
                      style: TextStyle(
                        color: Colors.transparent,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    )
                  else
                    Text(
                      getTime(level),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                ],
              )
            else
              Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        level,
                        style: const TextStyle(
                          color: Colors.transparent,
                          fontWeight: FontWeight.w700,
                          fontSize: 28,
                          fontFamily: 'Shizuru',
                        ),
                      ),
                      if (isNextLevel)
                        Container()
                      else
                        const Text(
                          '0',
                          style: TextStyle(
                            color: Colors.transparent,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                    ],
                  ),
                  const Icon(Icons.lock, color: Colors.white),
                ],
              )
          ],
        ),
      ),
    );
  }

  ///
  static dynamic getData(String level) {
    final data = jsonDecode(
      SharedPrefUtils.getUserStringValue('level$level'),
    );
    return data;
  }

  ///
  static String getTime(String level) {
    return getData(level)['time'].toString();
  }
}
