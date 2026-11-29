---
name: game-app-guidelines
description: >
  How a Flutter + Flame game app should look, feel and behave: the main menu and
  Continue, learn-by-watching with no reading, touch targets, gentle failure, feedback
  layers (visual, audio, haptic), difficulty for kids and adults, Pass & Play, art
  direction, accessibility and reduced motion, performance budgets, audio, and a
  pre-release checklist. Use when designing, building or reviewing a screen, a mechanic,
  a sound or the feel of a game, or before shipping one.
---

# Game UI guidelines

For a Flutter + Flame app with one game or a small collection of them, played on phones
and desktops by kids and adults, alone or by passing the device around. Each rule comes
with its reason. Where this project already enforces a rule, the rule names the class or
test that does — so before writing a helper, look for it in `lib/game/kit/`.

The rules were distilled from a shipped family arcade and two sibling game apps: most are
the fix for something that went wrong without them.

## 0. The shell

- **Open onto the game, not onto an app.** Home is the main menu (one game) or a grid of
  game cards (a collection), with round buttons for Settings, sound and music. No tab bar:
  a tab bar makes a game feel like a utility.
- **Put the most likely next action first, and focus it.** Continue when a round was left
  mid-play, otherwise Play. Enter, Space or a gamepad's A starts it without a Tab.
- **Save a round whenever it pauses** — the pause button, Back, the app going to the
  background — and offer Continue on the menu. A phone put down mid-round must never lose
  it. Clear the save when the round ends, and when a new one starts.
- **Show Exit only where an app may close itself:** Android and desktop. Apple rejects
  apps that quit themselves, so there is no Exit on iOS (`canExitApp`).
- **Pause on everything that takes the player away:** the pause button, Back, Escape, P,
  a gamepad's Start, and the app or window losing focus (`GameStage`).
- **Keep sound and music one tap away** on the menu and in the pause overlay
  (`AudioToggles`), not three screens deep in Settings.
- **End on the score, big, and on what went right:** a new best, a place on the local
  leaderboard, something earned. "Play again" has focus.
- **Keep records on the device.** A local leaderboard needs no account, no network and no
  privacy policy section of its own; an online one needs all three.

## 1. Learn by watching, with no reading

- **Teach every rule with a ghost hand (`HintHand`).** A five-year-old cannot read a
  tutorial.
- **Show the hint after a stall:** 1.5 s on a forgiving first turn, 3 s for young players
  and 6 s for others. Experts should not be nagged, and beginners should not be left stuck.
- **Use three hint gestures: tap, swipe, drag.** More gesture types become a vocabulary
  the player has to learn.
- **Make `show()` with the same move a no-op.** If a hint restarts every frame, it never
  finishes its demonstration.
- **Hint only at targets that are on screen.** Pointing at nothing teaches nothing.
- **Replay each hint against the model in a test.** A hint whose gesture fails teaches
  the wrong move.
- **When the player is in danger, the hint acts out the escape straight away.** Danger
  is the moment a decision is least obvious.
- **Show the goal on the first frame**, as a picture of what is wanted (an order bubble,
  a target shape). The goal must read before any action.
- **Make the result of every action visible within one frame.** A touch that seems to do
  nothing reads as a broken game.
- **Identify players by avatar first, with the name second.** Some players cannot read.
- **Give a tap-to-replay prompt (for example, a spoken cue) a visible speaker glyph.**
  An affordance the player cannot see does not exist for them.
- **Run a legibility gate before release.** Show 2–3 frames to a reader with no context
  and ask for the goal, the options, the reward and the risk. A self-audit misses what
  the designer already knows.

## 2. Touch targets and input

- **Make tap targets at least 48×48 dp, and 64 dp or more for primary game actions.**
  Small fingers, imprecise taps.
- **Route taps to the nearest target within about 48 dp, through one input layer.**
  Moving targets and small hitboxes punish kids.
- **Prefer one board-wide surface that responds live under the finger** over many small
  pieces. A gesture split across objects drops halfway.
- **Give each object one gesture.** Tap and drag on the same object fight: a short drag
  lands as a tap.
- **Track each touch by `pointerId`.** A second finger must not orphan the first one's
  object.
