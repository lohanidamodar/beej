import 'agent_bricks.dart';
import 'backend_bricks.dart';
import 'base_brick.dart';
import 'brick.dart';
import 'error_bricks.dart';
import 'feature_bricks.dart';
import 'game_bricks.dart';
import 'platform_identity_brick.dart';
import 'router_bricks.dart';
import 'theme_bricks.dart';
import 'tooling_bricks.dart';

/// Every brick beej knows about, in the order they contribute.
///
/// Order matters only for presentation and for pubspec dependency order —
/// bricks never overwrite each other's files, and the planner raises a
/// [TemplateCollisionException] if two ever claim the same path.
const List<Brick> allBricks = <Brick>[
  BaseBrick(),
  ErrorCaptureBrick(),
  LocalThemeBrick(),
  SharedThemeBrick(),
  GoRouterBrick(),
  NavigatorBrick(),
  AppwriteBrick(),
  SqfliteBrick(),
  AppDataStorageBrick(),
  PiconsBrick(),
  InAppUpdateBrick(),
  ReviewBrick(),
  NepaliDatesBrick(),
  NotificationsBrick(),
  OnboardingBrick(),
  GameBrick(),
  GameCollectionBrick(),
  GameDailyBrick(),
  GameAchievementsBrick(),
  PassAndPlayBrick(),
  AndroidBrick(),
  PlatformIdentityBrick(),
  FastlaneBrick(),
  GithubWorkflowBrick(),
  ScreenshotsBrick(),
  AgentConfigBrick(),
];
