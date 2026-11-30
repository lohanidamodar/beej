import 'app_spec.dart';
import 'enums.dart';

/// A partially-specified configuration.
///
/// Three of these are layered to produce an [AppSpec]: defaults, then the spec
/// file, then command-line flags — each overriding the last. Every field is
/// nullable so "not mentioned" stays distinguishable from "explicitly set to
/// the default value", which is what makes the interactive prompts able to ask
/// only about what is genuinely unanswered.
class SpecInput {
  const SpecInput({
    this.name,
    this.kind,
    this.collection,
    this.passAndPlay,
    this.dailyChallenge,
    this.achievements,
    this.displayName,
    this.description,
    this.org,
    this.platforms,
    this.backend,
    this.appwriteEndpoint,
    this.appwriteProjectId,
    this.appwriteDatabaseId,
    this.router,
    this.navStyle,
    this.tabs,
    this.database,
    this.locales,
    this.designSystem,
    this.icons,
    this.inAppUpdate,
    this.notifications,
    this.nepaliDates,
    this.review,
    this.devSuffix,
    this.onboarding,
    this.privacyPolicyUrl,
    this.moreAppsUrl,
    this.supportEmail,
    this.legalese,
    this.fastlane,
    this.githubWorkflow,
    this.screenshots,
    this.agentConfig,
    this.skills,
    this.keystoreAlias,
    this.keystoreStorePassword,
    this.keystoreKeyPassword,
    this.keystoreDname,
  });

  const SpecInput.empty() : this();

  final String? name;

  /// `app` or `game`. The game options below mean nothing for an app.
  final AppKind? kind;
  final bool? collection;
  final bool? passAndPlay;
  final bool? dailyChallenge;
  final bool? achievements;

  final String? displayName;
  final String? description;
  final String? org;
  final Set<TargetPlatform>? platforms;
  final Backend? backend;
  final String? appwriteEndpoint;
  final String? appwriteProjectId;
  final String? appwriteDatabaseId;
  final RouterKind? router;
  final NavStyle? navStyle;
  final List<TabSpec>? tabs;
  final DatabaseKind? database;
  final List<String>? locales;
  final DesignSystem? designSystem;
  final IconSet? icons;
  final bool? inAppUpdate;
  final bool? notifications;
  final bool? nepaliDates;
  final bool? review;
  final bool? devSuffix;
  final bool? onboarding;
  final String? privacyPolicyUrl;
  final String? moreAppsUrl;
  final String? supportEmail;
  final String? legalese;
  final bool? fastlane;
  final bool? githubWorkflow;
  final bool? screenshots;

  /// Write `.mcp.json` and copy skills into the generated repo.
  final bool? agentConfig;

  /// Which skills to copy. Empty list means none, which is distinct from
  /// null ("not mentioned, take the default").
  final List<SkillKind>? skills;

  final String? keystoreAlias;
  final String? keystoreStorePassword;
  final String? keystoreKeyPassword;
  final String? keystoreDname;

  /// True when any keystore field was supplied. Signing is generated only
  /// when the user actually asked for it.
  bool get hasAnyKeystoreField =>
      keystoreAlias != null ||
      keystoreStorePassword != null ||
      keystoreKeyPassword != null ||
      keystoreDname != null;