- **For a single control, take the first pointer and ignore the rest until it lifts.**
  Two fingers steering one thing is chaos.
- **Treat `onDragCancel` exactly like `onDragEnd`.** A system gesture or backgrounding
  otherwise leaves a ghost object behind.
- **Keep thresholds generous:** swipe at 60 units or with a quick flick, and one swipe
  completes the action. A half-completed action looks like nothing happened.
- **Never drop input during a celebration or transition.** Hold the finger and act when
  ready, and buffer one tap for 150–200 ms. Kids tap ahead.
- **Put the control away from what it changes** when the player must watch the result.
  The finger hides the picture.
- **Provide a "Tap instead of hold" setting, separate from reduced motion.** Holds are a
  motor barrier, and that is a different need.
- **Answer a hold released early (under about 30%) with a nudge**, not a silent drain.
  Otherwise the control looks broken.
- **Refuse input once the turn is over, paused or closed.** A late release must not
  score behind the pause menu.
- **Release every held object and stroke on pause and at turn end.** Resuming should not
  bring back a stuck drag.

## 3. Gentle failure

- **Make the reward louder and bigger than the mistake.** A mistake should never be the
  most dramatic moment of the game.
- **Answer a wrong tap locally,** with a wobble or tint on the tapped object and a soft
  "boop". Do not use a camera shake or a buzzer. It is a nudge, not a telling-off.
- **Let a mistake teach:** replay the cue or show where the item should go. Failure is
  the best moment to show the rule.
- **Telegraph every loss with a visible warning window,** from 0.5 s for adults to 1.5 s
  or more for young players. A loss with no warning feels unfair.
- **Do not drain a hidden resource while the player does the right thing.** The player
  cannot see what they are being punished for.
- **Use lives instead of instant game-over.** A loss costs one, play continues, and the
  spent lives stay visible. One bad drop should not end a turn.
- **Keep the same lives and rules for everyone; change only timing and load.**
  Otherwise Pass & Play scores are not comparable.
- **Give each cause of failure its own look and sound.** The player needs to know what
  went wrong.
- **Make the first turn at any game forgiving:** nothing burns or falls on the first
  mistake. A first impression decides whether a child tries again.
- **Linger 1–1.5 s of game time on the final moment** before showing results. Cutting
  off the collapse or the last catch steals the payoff.
- **Consider a game mode with no failure at all** (a puzzle that only solves). Some
  games suit it.

## 4. Feedback layers

Use one vocabulary across every game in the app:

| Role | Look | Sound | Haptic | Shake |
| --- | --- | --- | --- | --- |
| Routine action | small squash or puff | short click, 3 pitched takes | small | none |
| Reward | gold glints, pop, rising `+N`; best result gold and bigger | rising chime | small to medium | **none** |
| Impact | squash on landing | thud or pop | medium | small |
| Danger | red ring or outline, tremble, smoke | its own warning sound | small | small at most |
| Failure | sinks or falls; each cause distinct | its own sound per cause | medium; **a lost life is large** | medium to large |
| End of turn | none | fanfare | large | none |

- **Route every sound, haptic and shake through one `GameFeedback` facade.** Game code
  never checks a preference itself.
- **Keep a reward free of shake.** Shake means impact or danger, and mixing the two
  muddles both.
- **Reward with four-pointed glints and loss with round puffs.** Shape reads faster than
  colour on a small screen.
- **Draw reward particles at a radius of 8 or more units, and never tiny dots.** A
  4-unit dot vanishes at phone scale.
- **Use hit-stop on impacts that matter:** 0.04–0.06 s on medium, up to 0.15 s on large.
  It makes contact felt.
- **Freeze the world and the turn clock together in a hit-stop**, and let overlapping
  stops take the longest, not the sum. Juice must not cost play time.
- **Use trauma-based shake** (0.15, 0.35 and 0.8 by tier) with a decay of about 1.6/s
  and a maximum offset of about 10 units, built from summed sines. It should be smooth,
  not a random buzz.
- **Shake only the camera.** Rules and collisions never see it.
- **Snap every effect exactly to rest.** Float drift leaves things almost but not quite
  still.
