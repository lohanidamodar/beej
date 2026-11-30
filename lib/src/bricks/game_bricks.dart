import '../render/file_patch.dart';
import '../render/pub_dep.dart';
import '../spec/app_spec.dart';
import '../spec/enums.dart';
import 'brick.dart';
import 'versions.dart';

/// The game shell and kit, for `kind: game`.
///
/// A Flutter + Flame game that opens onto its own main menu: a pause
/// overlay, a results screen, local records and Continue, settings for
/// sound, music, haptics, reduced motion and tap-instead-of-hold, and the
/// kit every game in it builds on — the game clock, hit-stop, feedback
/// tiers, heat, the hint hand, seeded random streams. One small sample game
/// shows each seam working end to end.
///
/// Everything here came out of a shipped arcade's first eighty commits: each
/// helper is the fix for something that went wrong without it, and the
/// tests are what keeps it fixed.
class GameBrick extends Brick {
  const GameBrick();

  @override
  String get id => 'game';

  @override
  String get summary =>
      'Flame game: main menu, pause, results, local leaderboard, Continue, '
      'game kit and a sample game';

  @override
  bool appliesTo(AppSpec spec) => spec.isGame;

  static const _lib = <String>[
    'game/kit/art.dart',
    'game/kit/base_game.dart',
    'game/kit/difficulty.dart',
    'game/kit/feedback.dart',
    'game/kit/game_timers.dart',
    'game/kit/hint_hand.dart',
    'game/kit/input.dart',
    'game/kit/juice.dart',
    'game/kit/music.dart',
    'game/kit/paint_cache.dart',
    'game/kit/palette.dart',
    'game/kit/round_config.dart',
    'game/kit/sfx.dart',
    'game/kit/shuffle_bag.dart',
    'game/game_entry.dart',
    'game/registry.dart',
    'game/games/catcher/catcher_game.dart',
    'game/games/catcher/catcher_model.dart',
    'game/records/records.dart',
    'game/records/saved_round.dart',
    'game/state/game_audio_scope.dart',
    'game/state/game_prefs.dart',
    'game/state/game_providers.dart',
    'features/game_ui/audio_toggles.dart',
    'features/game_ui/exit_app.dart',
    'features/game_ui/game_buttons.dart',
    'features/home/home_screen.dart',
    'features/menu/game_menu.dart',
    'features/play/game_stage.dart',
    'features/play/play_screen.dart',
    'features/play/results_view.dart',
    'features/scores/scores_screen.dart',
    'features/settings/game_settings_tiles.dart',
    'features/settings/settings_page.dart',
    'sandbox.dart',
  ];

  static const _test = <String>[
    'support/stub_game.dart',
    'game/base_game_test.dart',
    'game/catcher_bot.dart',
    'game/catcher_game_test.dart',
    'game/catcher_model_test.dart',
    'game/feedback_test.dart',
    'game/hygiene_test.dart',
    'game/kit_test.dart',
    'game/records_test.dart',
    'play_flow_test.dart',
  ];

  @override
  List<TemplateFile> files(AppSpec spec) => [
    for (final path in _lib) TemplateFile('game/lib/$path.tmpl', 'lib/$path'),
    for (final path in _test)
      TemplateFile('game/test/$path.tmpl', 'test/$path'),
    const TemplateFile('game/tool/gen_sfx.dart.tmpl', 'tool/gen_sfx.dart'),
    const TemplateFile(
      'game/assets/audio/sfx/README.md.tmpl',
      'assets/audio/sfx/README.md',
    ),
    const TemplateFile(
      'game/assets/audio/music/README.md.tmpl',
      'assets/audio/music/README.md',
    ),
    const TemplateFile(
      'game/docs/GAME_UI_GUIDELINES.md.tmpl',
      'docs/GAME_UI_GUIDELINES.md',
      raw: true,
    ),
  ];