  /// Layer [other] on top of this one; [other]'s non-null fields win.
  SpecInput overriddenBy(SpecInput other) => SpecInput(
    name: other.name ?? name,
    kind: other.kind ?? kind,
    collection: other.collection ?? collection,
    passAndPlay: other.passAndPlay ?? passAndPlay,
    dailyChallenge: other.dailyChallenge ?? dailyChallenge,
    achievements: other.achievements ?? achievements,
    displayName: other.displayName ?? displayName,
    description: other.description ?? description,
    org: other.org ?? org,
    platforms: other.platforms ?? platforms,
    backend: other.backend ?? backend,
    appwriteEndpoint: other.appwriteEndpoint ?? appwriteEndpoint,
    appwriteProjectId: other.appwriteProjectId ?? appwriteProjectId,
    appwriteDatabaseId: other.appwriteDatabaseId ?? appwriteDatabaseId,
    router: other.router ?? router,
    navStyle: other.navStyle ?? navStyle,
    tabs: other.tabs ?? tabs,
    database: other.database ?? database,
    locales: other.locales ?? locales,
    designSystem: other.designSystem ?? designSystem,
    icons: other.icons ?? icons,
    inAppUpdate: other.inAppUpdate ?? inAppUpdate,
    notifications: other.notifications ?? notifications,
    nepaliDates: other.nepaliDates ?? nepaliDates,
    review: other.review ?? review,
    devSuffix: other.devSuffix ?? devSuffix,
    onboarding: other.onboarding ?? onboarding,
    privacyPolicyUrl: other.privacyPolicyUrl ?? privacyPolicyUrl,
    moreAppsUrl: other.moreAppsUrl ?? moreAppsUrl,
    supportEmail: other.supportEmail ?? supportEmail,
    legalese: other.legalese ?? legalese,
    fastlane: other.fastlane ?? fastlane,
    githubWorkflow: other.githubWorkflow ?? githubWorkflow,
    screenshots: other.screenshots ?? screenshots,
    agentConfig: other.agentConfig ?? agentConfig,
    skills: other.skills ?? skills,
    keystoreAlias: other.keystoreAlias ?? keystoreAlias,
    keystoreStorePassword: other.keystoreStorePassword ?? keystoreStorePassword,
    keystoreKeyPassword: other.keystoreKeyPassword ?? keystoreKeyPassword,
    keystoreDname: other.keystoreDname ?? keystoreDname,
  );
}

/// Thrown when an input is missing something no default can supply.
class SpecResolutionException implements Exception {
  SpecResolutionException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Every default in one place, so `beej spec --example` and the prompts and
/// the resolver cannot disagree about what "the default" is.
abstract final class SpecDefaults {
  /// What `flutter create` uses. beej is not tied to one organisation —
  /// save your own with `beej config set org <value>`.
  static const org = 'com.example';

  static const kind = AppKind.app;

  /// One game whose main menu is the home screen.
  static const collection = false;
  static const passAndPlay = false;

  /// On: a seeded daily run costs nothing, works offline, and gives the
  /// local leaderboard a reason to be opened again tomorrow.
  static const dailyChallenge = true;
  static const achievements = true;
  static const platforms = {
    TargetPlatform.android,
    TargetPlatform.ios,
    TargetPlatform.web,
    TargetPlatform.windows,
    TargetPlatform.macos,
    TargetPlatform.linux,
  };
  static const backend = Backend.none;
  static const appwriteEndpoint = 'https://cloud.appwrite.io/v1';
  static const router = RouterKind.goRouter;
  static const navStyle = NavStyle.tabsAndDrawer;
  static const database = DatabaseKind.none;

  /// English only. Add more per project with `--locales en,ne`, or save a
  /// different default with `beej config set locales en,ne`.
  static const locales = ['en'];
  static const designSystem = DesignSystem.local;
  static const icons = IconSet.picons;
  static const inAppUpdate = true;
  static const notifications = false;
  static const nepaliDates = false;
  static const review = true;
  static const devSuffix = true;
  static const onboarding = false;
  static const fastlane = true;
  static const githubWorkflow = true;
  static const screenshots = true;

  /// Agents are a first-class user of these projects, so the tooling that
  /// makes them effective ships by default.
  static const agentConfig = true;