- **Ease floating score text out and fade it over its last 30%.** Linear text vanishing
  at full opacity looks cheap.
- **Draw canvas text in the HUD's bundled font, declared as a pubspec family.** Async
  font loading inside a frame flickers.
- **Give each heat or level change its own sound and flare.** Without them, a change in
  pace is a creep the player cannot feel.

### Haptics

- **Put all haptics behind a Vibration setting, on by default.** Some players and
  parents find them unwelcome.
- **Never call `HapticFeedback` directly from game code, and enforce it with a grep
  test.** A direct call bypasses the setting and double-buzzes.
- **Map the tiers to `lightImpact`, `mediumImpact` and `heavyImpact`.** `selectionClick`
  is silent on many Android phones.
- **Play one haptic per event,** and never both the sound helper's buzz and a direct
  one. A double buzz feels like an error.
- **Give success events a haptic, and give wrong taps a lighter one or none.**
  Confirmation comes first.

## 5. Difficulty for kids and adults

- **Use one difficulty dial, `level` from 0 to 1, that each game maps to its own knobs**
  with `lerp(easiest, hardest)`. The controls stay the same, and only the timing and load
  change.
- **Give each player an age band.** Young players use 0–0.45 and older players
  0.35–1.0. A five-year-old keeps winning while still getting more to do.
- **Carry an `older` flag as well as the level.** The bands overlap, so a game cannot
  tell a child from an adult by the level alone.
- **Start each player at the bottom of their band, and climb 0.1 per turn played, plus
  one extra step for beating par.** A bored adult reaches the tight version sooner.
- **Mark the first round at each game `forgiving`.** Players need a safe place to
  learn. A short, unrecorded practice round is a good addition for games with real
  failure.
- **Use one in-turn adaptive rule in every game:** three good moves in a row raise a
  level (about +15% speed and +1 point), up to a cap of 3, or 5 for adults. Any slip
  resets it to cold. The challenge follows the player, and a struggling player is never
  sped up.
- **Cap every ramp.** For example, speed is capped at 1.6× and busyness at +30%. An
  uncapped ramp always ends a turn the same way.
- **Seed every round from `RoundConfig.seed`.** That makes rounds reproducible, fair and
  testable. `lib/sandbox.dart` replays any seed at any level.
- **Give rules, looks and effects separate RNG streams** (`RoundRandom.rules`, `.looks`,
  `.effects`). Otherwise a settings change, such as fewer particles, alters the round.
- **Draw content from a shuffle bag (`ShuffleBag`):** every item is dealt once before any
  repeats. Random with replacement repeats within a round and feels broken.
- **Never show identical twins side by side,** and re-roll the newcomer instead. Two of
  the same reads as a bug.
- **Tune with bots, not by feel alone.** Play the pure model at child and adult reaction
  times (for example, 0.6 s at 450 u/s and 0.3 s at 900 u/s) over 20 seeds per level. A
  number that is not measured drifts.
- **Include an idle bot.** Doing nothing must neither win nor stall the field.
- **Refill an empty field within about 0.5–0.8 s.** Waiting is not play.
- **Set target turn length at roughly 40 s casual and 70 s skilled.** Shorter feels
  abrupt, and longer drags in Pass & Play.

## 6. Pass & Play

- **Give every turn in a round the same seed.** Everyone faces the same challenge, which
  makes scores comparable.
- **Let difficulty follow each player even on a shared seed.** A child gets forgiving
  timing on the same layout.
- **Run the stages as handoff → playing → turn result → round result,** with an immutable
  session object. That makes the flow explicit and testable.
- **Show only the next player's avatar, big, and one play button on the handoff screen,
  and run nothing.** The device is changing hands.
- **Show the player's avatar and name in a HUD pill.** Otherwise it is unclear whose turn
  it is.
- **Show each turn's result with a record flag, and the round result best first on a
  podium.** The celebration is the reason to pass the device.
- **Optionally loop a short replay of each turn's best moment** (about 8 fps, low
  resolution, still under reduced motion). The next player watches it.
- **Keep records on the device only.** That keeps the privacy story simple for kids.
- **Open player editors and sheets on the root navigator.** Shell chrome must not cover
  their buttons.