  @override
  List<PubDep> dependencies(AppSpec spec) => [
    PubDep.hosted(
      'flame',
      Versions.flame,
      comment:
          'The game engine. Pinned exactly: 2.0.0-dev.1 is a prerelease, and '
          'pub treats every -dev.N as a possible break. Flame 2 is the line '
          'the vendored flame-best-practices skill describes, and the one '
          'that moved onto material_ui. Move flame, flame_audio and '
          'flame_test together — each release of the other two is built '
          'against one flame.',
    ),
    PubDep.hosted(
      'flame_audio',
      Versions.flameAudio,
      comment:
          'Sound effects (one low-latency AudioPool per take) and the music '
          'loop. Pinned with flame.',
    ),
    PubDep.hosted(
      'flutter_svg',
      Versions.flutterSvg,
      comment:
          'The art loader (lib/game/kit/art.dart) rasterises SVG once at '
          'load, so drawing it costs no more than a PNG.',
    ),
  ];

  @override
  List<PubDep> devDependencies(AppSpec spec) => [
    PubDep.hosted(
      'flame_test',
      Versions.flameTest,
      comment:
          'testWithGame: build a game, load it, and step it by hand, so a '
          'test is about game time, not wall time. Pinned with flame.',
    ),
  ];

  @override
  List<String> assetDirs(AppSpec spec) => const [
    'assets/audio/sfx/',
    'assets/audio/music/',
  ];

  @override
  List<FilePatch> patches(AppSpec spec) => [
    if (spec.platforms.contains(TargetPlatform.windows)) ..._windows,
    if (spec.platforms.contains(TargetPlatform.linux)) _linux,
    if (spec.platforms.contains(TargetPlatform.macos)) _macos,
  ];

  /// The desktop window baseline: opens at [windowWidth] × [windowHeight]
  /// logical pixels, and never shrinks below [minWidth] × [minHeight], where
  /// the menu's big buttons and the HUD stop fitting. The game itself
  /// letterboxes into any shape; the minimum is for the screens around it.
  static const windowWidth = 1024;
  static const windowHeight = 720;
  static const minWidth = 480;
  static const minHeight = 600;

  static final List<FilePatch> _windows = [
    FilePatch(
      path: 'windows/runner/main.cpp',
      description: 'the window opens at $windowWidth × $windowHeight',
      edits: [
        ReplaceMatch(
          pattern: RegExp(r'Win32Window::Size size\(\d+, \d+\);'),
          replacement: 'Win32Window::Size size($windowWidth, $windowHeight);',
          describe: 'the initial window size',
        ),
      ],
    ),
    FilePatch(
      path: 'windows/runner/win32_window.cpp',
      description: 'the window never shrinks below $minWidth × $minHeight',
      edits: [
        ReplaceMatch(
          // flutter create mixes line endings in this file; accept either.
          pattern: RegExp(r'  switch \(message\) \{\r?\n    case WM_DESTROY:'),
          replacement:
              '''  switch (message) {
    case WM_GETMINMAXINFO: {
      // The game's window baseline (beej): below this the menu's buttons
      // and the HUD stop fitting. In physical pixels, so scaled for DPI.
      const double scale =
          FlutterDesktopGetDpiForMonitor(
              MonitorFromWindow(hwnd, MONITOR_DEFAULTTONEAREST)) /
          96.0;
      auto info = reinterpret_cast<MINMAXINFO*>(lparam);
      info->ptMinTrackSize.x = static_cast<LONG>($minWidth * scale);
      info->ptMinTrackSize.y = static_cast<LONG>($minHeight * scale);
      return 0;
    }
    case WM_DESTROY:''',
          describe: 'the start of the message switch',
        ),
      ],
    ),
  ];

  static final FilePatch _linux = FilePatch(
    path: 'linux/runner/my_application.cc',
    description:
        'the window opens at $windowWidth × $windowHeight, '
        'no smaller than $minWidth × $minHeight',
    edits: [
      ReplaceMatch(
        pattern: RegExp(r'gtk_window_set_default_size\(window, \d+, \d+\);'),
        replacement:
            'gtk_window_set_default_size(window, $windowWidth, $windowHeight);\n'
            '  gtk_widget_set_size_request(GTK_WIDGET(window), $minWidth, '
            '$minHeight);',
        describe: 'the default window size',
      ),
    ],
  );

