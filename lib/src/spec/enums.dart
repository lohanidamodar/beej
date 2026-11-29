/// The closed sets of choices a spec can express.
///
/// Every enum here carries the wire name used in the spec file and on the
/// command line, so parsing and error messages share one source of truth.
library;

/// A target platform, matching the names `flutter create --platforms` accepts.
enum TargetPlatform {
  android,
  ios,
  web,
  windows,
  macos,
  linux;

  static const desktop = {
    TargetPlatform.windows,
    TargetPlatform.macos,
    TargetPlatform.linux,
  };
  static const mobile = {TargetPlatform.android, TargetPlatform.ios};

  String get wire => name;
}

/// What kind of project this is: the shell everything else hangs off.
///
/// A kind rather than a feature flag because it replaces the shell instead
/// of adding to it. An `app` opens onto tab or drawer navigation; a `game`
/// opens onto its own main menu, with no tab bar anywhere. Everything below
/// the shell — theme, localization, About, error capture, release tooling —
/// is the same in both.
enum AppKind {
  app,
  game;

  String get wire => name;
}

enum Backend {
  appwrite,
  none;

  String get wire => name;
}

enum RouterKind {
  goRouter('go_router'),
  navigator('navigator');

  const RouterKind(this.wire);
  final String wire;
}

enum NavStyle {
  tabs('tabs'),
  drawer('drawer'),
  tabsAndDrawer('tabs+drawer');

  const NavStyle(this.wire);
  final String wire;

  bool get hasTabs => this != NavStyle.drawer;
  bool get hasDrawer => this != NavStyle.tabs;
}

enum DatabaseKind {
  sqflite('sqflite'),
  none('none');

  const DatabaseKind(this.wire);
  final String wire;
}

enum DesignSystem {
  /// The shared `popup_bits_design` package, pulled from git.
  popupBits('popup_bits_design'),

  /// Tokens generated into the project, owned by the project.
  local('local');

  const DesignSystem(this.wire);
  final String wire;
}

/// A project-scoped skill beej can copy into a generated app.
///
/// These are vendored copies, not links: a generated repo has to work when
/// opened on its own, by a teammate or a CI agent who has none of this user's
/// personal configuration.
enum SkillKind {
  /// The org's Play / App Store submission audit.
  storeReadiness('store-readiness'),

  /// Mobile UI/UX review — hierarchy, spacing, touch targets, states.
  mobileUiDesign('mobile-ui-design'),

  /// The frozen-vs-modern Material rules, the bridge, and the failures that
  /// pass `flutter analyze`.
  materialUi('material-ui'),

  /// Making a listing found and installed — the counterpart to
  /// [storeReadiness], which only asks whether it will be accepted.
  appStoreOptimization('app-store-optimization'),

  /// Rendering the listing images themselves — device frames, headlines, and
  /// the store rules that reject a perfectly valid PNG.
  moksha('moksha'),

  // --- Game skills: copied only into a `kind: game` project -------------

  /// beej's own distillation: how a game app built on this template should
  /// look, feel and behave. The same text as docs/GAME_UI_GUIDELINES.md.
  gameAppGuidelines('game-app-guidelines', game: true),

  /// Flame's own guidance (Blue Fire, MIT), for the Flame 2 line.
  flameBestPractices('flame-best-practices', game: true),
  flameCli('flame-cli', game: true),

  /// Engine-neutral skills (awesome-gamedev-agent-skills, Apache-2.0).
  gameUiUx('game-ui-ux', game: true),
  inputSystems('input-systems', game: true),
  gameFeel('game-feel', game: true),
  audioDesign('audio-design', game: true),

  /// Mini-game design and review skills (abagames, MIT).
  maximizingGameFeel('maximizing-game-feel', game: true),
  designingMiniGames('designing-mini-games', game: true),
  arcadifyingMiniGames('arcadifying-mini-games', game: true),
  auditingGameScreenReadability(
    'auditing-game-screen-readability',
    game: true,
  ),
  directingGameVisuals('directing-game-visuals', game: true),
  evaluatingGameplayBalance('evaluating-gameplay-balance', game: true),
  gatingIntentLegibility('gating-intent-legibility', game: true);

  const SkillKind(this.wire, {this.game = false});

  final String wire;

  /// Only meaningful in a game project. `skills: all` on a plain app leaves
  /// these out, so an app never carries advice about hit-stop and juice.
  final bool game;

  /// Whether this skill belongs in a project of [kind].
  bool appliesTo(AppKind kind) => !game || kind == AppKind.game;

  /// Directory under `templates/skills/`.
  String get templateDir => 'skills/$wire';
}

enum IconSet {
  picons('picons'),
  material('material');

  const IconSet(this.wire);
  final String wire;
}

/// Look up an enum value by its wire name, or return null.
T? enumFromWire<T>(List<T> values, String? wire, String Function(T) toWire) {
  if (wire == null) return null;
  for (final v in values) {
    if (toWire(v) == wire) return v;
  }
  return null;
}