- **Make home the games: a grid of cards (two per row on a phone, four when wide) with
  round buttons for players and Settings, and no tab bar.** A tab bar makes it feel like
  an app, not a game.

## 7. Art direction

- **Pick one register** (for example, playful flat editorial) **and write it down,** with
  a palette table of named hex values. Without it, art drifts between games and passes.
- **Use large flat shapes and open silhouettes.** They read at phone size.
- **Separate forms by silhouette, overlap, hue and value, not by ink outlines.**
  Outlines add noise and age the style.
- **Use two or three flat tones per form, with the shadow close to the base**: blend
  about 40% toward the shadow, and lift the light about 25% toward white. Heavy shadows
  muddy small forms.
- **Keep one consistent light direction** (for example, upper left). Mixed lighting reads
  as collage.
- **Read hierarchy as: the active play object first, the characters second, the setting
  third.** The eye must find the action first.
- **Keep decoration at the margins and out of active slots, controls and targets.**
  Patterns compete with gameplay.
- **Reserve one accent colour (for example, gold) for active feedback and best
  results.** It then always means "good".
- **Reserve red for danger.** It then always means "careful".
- **Give essential features (eyes, mouths, props) at least 3 px of thickness at 360 px
  scene width, with gaps of 4 px or more between crucial silhouettes.** Thinner detail
  disappears on a phone.
- **Check the deepest skin tone keeps its features against the face** (for example,
  glasses with a light highlight). It must not read as a silhouette.
- **Keep neutral expressions slightly smiling and sad ones gentle.** Kids react to
  faces.
- **Give every gameplay state a shape or motion difference,** not colour alone. That
  serves colour-blind players and small screens.
- **Give rings and ripples a dark edge under a white stroke.** White vanishes on light
  surfaces.
- **Follow an SVG contract:** SVG 1.1 with `path`, `rect`, `circle`, `ellipse` and `g`,
  inline `fill`, and no filters, masks, text, clips, CSS or embedded images. The loader
  stays simple and the rasteriser stays exact.
- **Rasterise each SVG once at load.** It then costs no more than a PNG per frame.
- **Recolour through reserved token fills** (unique hex values swapped as text). That is
  exact, with no tint maths.
- **Build modular characters with one shared viewBox and origin, and a documented
  back-to-front layer order.** Parts then stack without per-part offsets.
- **Tile grain in code on soft materials only, never baked into vectors.** Hard surfaces
  stay clean.
- **Compose at the fixed world size (for example, 400×720) and paint the bleed** by
  extending the scene. A tall phone then shows no empty bands.
- **Keep everything that plays inside the world rect, and only backdrop in the bleed.**
  Gameplay must not depend on the screen shape.

## 8. Accessibility and reduced motion

- **Treat reduced motion as `in-app switch || MediaQuery.disableAnimationsOf(context)`.**
  The phone's setting must count too.
- **Under reduced motion, make shake and squash zero, cut particles to a quarter, hold
  pulses still and make slide-ins simply appear.** That removes motion sickness and
  distraction.
- **Keep motion that carries meaning,** such as a 4–8 px "no" wiggle or an arc showing
  where an item went. Reduced motion removes decoration, not information.
- **Make sure a still frame still says what the motion said** (a faint still object, a
  still ring). Hiding information under reduced motion makes the game harder.
- **Keep flashing and blinking at or below 3 Hz, starting and ending visible, and test
  it.** This is the WCAG 2.3.1 photosensitivity limit.
- **Show urgency with a scale pulse of 4–6% at 3 Hz or less,** not a flash. It is calmer
  and safe.
- **Provide a "Tap instead of hold" option.** Some players cannot hold.
- **Use no precise gestures, keep hit areas large and timing forgiving.** That is the
  motor accessibility baseline.
- **Give every tappable a semantic label, and run the guideline matrix**
  (`androidTapTargetGuideline`, `labeledTapTargetGuideline`, `textContrastGuideline`) on
  every screen at phone, tablet and desktop sizes. New screens must join it.
- **Make text pairs clear 4.5:1 in every theme, with a test.** Contrast drifts with theme
  edits.
