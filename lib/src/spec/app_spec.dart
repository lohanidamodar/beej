import 'enums.dart';

/// Appwrite connection details. Only present when [AppSpec.backend] is
/// [Backend.appwrite].
class AppwriteConfig {
  const AppwriteConfig({
    required this.endpoint,
    required this.projectId,
    required this.databaseId,
  });

  final String endpoint;
  final String projectId;
  final String databaseId;
}

/// One primary navigation destination.
class TabSpec {
  const TabSpec({required this.id, required this.label, required this.icon});

  /// snake_case; becomes the route path (`/home`) and the feature folder.
  final String id;

  /// The l10n key suffix and the English label seeded into `app_en.arb`.
  final String label;

  /// Icon constant name, resolved against the chosen icon set.
  final String icon;

  /// `home` -> `Home`, `my_stuff` -> `MyStuff`.
  String get pascalId => id
      .split('_')
      .where((p) => p.isNotEmpty)
      .map((p) => p[0].toUpperCase() + p.substring(1))
      .join();

  /// The l10n key for this tab's label, e.g. `navHome`.
  String get l10nKey => 'nav$pascalId';
}

/// Optional feature bricks, each a plain on/off.
class Features {
  const Features({
    this.inAppUpdate = true,
    this.notifications = false,
    this.nepaliDates = false,
    this.review = true,
    this.devSuffix = true,
    this.onboarding = false,
  });

  /// Play Core flexible in-app update, plus the snackbar state machine.
  final bool inAppUpdate;

  /// `flutter_local_notifications` + `timezone` + `flutter_timezone`.
  final bool notifications;

  /// `nepali_utils` + `nepali_date_picker` and a BS/AD date helper.
  final bool nepaliDates;

  /// An `in_app_review` prompt, offered from Settings.
  final bool review;

  /// Debug and profile builds install under `<applicationId>.dev`.
  ///
  /// Both stores' installers key "is this the same app" off that id, so a
  /// different one means a build you are testing sits beside the copy
  /// installed from the store instead of replacing it. Release is untouched.
  final bool devSuffix;

  /// A short, skippable welcome shown once on first launch.
  ///
  /// Off by default: most utility apps are better opened straight onto
  /// their first screen, and an onboarding nobody asked for is the first
  /// thing a user learns to skip.
  final bool onboarding;
}

/// Choices that only mean something when [AppSpec.kind] is [AppKind.game].
///
/// Present on every spec so a plain app carries the defaults rather than a
/// null that every template would have to guard; validation rejects a
/// `game:` section on an app instead.
class GameOptions {
  const GameOptions({
    this.collection = false,
    this.passAndPlay = false,
    this.dailyChallenge = true,
    this.achievements = true,
  });

  /// Several games behind a picker, rather than one game whose main menu is
  /// the home screen. The shell is the same either way: a single game is a
  /// registry of one, with the picker skipped.
  final bool collection;

  /// Players, a pass-the-device hand-off between turns, and a best score per
  /// player. Every turn in a round shares one seed, so it is a fair contest.
  final bool passAndPlay;

  /// Today's challenge: a seed derived from the date, so every device plays
  /// the same run that day. Works offline.
  final bool dailyChallenge;

  /// A few local achievements, evaluated from what each round did.
  final bool achievements;
}

/// URLs and strings the About module renders.
///
/// Every URL is optional. A fresh project has no privacy policy page and no
/// products page yet, and a row linking nowhere is worse than no row — so a
/// tile is only generated when its value is set. Fill these in permanently
/// via `beej config` rather than per project.
class AboutConfig {
  const AboutConfig({
    this.privacyPolicyUrl,
    this.moreAppsUrl,
    this.supportEmail,
    required this.legalese,
  });

  /// Every store refuses to publish without one, so beej warns when it is
  /// missing — but does not invent a URL that would 404.
  final String? privacyPolicyUrl;

  final String? moreAppsUrl;
  final String? supportEmail;

  /// Shown on the About screen and passed to `showLicensePage`.
  final String legalese;

  bool get hasPrivacyPolicy => (privacyPolicyUrl ?? '').isNotEmpty;
  bool get hasMoreApps => (moreAppsUrl ?? '').isNotEmpty;
  bool get hasSupportEmail => (supportEmail ?? '').isNotEmpty;
}

