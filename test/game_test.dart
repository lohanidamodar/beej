import 'dart:io';

import 'package:beej/src/bricks/game_bricks.dart';
import 'package:beej/src/bricks/registry.dart';
import 'package:beej/src/bricks/versions.dart';
import 'package:beej/src/render/file_plan.dart';
import 'package:beej/src/render/planner.dart';
import 'package:beej/src/render/template_source.dart';
import 'package:beej/src/spec/app_spec.dart';
import 'package:beej/src/spec/enums.dart';
import 'package:beej/src/spec/spec_input.dart';
import 'package:beej/src/spec/spec_parser.dart';
import 'package:beej/src/spec/validation.dart';
import 'package:test/test.dart';

AppSpec _spec(SpecInput input) => resolveSpec(input, year: 2026);

Future<FilePlan> _plan(SpecInput input) async {
  final source = await TemplateSource.resolve();
  return Planner(source: source, bricks: allBricks).plan(_spec(input));
}

Set<String> _paths(FilePlan plan) => {for (final f in plan.files) f.path};

String _content(FilePlan plan, String path) =>
    plan.files.firstWhere((f) => f.path == path).content;

const _game = SpecInput(name: 'g1', kind: AppKind.game);

void main() {
  group('the spec', () {
    test('kind and game options parse from YAML', () {
      final input = parseSpecYaml('''
name: g1
kind: game
game:
  collection: true
  passAndPlay: true
  dailyChallenge: false
''');
      final spec = _spec(input);
      expect(spec.isGame, isTrue);
      expect(spec.game.collection, isTrue);
      expect(spec.game.passAndPlay, isTrue);
      expect(spec.game.dailyChallenge, isFalse);
      expect(spec.game.achievements, isTrue);
    });

    test('a typo in the game section is caught, with a suggestion', () {
      expect(
        () => parseSpecYaml('name: g1\ngame:\n  colection: true\n'),
        throwsA(
          isA<SpecParseException>().having(
            (e) => e.message,
            'message',
            contains('game.collection'),
          ),
        ),
      );
    });

    test('a game has no tabs, and needs none to be valid', () {
      final spec = _spec(_game);
      expect(spec.tabs, isEmpty);
      expect(validateSpec(spec).where((i) => i.isError), isEmpty);
    });

    test('nav and onboarding are ignored for a game, with a warning', () {
      final spec = _spec(
        const SpecInput(
          name: 'g1',
          kind: AppKind.game,
          navStyle: NavStyle.drawer,
          onboarding: true,
          tabs: [TabSpec(id: 'home', label: 'Home', icon: 'house')],
        ),
      );
      final issues = validateSpec(spec);
      expect(issues.where((i) => i.isError), isEmpty);
      expect({
        for (final i in issues.where((i) => !i.isError)) i.field,
      }, containsAll(['nav.tabs', 'nav.style', 'features.onboarding']));
      expect(spec.hasOnboarding, isFalse);
    });

    test('game options on an app are ignored, with a warning', () {
      final issues = validateSpec(
        _spec(const SpecInput(name: 'a1', passAndPlay: true)),
      );
      expect(issues.where((i) => i.field == 'game'), hasLength(1));
    });

    test('skills: all means the skills of the kind', () {
      final app = _spec(const SpecInput(name: 'a1'));
      final game = _spec(_game);
      expect(app.agents.skills.where((s) => s.game), isEmpty);
      expect(game.agents.skills, SkillKind.values);
    });
  });

  group('the plan', () {
    test(
      'a game gets the shell, the kit and the sample, and no tab shell',
      () async {
        final paths = _paths(await _plan(_game));
        expect(
          paths,
          containsAll([
            'lib/game/kit/base_game.dart',
            'lib/game/kit/game_timers.dart',
            'lib/game/registry.dart',
            'lib/game/games/catcher/catcher_game.dart',
            'lib/features/home/home_screen.dart',
            'lib/features/menu/game_menu.dart',
            'lib/features/play/game_stage.dart',
            'lib/features/scores/scores_screen.dart',
            'lib/game/records/daily.dart',
            'lib/game/records/achievements.dart',
            'lib/core/storage/app_data_directory.dart',
            'lib/sandbox.dart',
            'tool/gen_sfx.dart',
            'docs/GAME_UI_GUIDELINES.md',
            'test/game/base_game_test.dart',
            'test/game/hygiene_test.dart',
            'test/play_flow_test.dart',
          ]),
        );
        expect(paths, isNot(contains('lib/features/shell/app_shell.dart')));
        expect(paths, isNot(contains('test/responsive_test.dart')));
        expect(paths.where((p) => p.contains('popper')), isEmpty);
        expect(paths.where((p) => p.contains('players')), isEmpty);
      },
    );

    test('an app gets none of the game', () async {
      final paths = _paths(await _plan(const SpecInput(name: 'a1')));
      expect(paths.where((p) => p.startsWith('lib/game/')), isEmpty);
      expect(paths, contains('lib/features/shell/app_shell.dart'));
    });

    test('collection and Pass & Play add their files', () async {
      final paths = _paths(
        await _plan(
          const SpecInput(
            name: 'g1',
            kind: AppKind.game,
            collection: true,
            passAndPlay: true,
          ),
        ),
      );
      expect(
        paths,
        containsAll([
          'lib/game/games/popper/popper_game.dart',
          'lib/game/records/pass_and_play.dart',
          'lib/features/players/players_screen.dart',
          'test/game/pass_and_play_test.dart',
        ]),
      );
    });

    test(
      'Flame is pinned exactly, and its three packages move together',
      () async {
        final plan = await _plan(_game);
        String? constraint(String name) => [
          ...plan.dependencies,
          ...plan.devDependencies,
        ].firstWhere((d) => d.name == name).constraint;
        expect(constraint('flame'), Versions.flame);
        expect(constraint('flame_audio'), Versions.flameAudio);
        expect(constraint('flame_test'), Versions.flameTest);
        for (final pin in [
          Versions.flame,
          Versions.flameAudio,
          Versions.flameTest,
        ]) {
          expect(pin, isNot(startsWith('^')), reason: 'a prerelease is pinned');
        }
        expect(
          plan.assetDirs,
          containsAll(GameBrick().assetDirs(_spec(_game))),
        );
      },
    );

    test(
      'desktop windows get a size baseline, mobile-only games do not',
      () async {
        final desktop = await _plan(_game);
        expect(
          {for (final p in desktop.patches) p.patch.path},
          containsAll([
            'windows/runner/main.cpp',
            'windows/runner/win32_window.cpp',
            'linux/runner/my_application.cc',
            'macos/Runner/MainFlutterWindow.swift',
          ]),
        );
        final mobile = await _plan(
          const SpecInput(
            name: 'g1',
            kind: AppKind.game,
            platforms: {TargetPlatform.android, TargetPlatform.ios},
          ),
        );
        expect(
          mobile.patches.where((p) => p.patch.path.contains('runner')),
          isEmpty,
        );
      },
    );

    test('the window patches apply to what flutter create writes', () {
      // The anchors, against excerpts of flutter create 3.50's runners.
      const main = '  Win32Window::Size size(1280, 720);\n';
      const win32 =
          'LRESULT\nWin32Window::MessageHandler(HWND hwnd,\n'
          '                          UINT const message) noexcept {\r\n'
          '  switch (message) {\r\n    case WM_DESTROY:\r\n';
      const linux = '  gtk_window_set_default_size(window, 1280, 720);\n';
      const macos =
          '    let windowFrame = self.frame\n'
          '    self.setFrame(windowFrame, display: true)\n';
      final patches = {
        for (final p in GameBrick().patches(_spec(_game))) p.path: p,
      };
      expect(
        patches['windows/runner/main.cpp']!.applyTo(main),
        contains('size(${GameBrick.windowWidth}, ${GameBrick.windowHeight})'),
      );
      expect(
        patches['windows/runner/win32_window.cpp']!.applyTo(win32),
        contains('WM_GETMINMAXINFO'),
      );
      expect(
        patches['linux/runner/my_application.cc']!.applyTo(linux),
        contains('gtk_widget_set_size_request'),
      );
      expect(
        patches['macos/Runner/MainFlutterWindow.swift']!.applyTo(macos),
        contains('contentMinSize'),
      );
    });

    test(
      'the guidelines doc and both copies of the skill say the same',
      () async {
        final plan = await _plan(_game);
        final doc = _content(plan, 'docs/GAME_UI_GUIDELINES.md');
        final skill = _content(
          plan,
          '.claude/skills/game-app-guidelines/SKILL.md',
        );
        final published = File('skills/game-app-guidelines/SKILL.md')
            .readAsStringSync();
        String body(String s) => s.substring(s.indexOf('# Game UI guidelines'));
        expect(body(skill), doc);
        expect(published, skill);
      },
    );

    test('the game templates carry no source-game content', () {
      // The template was distilled from one family arcade. Its names, places
      // and characters stay there; what ships here is generic.
      final banned = RegExp(
        r'palo|momo|kite duel|cup stack|shadow match|kathmandu|nepal|chiya|'
        r'dashain|prayer.?flag|marigold',
        caseSensitive: false,
      );
      final offenders = [
        for (final f in Directory('templates/game').listSync(recursive: true))
          if (f is File && banned.hasMatch(f.readAsStringSync())) f.path,
      ];
      expect(offenders, isEmpty);
    });
  });
}