- **Let the device text scale through uncapped,** with an in-app size that multiplies it.
  Do not override the user's need.
- **Set a 14 sp text floor on phones and scale the HUD with the stage on large windows**
  (clamped to about 1–1.6×). Small text in a large window is unreadable.
- **Never wrap the score and clock** (`maxLines: 1`, tabular figures). Only the name
  truncates. A "79" broken over two lines is unreadable.
- **Autofocus the primary button of every panel.** Keyboard, switch and remote users need
  a start point.
- **Draw the focus ring only when `FocusHighlightMode.traditional` is active.** Otherwise
  touch users see a stray ring.
- **Make the pause menu modal.** `ExcludeFocus` and `ExcludeSemantics` cover the game
  behind it, and "keep playing" is focused first. Focus cannot wander behind it.
- **Bind in-game keys (Space, Esc) only while playing.** Space must still activate a
  focused button in menus.
- **For desktop or gamepad builds, map named actions (`act`, `next`, `prev`, `pause`)
  through one action layer,** and route holds through the same hold logic. Raw key checks
  scatter and drift.
- **Make the background full-bleed, and pad the HUD and buttons with
  `MediaQuery.viewPaddingOf`.** A notch or punch-hole must not hide the clock.
- **Use `SystemUiMode.immersiveSticky` during a turn and `edgeToEdge` after it.** Full
  screen while playing, and the bars are back for menus.
- **Reserve HUD bands in world coordinates and clamp play out of them, with a test.**
  Otherwise objects fly under the HUD.

## 9. Performance budgets

- **Hold 60 fps on a low-end Android, which is 16.6 ms per frame, and spend no more than
  8 ms on game `update` + `render` combined.** Kids' devices are cheap.
- **Allocate nothing in `render` or `update`:** no `Paint()`, `Path()`, `TextPainter(`,
  `Vector2(`, `Rect.from…` or `createShader`. Enforce it with a grep test. GC pauses
  show up as hitches.
- **Hold paints, paths and shaders in fields, and rebuild them only on resize or colour
  change.** Most frames change nothing.
- **Cache `TextPainter` layouts keyed on text and style, and re-lay them out only when
  the text changes.** Text layout is the most expensive per-frame mistake.
- **Record static scenes once into a `Picture` or rasterised image.** Background vectors
  do not change.
- **Run particles from preallocated arrays, with caps per tier (4, 10, 28).** A burst
  must not spike GC or overdraw.
- **Cull objects that are off screen.** Do not pay to draw what nobody sees.
- **Drive the HUD with `ValueListenable`s that change only when the value does.** That
  stops Flutter rebuilds every frame.
- **Use game time, not the wall clock.** Use `GameTimers` (`after`, `every`) or `dt`
  countdowns, and never `Future.delayed`, `Timer` or `Stopwatch` in gameplay
  (`test/game/hygiene_test.dart`). Game time pauses with the engine; the wall clock does
  not.
- **Keep the turn clock (`elapsed`) only in the base game's `update`.** One clock pauses
  everything together.
- **Split `dt` into sub-steps of 1/30 s or less, and cap the total at about 0.25 s.**
  Long frames otherwise tunnel through the rules.
- **Call `pauseEngine()` on lifecycle `hide` or `inactive`, on back, and behind
  full-screen overlays.** That saves battery and stops the clock running while the phone
  is down.
- **Make the model emit events that carry everything the view needs (positions and
  ids).** A view that looks up removed state crashes.
- **Give each `ui.Image` holder its own `clone()` and its own `dispose()`.** A shared
  handle gets painted after it is disposed.
- **Use `FilterQuality.low` on scaled raster art.** It looks good enough at a lower cost.

## 10. Audio

- **Synthesise SFX from code where you can** (a `tool/gen_sfx.dart` script). That leaves
  no licences to track, and the sounds are reproducible.
- **Give each repeated sound 3 takes about ±0.8 semitone apart, and never play the same
  take twice in a row.** The ear catches machine-gunning.
- **Use one low-latency `AudioPool` per take, with `maxPlayers` 2–3.** Bursts of taps
  never wait.