/// Tooling for the coding agents that will work in the generated repo.
class AgentConfig {
  const AgentConfig({this.mcp = true, this.skills = const []});

  /// Write `.mcp.json` declaring the Dart MCP server (and Appwrite's, when
  /// that backend is on).
  final bool mcp;

  /// Skills copied into `.claude/skills/`.
  final List<SkillKind> skills;

  bool get isEmpty => !mcp && skills.isEmpty;
}

/// Repo-level scaffolding that is not app code.
class Tooling {
  const Tooling({
    this.fastlane = true,
    this.githubWorkflow = true,
    this.screenshots = true,
  });

  final bool fastlane;
  final bool githubWorkflow;
  final bool screenshots;
}

/// Release-signing details. When present, beej generates the keystore.
class KeystoreConfig {
  const KeystoreConfig({
    required this.alias,
    required this.storePassword,
    required this.keyPassword,
    this.dname,
    this.validityDays = 10000,
  });

  final String alias;
  final String storePassword;
  final String keyPassword;

  /// X.500 distinguished name passed to keytool. Defaults are filled in from
  /// the app's display name when omitted.
  final String? dname;
  final int validityDays;
}

/// A fully resolved, validated project configuration.
///
/// Construction never validates — build one with the parser or the defaults
/// below, then run it through `validateSpec`. Keeping validation out of the
/// constructor lets the CLI collect *every* problem and report them together
/// rather than throwing on the first.
class AppSpec {
  const AppSpec({
    required this.name,
    this.kind = AppKind.app,
    this.game = const GameOptions(),
    required this.displayName,
    required this.description,
    required this.org,
    required this.platforms,
    required this.backend,
    required this.appwrite,
    required this.router,
    required this.navStyle,
    required this.tabs,
    required this.database,
    required this.locales,
    required this.designSystem,
    required this.icons,
    required this.features,
    required this.about,
    required this.tooling,
    required this.agents,
    required this.keystore,
  });

  /// Dart package name; also the `flutter create --project-name`.
  final String name;

  /// Human-facing name shown in the UI and store listings.
  final String displayName;
  final String description;

  /// Reverse-DNS organisation prefix, e.g. `com.example`.
  final String org;

  final Set<TargetPlatform> platforms;
  final Backend backend;
  final AppwriteConfig? appwrite;
  final RouterKind router;
  final NavStyle navStyle;
  final List<TabSpec> tabs;
  final DatabaseKind database;

  /// What the project is: an [AppKind.app] with tab or drawer navigation, or
  /// an [AppKind.game] that opens onto its own main menu.
  final AppKind kind;

  /// Game choices. Defaults, and ignored, unless [kind] is [AppKind.game].
  final GameOptions game;

  /// BCP-47 language codes. Always contains `en`.
  final List<String> locales;

  final DesignSystem designSystem;
  final IconSet icons;
  final Features features;
  final AboutConfig about;
  final Tooling tooling;
  final AgentConfig agents;
  final KeystoreConfig? keystore;

  // --- Derived values -------------------------------------------------

  /// Android `applicationId` (and the Linux app id, which uses the same
  /// scheme). **Not** the Apple bundle id — see [appleBundleId].
  String get applicationId => '$org.$name';

  /// iOS and macOS bundle id.
  ///
  /// Apple does not accept an underscore in a bundle identifier, so
  /// `flutter create` camel-cases the project name and strips whatever is
  /// left over: `mero_nepali` becomes `com.example.meroNepali` on Apple while
  /// staying `com.example.mero_nepali` on Android. The two are identical only
  /// for a name with no underscore in it, which is why this went unnoticed —
  /// so anything naming the Apple build has to use this, not [applicationId].
  ///
  /// Mirrors `CreateBase.createUTIIdentifier` in flutter_tools. It is
  /// reimplemented rather than read back out of the generated project because
  /// the plan is computed before `flutter create` runs.
  String get appleBundleId {
    final segments = '$org.${_camelCase(name)}'
        .replaceAll(RegExp(r'[^a-zA-Z0-9\-\.-￿]+'), '')
        .split('.')
        .where((segment) => segment.isNotEmpty)
        .toList();
    while (segments.length < 2) {
      segments.add('untitled');
    }
    return segments.join('.');
  }

