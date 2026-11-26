import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_cini_doseme/oyun_cini_doseme.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(ciniDosemeConfig.title.length, 33);
    expect(ciniDosemeConfig.tagline.length, 33);
    for (final s in ciniDosemeConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(ciniDosemeConfig.gameId, ciniDosemeId);
    expect(ciniDosemeRules.gameId, ciniDosemeId);
    expect(ciniDosemeRules.levelCount, 100000);
  });

  test('bölümler üretilir ve doğrulanır', () {
    expect(ciniDosemeRules.localPlayers, 2);
    final planner = LevelPlanner(gameId: ciniDosemeId, optionalMechanics: const []);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      final gl = ciniDosemeRules.build(planner.spec(lv));
      expect(gl.validation.ok, isTrue, reason: 'bölüm $lv');
      final back = gl.puzzle.rules.parse(gl.puzzle.start.serialize());
      expect(back.serialize(), gl.puzzle.start.serialize());
    }
  }, timeout: const Timeout(Duration(minutes: 8)));
}