  static final FilePatch _macos = FilePatch(
    path: 'macos/Runner/MainFlutterWindow.swift',
    description: 'the window is no smaller than $minWidth × $minHeight',
    edits: [
      ReplaceMatch(
        pattern: RegExp(r'    self\.setFrame\(windowFrame, display: true\)'),
        replacement:
            '    self.setFrame(windowFrame, display: true)\n'
            '    self.contentMinSize = NSSize(width: $minWidth, height: '
            '$minHeight)',
        describe: 'the window frame line',
      ),
    ],
  );
}

/// Several games behind a picker.
class GameCollectionBrick extends Brick {
  const GameCollectionBrick();

  @override
  String get id => 'game_collection';

  @override
  String get summary => 'a picker of games, and a second sample game';

  @override
  bool appliesTo(AppSpec spec) => spec.isGame && spec.game.collection;

  @override
  List<TemplateFile> files(AppSpec spec) => const [
    TemplateFile(
      'game/lib/game/games/popper/popper_game.dart.tmpl',
      'lib/game/games/popper/popper_game.dart',
    ),
    TemplateFile(
      'game/lib/game/games/popper/popper_model.dart.tmpl',
      'lib/game/games/popper/popper_model.dart',
    ),
    TemplateFile(
      'game/test/game/popper_model_test.dart.tmpl',
      'test/game/popper_model_test.dart',
    ),
  ];
}

/// Today's challenge, seeded from the date.
class GameDailyBrick extends Brick {
  const GameDailyBrick();

  @override
  String get id => 'game_daily';

  @override
  String get summary => "today's challenge: one seeded run a day, offline";

  @override
  bool appliesTo(AppSpec spec) => spec.isGame && spec.game.dailyChallenge;

  @override
  List<TemplateFile> files(AppSpec spec) => const [
    TemplateFile(
      'game/lib/game/records/daily.dart.tmpl',
      'lib/game/records/daily.dart',
    ),
  ];
}

/// Local achievements.
class GameAchievementsBrick extends Brick {
  const GameAchievementsBrick();

  @override
  String get id => 'game_achievements';

  @override
  String get summary => 'local achievements, evaluated from each round';

  @override
  bool appliesTo(AppSpec spec) => spec.isGame && spec.game.achievements;

  @override
  List<TemplateFile> files(AppSpec spec) => const [
    TemplateFile(
      'game/lib/game/records/achievements.dart.tmpl',
      'lib/game/records/achievements.dart',
    ),
  ];
}

/// Players taking turns on one device.
class PassAndPlayBrick extends Brick {
  const PassAndPlayBrick();

  @override
  String get id => 'pass_and_play';

  @override
  String get summary =>
      'Pass & Play: players, a hand-off between turns, per-player bests';

  @override
  bool appliesTo(AppSpec spec) => spec.isGame && spec.game.passAndPlay;

  @override
  List<TemplateFile> files(AppSpec spec) => const [
    TemplateFile(
      'game/lib/game/records/pass_and_play.dart.tmpl',
      'lib/game/records/pass_and_play.dart',
    ),
    TemplateFile(
      'game/lib/game/records/players.dart.tmpl',
      'lib/game/records/players.dart',
    ),
    TemplateFile(
      'game/lib/features/players/players_screen.dart.tmpl',
      'lib/features/players/players_screen.dart',
    ),
    TemplateFile(
      'game/lib/features/play/pass_and_play_views.dart.tmpl',
      'lib/features/play/pass_and_play_views.dart',
    ),
    TemplateFile(
      'game/test/game/pass_and_play_test.dart.tmpl',
      'test/game/pass_and_play_test.dart',
    ),
  ];
}