  /// `mero_nepali` -> `meroNepali`, as flutter_tools' `camelCase` does it —
  /// including its quirk of leaving a trailing `_x` alone.
  static String _camelCase(String value) {
    var result = value;
    var index = result.indexOf('_');
    while (index != -1 && index < result.length - 2) {
      result =
          result.substring(0, index) +
          result.substring(index + 1, index + 2).toUpperCase() +
          result.substring(index + 2);
      index = result.indexOf('_');
    }
    return result;
  }

  /// `tipot` -> `Tipot`, `mero_nepali` -> `MeroNepali`. Used as the class
  /// prefix throughout the generated code (`TipotApp`, `TipotTokens`).
  String get pascalName => name
      .split('_')
      .where((p) => p.isNotEmpty)
      .map((p) => p[0].toUpperCase() + p.substring(1))
      .join();

  bool get hasWeb => platforms.contains(TargetPlatform.web);
  bool get hasAndroid => platforms.contains(TargetPlatform.android);
  bool get hasIos => platforms.contains(TargetPlatform.ios);
  bool get hasDesktop => platforms.any(TargetPlatform.desktop.contains);
  bool get usesAppwrite => backend == Backend.appwrite;
  bool get isGame => kind == AppKind.game;

  /// Onboarding is an app feature: a game teaches by showing, so the flag is
  /// ignored there (validation says so).
  bool get hasOnboarding => features.onboarding && !isGame;

  /// Whether `appDataDirectory()` is generated: anything that keeps files of
  /// its own needs it, and a game always has somewhere to grow into.
  bool get hasAppData => usesSqflite || hasOnboarding || isGame;
  bool get usesGoRouter => router == RouterKind.goRouter;
  bool get usesSqflite => database == DatabaseKind.sqflite;
  bool get usesPicons => icons == IconSet.picons;
  bool get usesSharedDesignSystem => designSystem == DesignSystem.popupBits;

  /// Locales other than the template language, used to seed extra `.arb`s.
  List<String> get extraLocales =>
      locales.where((l) => l != 'en').toList(growable: false);

  /// The `--platforms` value for `flutter create`, in a stable order so
  /// generated projects are reproducible.
  String get flutterCreatePlatforms => TargetPlatform.values
      .where(platforms.contains)
      .map((p) => p.wire)
      .join(',');

  /// `my_app` -> `my-app`, for URLs.
  String get kebabName => name.replaceAll('_', '-');

  /// Expand `{name}` and `{name-kebab}` in a configured URL.
  ///
  /// A saved default like
  /// `https://example.com/contact/{name-kebab}-privacy-policy` is what makes
  /// a per-app URL storable as a one-time preference.
  String expandPlaceholders(String template) =>
      template.replaceAll('{name}', name).replaceAll('{name-kebab}', kebabName);

  /// The single default tab used when none are specified.
  static const defaultTabs = <TabSpec>[
    TabSpec(id: 'home', label: 'Home', icon: 'house'),
  ];

  AppSpec copyWith({
    String? name,
    AppKind? kind,
    GameOptions? game,
    String? displayName,
    String? description,
    String? org,
    Set<TargetPlatform>? platforms,
    Backend? backend,
    AppwriteConfig? appwrite,
    RouterKind? router,
    NavStyle? navStyle,
    List<TabSpec>? tabs,
    DatabaseKind? database,
    List<String>? locales,
    DesignSystem? designSystem,
    IconSet? icons,
    Features? features,
    AboutConfig? about,
    Tooling? tooling,
    AgentConfig? agents,
    KeystoreConfig? keystore,
  }) {
    return AppSpec(
      name: name ?? this.name,
      kind: kind ?? this.kind,
      game: game ?? this.game,
      displayName: displayName ?? this.displayName,
      description: description ?? this.description,
      org: org ?? this.org,
      platforms: platforms ?? this.platforms,
      backend: backend ?? this.backend,
      appwrite: appwrite ?? this.appwrite,
      router: router ?? this.router,
      navStyle: navStyle ?? this.navStyle,
      tabs: tabs ?? this.tabs,
      database: database ?? this.database,
      locales: locales ?? this.locales,
      designSystem: designSystem ?? this.designSystem,
      icons: icons ?? this.icons,
      features: features ?? this.features,
      about: about ?? this.about,
      tooling: tooling ?? this.tooling,
      agents: agents ?? this.agents,
      keystore: keystore ?? this.keystore,
    );
  }
}
