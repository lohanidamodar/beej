import '../bricks/platform_identity_brick.dart';
import '../bricks/versions.dart';
import '../spec/app_spec.dart';
import '../spec/enums.dart';
import '../spec/icon_defaults.dart';
import '../spec/nepali_labels.dart';
import '../spec/store_locales.dart';

/// Build the mustache context for a spec.
///
/// Templates see booleans (`{{#appwrite}}`), strings (`{{appName}}`) and lists
/// (`{{#tabs}}`). Everything a template could need is computed here so no
/// template has to do arithmetic or string surgery — a template that needs a
/// new derived value gets it added here rather than inlining an expression.
Map<String, dynamic> buildContext(AppSpec spec) {
  final tabs = <Map<String, dynamic>>[
    for (var i = 0; i < spec.tabs.length; i++)
      {
        'id': spec.tabs[i].id,
        'pascalId': spec.tabs[i].pascalId,
        'label': spec.tabs[i].label,
        'icon': iconExpression(
          usePicons: spec.usesPicons,
          iconName: spec.tabs[i].icon,
        ),
        'l10nKey': spec.tabs[i].l10nKey,
        // Falls back to the English label when beej has no word for this id;
        // the ARB marks those so the developer can see what still needs doing.
        'neLabel': nepaliTabLabel(spec.tabs[i].id) ?? spec.tabs[i].label,
        'neTranslated': nepaliTabLabel(spec.tabs[i].id) != null,
        'index': i,
        'isFirst': i == 0,
        'isLast': i == spec.tabs.length - 1,
        'notLast': i != spec.tabs.length - 1,
      },
  ];

  return <String, dynamic>{
    // --- Identity ---
    'name': spec.name,
    'pascalName': spec.pascalName,
    'appName': spec.displayName,
    'description': spec.description,
    'org': spec.org,
    'applicationId': spec.applicationId,
    // Apple bans underscores in a bundle id, so this is not applicationId for
    // any project whose name has one. Anything naming the Apple build — the
    // fastlane Appfile, the Matchfile, the Xcode patch — needs this one.
    'appleBundleId': spec.appleBundleId,

    // --- Kind ---
    'game': spec.isGame,
    'app': !spec.isGame,
    'collection': spec.isGame && spec.game.collection,
    'passAndPlay': spec.isGame && spec.game.passAndPlay,
    'dailyChallenge': spec.isGame && spec.game.dailyChallenge,
    'achievements': spec.isGame && spec.game.achievements,

    // --- Platforms ---
    'android': spec.hasAndroid,
    'ios': spec.hasIos,
    'web': spec.hasWeb,
    'desktop': spec.hasDesktop,
    'mobileOnly': !spec.hasWeb && !spec.hasDesktop,

    // --- Choices ---
    'appwrite': spec.usesAppwrite,
    'offline': !spec.usesAppwrite,
    'appwriteEndpoint': spec.appwrite?.endpoint ?? '',
    // The hosted MCP server only reaches Appwrite Cloud.
    'appwriteCloud':
        spec.appwrite?.endpoint.contains('cloud.appwrite.io') ?? false,
    'appwriteSelfHosted':
        spec.usesAppwrite &&
        !(spec.appwrite?.endpoint.contains('cloud.appwrite.io') ?? false),
    'appwriteProjectId': spec.appwrite?.projectId ?? '',
    'appwriteDatabaseId': spec.appwrite?.databaseId ?? '',

    'goRouter': spec.usesGoRouter,
    'navigator': !spec.usesGoRouter,

    'hasTabs': spec.navStyle.hasTabs,
    'hasDrawer': spec.navStyle.hasDrawer,
    'tabsOnly': spec.navStyle == NavStyle.tabs,
    'drawerOnly': spec.navStyle == NavStyle.drawer,
    'tabsAndDrawer': spec.navStyle == NavStyle.tabsAndDrawer,
    'tabs': tabs,
    'tabCount': spec.tabs.length,
    // Play listing locale directories, as maps rather than bare strings so
    // templates can use `{{code}}` — mustache's `{{.}}` for scalar lists is
    // not worth relying on here.
    'playLocales': [
      const {'code': 'en-US'},
      if (spec.locales.contains('ne')) const {'code': 'ne-NP'},
    ],
    // App Store Connect accepts a fixed list of languages, and Nepali is not
    // on it — fastlane's ALL_LANGUAGES, generated from Apple's own list, has
    // bn-BD, hi and nine Indian languages but no `ne`. A listing directory
    // Apple does not know is rejected by `deliver`, so the App Store side has
    // to be filtered rather than mirroring the Play locales.
    'appStoreLocales': [
      for (final locale in spec.locales)
        if (appStoreLanguage(locale) != null)
          {'code': appStoreLanguage(locale)!},
    ],

    'sqflite': spec.usesSqflite,
    // Whether lib/core/storage/app_data_directory.dart is generated.
    'hasAppData': spec.hasAppData,
    'hasDatabase': spec.database != DatabaseKind.none,

    'picons': spec.usesPicons,
    'materialIcons': !spec.usesPicons,
    'iconImport': spec.usesPicons ? "import 'package:picons/picons.dart';" : '',

    'sharedDesignSystem': spec.usesSharedDesignSystem,
    'localDesignSystem': !spec.usesSharedDesignSystem,

    // --- Features ---
    'inAppUpdate': spec.features.inAppUpdate,
    'notifications': spec.features.notifications,
    'nepaliDates': spec.features.nepaliDates,
    'review': spec.features.review,
    'devSuffix': spec.features.devSuffix,
    'onboarding': spec.hasOnboarding,
    'devIdSuffix': devIdSuffix,
    // The launcher label for builds that are not the store build. The
    // unsuffixed one is `appName`.
    'devAppLabel': '${spec.displayName}$devLabelSuffix',

    // --- Tooling ---
    'fastlane': spec.tooling.fastlane,
    'githubWorkflow': spec.tooling.githubWorkflow,
    'screenshots': spec.tooling.screenshots,
    'flutterVersion': Versions.flutterForCi,
    'mcp': spec.agents.mcp,
    // The Tooling section documents the MCP servers and the Android
    // CLI; with neither it would be an empty heading.
    'hasTooling': spec.agents.mcp || spec.hasAndroid,
    'hasSkills': spec.agents.skills.isNotEmpty,
    'skills': [
      for (final skill in spec.agents.skills) {'name': skill.wire},
    ],
    'signing': spec.keystore != null,
    'keystoreAlias': spec.keystore?.alias ?? '',
    'keystoreStorePassword': spec.keystore?.storePassword ?? '',
    'keystoreKeyPassword': spec.keystore?.keyPassword ?? '',
    'keystoreFile': 'keystore/${spec.name}.jks',

    // --- Localization ---
    'locales': [
      for (final locale in spec.locales)
        {'code': locale, 'isTemplate': locale == 'en'},
    ],
    'hasNepali': spec.locales.contains('ne'),
    'localeCodes': spec.locales.join(', '),

    // --- About ---
    // A tile is generated only when its value is set — a row linking nowhere
    // is worse than an absent row in a fresh project.
    'hasPrivacyPolicy': spec.about.hasPrivacyPolicy,
    'hasMoreApps': spec.about.hasMoreApps,
    'hasSupportEmail': spec.about.hasSupportEmail,
    // core/ui/feedback.dart is reached only from the More-apps tile
    // (toast) and the Appwrite sign-out tile (confirm).
    'tilesUseFeedback': spec.about.hasMoreApps || spec.usesAppwrite,
    'privacyPolicyUrl': spec.about.hasPrivacyPolicy
        ? spec.expandPlaceholders(spec.about.privacyPolicyUrl!)
        : '',
    'moreAppsUrl': spec.about.hasMoreApps
        ? spec.expandPlaceholders(spec.about.moreAppsUrl!)
        : '',
    'supportEmail': spec.about.supportEmail ?? '',
    'legalese': spec.about.legalese,

    // --- Icon constants used by generated chrome ---
    // Named explicitly per set: these are beej's own chrome, so there is a
    // correct icon in both vocabularies and nothing to guess.
    'iconSettings': _chrome(
      spec,
      picons: 'gear',
      material: 'settings_outlined',
    ),
    'iconAbout': _chrome(spec, picons: 'info', material: 'info_outline'),
    'iconPrivacy': _chrome(
      spec,
      picons: 'shieldCheck',
      material: 'privacy_tip_outlined',
    ),
    'iconLicense': _chrome(
      spec,
      picons: 'scroll',
      material: 'description_outlined',
    ),
    'iconShare': _chrome(
      spec,
      picons: 'shareNetwork',
      material: 'share_outlined',
    ),
    'iconRate': _chrome(spec, picons: 'star', material: 'star_outline'),
    'iconMoreApps': _chrome(
      spec,
      picons: 'appWindow',
      material: 'apps_outlined',
    ),
    'iconSupport': _chrome(spec, picons: 'envelope', material: 'mail_outline'),
    'iconAccent': _chrome(
      spec,
      picons: 'palette',
      material: 'palette_outlined',
    ),
    'iconTheme': _chrome(spec, picons: 'moon', material: 'dark_mode_outlined'),
    'iconLanguage': _chrome(spec, picons: 'translate', material: 'translate'),
    'iconTextSize': _chrome(spec, picons: 'textAa', material: 'format_size'),
    'iconAccount': _chrome(spec, picons: 'user', material: 'person_outline'),
    'iconDiagnostics': _chrome(
      spec,
      picons: 'bug',
      material: 'bug_report_outlined',
    ),
    'iconFeedback': _chrome(
      spec,
      picons: 'chatText',
      material: 'feedback_outlined',
    ),
    'iconOnboardingWelcome': _chrome(
      spec,
      picons: 'handWaving',
      material: 'waving_hand_outlined',
    ),
    'iconOnboardingReady': _chrome(
      spec,
      picons: 'checkCircle',
      material: 'check_circle_outline',
    ),
    'iconSignOut': _chrome(
      spec,
      picons: 'signOut',
      material: 'logout_outlined',
    ),

    // --- Game chrome ---
    'iconPlay': _chrome(spec, picons: 'play', material: 'play_arrow_rounded'),
    'iconRestart': _chrome(
      spec,
      picons: 'arrowCounterClockwise',
      material: 'replay',
    ),
    'iconPause': _chrome(spec, picons: 'pause', material: 'pause_rounded'),
    'iconHome': _chrome(spec, picons: 'house', material: 'home_outlined'),
    'iconExit': _chrome(spec, picons: 'signOut', material: 'exit_to_app'),
    'iconScores': _chrome(
      spec,
      picons: 'trophy',
      material: 'emoji_events_outlined',
    ),
    'iconScore': _chrome(spec, picons: 'star', material: 'star_rounded'),
    'iconBest': _chrome(
      spec,
      picons: 'crown',
      material: 'workspace_premium_outlined',
    ),
    'iconTimer': _chrome(spec, picons: 'timer', material: 'timer_outlined'),
    'iconHurry': _chrome(spec, picons: 'lightning', material: 'bolt'),
    'iconDaily': _chrome(
      spec,
      picons: 'calendarStar',
      material: 'event_available_outlined',
    ),
    'iconPlayers': _chrome(spec, picons: 'users', material: 'group_outlined'),
    'iconAddPlayer': _chrome(
      spec,
      picons: 'userPlus',
      material: 'person_add_alt',
    ),
    'iconRemove': _chrome(spec, picons: 'trash', material: 'delete_outline'),
    'iconLocked': _chrome(spec, picons: 'lockSimple', material: 'lock_outline'),
    'iconSoundOn': _chrome(
      spec,
      picons: 'speakerHigh',
      material: 'volume_up_outlined',
    ),
    'iconSoundOff': _chrome(
      spec,
      picons: 'speakerSlash',
      material: 'volume_off_outlined',
    ),
    // Phosphor has no music-off glyph; the toggle's own state carries it.
    'iconMusicOn': _chrome(
      spec,
      picons: 'musicNotes',
      material: 'music_note_outlined',
    ),
    'iconMusicOff': _chrome(
      spec,
      picons: 'musicNotes',
      material: 'music_off_outlined',
    ),
    'iconHaptics': _chrome(spec, picons: 'vibrate', material: 'vibration'),
    'iconReducedMotion': _chrome(
      spec,
      picons: 'sparkle',
      material: 'animation',
    ),
    'iconTapInsteadOfHold': _chrome(
      spec,
      picons: 'handTap',
      material: 'touch_app_outlined',
    ),
    'iconGameCatcher': _chrome(
      spec,
      picons: 'basket',
      material: 'shopping_basket_outlined',
    ),
    'iconGamePopper': _chrome(spec, picons: 'target', material: 'adjust'),
    'iconAchievementFirst': _chrome(
      spec,
      picons: 'flag',
      material: 'flag_outlined',
    ),
    'iconAchievementHeat': _chrome(
      spec,
      picons: 'lightning',
      material: 'local_fire_department_outlined',
    ),
    'iconAchievementScore': _chrome(
      spec,
      picons: 'star',
      material: 'star_outline',
    ),
    'iconAchievementRounds': _chrome(
      spec,
      picons: 'medal',
      material: 'military_tech_outlined',
    ),
    // Avatars: distinct pictures, so no two players are told apart by
    // colour alone.
    for (final (i, (picons, material)) in const [
      ('cat', 'pets'),
      ('dog', 'cruelty_free'),
      ('bird', 'flutter_dash'),
      ('fish', 'set_meal'),
      ('butterfly', 'emoji_nature'),
      ('flower', 'local_florist'),
      ('sun', 'wb_sunny'),
      ('moon', 'nightlight_round'),
    ].indexed)
      'iconAvatar$i': _chrome(spec, picons: picons, material: material),
  };
}

/// The Dart expression for a chrome icon that beej itself places, where the
/// correct constant is known in both icon sets.
String _chrome(
  AppSpec spec, {
  required String picons,
  required String material,
}) => spec.usesPicons ? 'PiconsRegular.$picons' : 'Icons.$material';