  ///
  /// Every skill that applies to the project's kind: a plain app never gets
  /// the game skills, see [SkillKind.appliesTo].
  static const skills = SkillKind.values;
  // No default URL or address: a link that 404s is worse than an absent
  // row, so the About screen omits a tile whose value is unset.
}

/// Collapse a layered [input] into a complete [AppSpec].
///
/// Does not validate — run [validateSpec] on the result. [year] is injected so
/// generated output is reproducible in tests.
AppSpec resolveSpec(SpecInput input, {required int year}) {
  final name = input.name;
  if (name == null || name.isEmpty) {
    throw SpecResolutionException(
      'no project name given — pass one as the first argument to '
      '`beej create`, or set `name:` in the spec file',
    );
  }

  final backend = input.backend ?? SpecDefaults.backend;
  final kind = input.kind ?? SpecDefaults.kind;
  final isGame = kind == AppKind.game;

  return AppSpec(
    name: name,
    kind: kind,
    game: GameOptions(
      collection: input.collection ?? SpecDefaults.collection,
      passAndPlay: input.passAndPlay ?? SpecDefaults.passAndPlay,
      dailyChallenge: input.dailyChallenge ?? SpecDefaults.dailyChallenge,
      achievements: input.achievements ?? SpecDefaults.achievements,
    ),
    displayName: input.displayName ?? _titleize(name),
    description:
        input.description ??
        (isGame ? 'A new Flutter game.' : 'A new Flutter app.'),
    org: input.org ?? SpecDefaults.org,
    platforms: input.platforms ?? SpecDefaults.platforms,
    backend: backend,
    appwrite: backend == Backend.appwrite
        ? AppwriteConfig(
            endpoint: input.appwriteEndpoint ?? SpecDefaults.appwriteEndpoint,
            // The project and database conventionally share the app's name —
            // that is what every existing app does.
            projectId: input.appwriteProjectId ?? name,
            databaseId: input.appwriteDatabaseId ?? name,
          )
        : null,
    router: input.router ?? SpecDefaults.router,
    navStyle: input.navStyle ?? SpecDefaults.navStyle,
    tabs: input.tabs ?? (isGame ? const <TabSpec>[] : AppSpec.defaultTabs),
    database: input.database ?? SpecDefaults.database,
    locales: input.locales ?? SpecDefaults.locales,
    designSystem: input.designSystem ?? SpecDefaults.designSystem,
    icons: input.icons ?? SpecDefaults.icons,
    features: Features(
      inAppUpdate: input.inAppUpdate ?? SpecDefaults.inAppUpdate,
      notifications: input.notifications ?? SpecDefaults.notifications,
      nepaliDates: input.nepaliDates ?? SpecDefaults.nepaliDates,
      review: input.review ?? SpecDefaults.review,
      devSuffix: input.devSuffix ?? SpecDefaults.devSuffix,
      onboarding: input.onboarding ?? SpecDefaults.onboarding,
    ),
    about: AboutConfig(
      privacyPolicyUrl: input.privacyPolicyUrl,
      moreAppsUrl: input.moreAppsUrl,
      supportEmail: input.supportEmail,
      legalese:
          input.legalese ?? '© $year ${input.displayName ?? _titleize(name)}',
    ),
    tooling: Tooling(
      fastlane: input.fastlane ?? SpecDefaults.fastlane,
      githubWorkflow: input.githubWorkflow ?? SpecDefaults.githubWorkflow,
      screenshots: input.screenshots ?? SpecDefaults.screenshots,
    ),
    agents: (input.agentConfig ?? SpecDefaults.agentConfig)
        ? AgentConfig(
            skills: [
              for (final skill in input.skills ?? SpecDefaults.skills)
                if (skill.appliesTo(kind)) skill,
            ],
          )
        // Turning agent config off means off entirely, even if skills were
        // named — an explicit --no-agent-config should not half-apply.
        : const AgentConfig(mcp: false),
    keystore: input.hasAnyKeystoreField
        ? KeystoreConfig(
            alias: input.keystoreAlias ?? name,
            storePassword: input.keystoreStorePassword ?? '',
            keyPassword:
                input.keystoreKeyPassword ?? input.keystoreStorePassword ?? '',
            dname: input.keystoreDname,
          )
        : null,
  );
}

String _titleize(String name) => name
    .split('_')
    .where((part) => part.isNotEmpty)
    .map((part) => part[0].toUpperCase() + part.substring(1))
    .join(' ');