- **Meter every sound, both flat and through a 400 Hz high-pass that stands in for a
  phone speaker.** Sounds below 300 Hz disappear on a phone.
- **Make danger at least as loud as the ambience on the phone filter.** An inaudible
  warning is no warning.
- **Mix routine sounds below reward sounds, and the biggest failure above a single
  reward.** Loudness tells the player what matters.
- **Aim for about −18 LUFS integrated loudness on mobile, and check stacked sounds for
  clipping on a device.** Several sounds firing at once is common.
- **Give each meaning its own motif.** Do not reuse a "call to act" sound for a combo.
- **Provide Sound and Music toggles,** with music quiet by default and one tap away.
  Families play in shared rooms.
- **Mix with the player's own audio and respect the silent switch** (`gameAudioContext`).
  A game that stops someone's podcast is uninstalled.
- **Behind the `SfxPlayer` interface, use a `SilentSfxPlayer` in tests and fall back to
  silence on audio errors.** A device with broken audio still plays.
- **Stop or keep the handle of every started sound on lifecycle changes, and delete dead
  stop handlers.** A voice must not play on after backgrounding.
- **Test that every declared take exists on disk.** A missing file is a silent bug.

## 11. Pre-release checklist

### Play and feel

- [ ] Every game has been played on a real low-end Android phone at the hardest level and
      at the gentlest one.
- [ ] Feel-capture frames have been reviewed: the contact sheet with normal motion and
      the contact sheet with reduced motion.
- [ ] A legibility gate has been run per game. An isolated reader named the goal,
      options, reward and risk.
- [ ] Every hint gesture, replayed against the model, succeeds over 40 seeds.
- [ ] The pacing tests pass for the child, adult and idle bots, and turn lengths are in
      range.
- [ ] A seeded playtest gives identical results with reduced motion on and off.
- [ ] Every failure cause has its own look and sound, and rewards never shake.
- [ ] The first round is forgiving.

### Input

- [ ] A cancelled drag (backgrounding mid-drag) leaves no ghost object.
- [ ] A second finger cannot orphan or steal the first one's object.
- [ ] A tap during a celebration or transition still acts.
- [ ] "Tap instead of hold" works in every game that has holds.
- [ ] No input scores after the turn ends or behind the pause menu.

### Accessibility

- [ ] The tap-target, label and contrast guideline matrix passes on every screen.
- [ ] The system "remove animations" setting calms the games, not only the shell.
- [ ] No blink or flash goes above 3 Hz, and that is tested.
- [ ] The text scale reaches the app uncapped, and the score and clock never wrap.
- [ ] The focus ring shows only in keyboard mode, and the pause menu traps focus.
- [ ] The HUD clears the notch and status bar on a punch-hole phone and on a 16:9
      screen.
- [ ] Nothing that plays goes under the HUD or into the bleed.

### Settings

- [ ] The Sound, Music, Vibration, Reduced motion and Tap instead of hold switches all
      persist.
- [ ] A round paused, backgrounded or quit mid-play comes back with Continue.
- [ ] There is no Exit button on iOS.
- [ ] No direct `HapticFeedback`, `Future.delayed` or per-frame allocation in game code,
      enforced by grep tests.
- [ ] Diagnostics and sandbox entry points are absent from the release build.

### Performance

- [ ] A profile build holds 60 fps through the busiest moment on a low-end device.
- [ ] Backgrounding mid-turn pauses the clock, and resuming does not fast-forward.
- [ ] The engine is paused behind full-screen menus.
- [ ] No "disposed image" errors appear in the logs after a full Pass & Play round.

### Audio

- [ ] All SFX are metered, and danger is audible on the phone filter.
- [ ] A stacked-sound recording from a device shows no clipping.

### Store

- [ ] Bundled font licences are registered and appear in the About screen's licences.
- [ ] The target audience and Families decision is made deliberately, because a cartoon
      game appeals to children.
- [ ] The privacy policy URL resolves, and the data safety form matches (on-device
      records only).
- [ ] The build number is bumped and changelogs are added per language.
- [ ] The store-readiness audit has been run, and the release follows the shared
      pipeline.
