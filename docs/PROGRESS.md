# Mise: progress and handoff

Each task is done in a new Claude Code session, and a new session remembers nothing from the last one. This file is the memory between them. The task list itself is in `docs/ROADMAP.md`; this file says where we stopped and what a new session must know.

## Where we are

- **Phase:** 2 (foundation and static UI)
- **Current task:** 2.3 Theme tokens (not started)
- **Next step:** download the two fonts as described in "Font setup for task 2.3" below, then write `lib/core/theme/app_colors.dart`.
- **Done before this:** 2.1 Packages and lints, 2.2 Folder skeleton
- **`lib/` today:** the folders with their READMEs, and still the counter demo. Task 2.5 replaces it.

## Environment

- Flutter 3.50.3 in `F:\dev\flutter`, Dart 3.14.3.
- Android SDK in `F:\dev\Android\Sdk`, JDK 21 in `F:\dev\jdk-21`, emulator `Pixel_8` in `F:\dev\Android\avd`.
- **Never install anything on drive C.** `PUB_CACHE` is `F:\dev\pub-cache` and `GRADLE_USER_HOME` is `F:\dev\gradle`, so package downloads already go to F.
- **Running the app:** start the emulator with `flutter emulators --launch Pixel_8`, wait for the Android home screen, then run `flutter run`. Right after a fresh start Android is busy for a few minutes, and the app can hang on the Flutter logo. Once it is calm, the app opens in about 4 seconds. Leave the emulator open while working.
- `Pixel_8` draws with the PC's graphics card (GTX 1060, driver 456.71 from 2020). The setting is in `F:\dev\Android\avd\Pixel_8.avd\config.ini`: `hw.gpu.enabled=yes` and `hw.gpu.mode=host`. If the screen ever goes black or shows glitches, close the emulator and set them back to `no` and `auto`.
- The PC has 16 GB of memory, and the emulator alone takes about 5 GB. Close the browser and other big programs while it runs.

## Git and GitHub

- Repo: https://github.com/anarhabib/recipe-mobile-app (public), linked as `origin`. Nothing is pushed yet.
- **Never commit or push until Anar asks.**
- Each task has its own branch; task 2.2 is on `chore/folder-skeleton`. Once a task is committed, ask Anar whether to merge its branch into `main`. Before starting a new task, run `git branch --no-merged main`. If it lists the last task's branch, `main` doesn't have that work yet, so start the new branch from the last one.
- Push `main` before any other branch. The GitHub repo is empty, and GitHub makes the first branch the default.

## Things to know before writing code

- **Material comes from its own package.** Import `package:material_ui/material_ui.dart`. `package:flutter/material.dart` is deprecated in this Flutter version, and its widgets and themes are different types, so mixing the two breaks theming.
- **Constructors use `new`, not the class name:** `const new({super.key});` instead of `const MyWidget({super.key});`. The strict rule `unnecessary_type_name_in_constructor` asks for it. Most tutorials still show the old form.
- Keep the packages in `pubspec.yaml` in A–Z order. A strict rule checks that too.
- `dart fix --apply` corrects many lint findings by itself. `dart fix --dry-run` shows them first.
- The starter code uses Dart *dot shorthands* (`.fromSeed(...)` instead of `ColorScheme.fromSeed(...)`). Both work.
- **Font setup for task 2.3.** Bundle the original files, never `google_fonts`: the Onest files it downloads have no ə. One file holds every weight, and `fontWeight` works as usual (tested with Onest).
  - Onest, 193 KB: `https://raw.githubusercontent.com/google/fonts/main/ofl/onest/Onest%5Bwght%5D.ttf`
  - Inter, 877 KB: `https://raw.githubusercontent.com/google/fonts/main/ofl/inter/Inter%5Bopsz%2Cwght%5D.ttf`
  - Save them as `assets/fonts/Onest.ttf` and `assets/fonts/Inter.ttf`, add the `OFL.txt` license from each folder, and list them under `flutter: fonts:` in `pubspec.yaml`.
  - Check on the emulator that the headline `Hər mətbəx` looks right.
- **Language setup for task 2.5**, tested in a throwaway project. Put this in `l10n.yaml`, and add `generate: true` under `flutter:` in `pubspec.yaml`:

  ```yaml
  arb-dir: l10n
  template-arb-file: app_az.arb
  output-dir: lib/core/l10n/generated
  preferred-supported-locales: [az]
  nullable-getter: false
  ```

  - Use `AppLocalizations.localizationsDelegates` and `AppLocalizations.supportedLocales`. They already use `material_ui`, so `flutter_localizations` is not needed.
  - Missing texts fall back to Azerbaijani, and Flutter's own buttons are translated too.
  - Always pass `locale:` to `MaterialApp`. Without it, Flutter follows the phone's language.

## Decisions

| Date | Decision | Why |
|---|---|---|
| 2026-12-18 | Only `recipes/` has its layer folders from the start. Other features get `domain/`, `data/` and `presentation/` together with their first file | Avoids about 20 empty folders that only repeat the same explanation |
| 2026-12-18 | Languages are Azerbaijani (main), Russian and English. The app always opens in Azerbaijani, with a switch on Welcome and in Profile | Anar's choice. Rules are in `docs/ARCHITECTURE.md` §12 |
| 2026-12-18 | Headline font is Onest instead of Bricolage Grotesque | Bricolage has no ə and no Russian letters. Onest has both, has equal-width digits for the timer, and is only 4% wider |
| 2026-12-18 | Fonts are bundled from the start, and `google_fonts` is removed | Its Onest files have no ə. Bundling was planned before release anyway |
| 2026-12-18 | Recipe texts are stored in all three languages as `LocalizedText` | ARB files only hold interface text, and nobody can cook from steps they can't read |
| 2026-12-18 | Commits use GitHub's private email address, set for this project only | The repo is public |
| 2026-12-18 | The `public_member_api_docs` lint is off, and every other `very_good_analysis` rule is on | It demands a comment on every public member; our style rule is to comment only when the reason is not obvious |
| 2026-12-18 | `supabase_flutter` waits for Phase 4, and `fl_chart` waits until a chart needs it | No unused packages in the app |
| 2026-12-18 | Shared widgets are built in the first screen task that needs them | Each one can be seen working as soon as it is written |

## If something looks broken

- **"No supported devices connected":** the emulator isn't running. Start it as described in Environment. Don't run `flutter create .` as the message suggests: it adds Windows and web versions that we don't need.
- **Emulator pop-up "Suggested minimum system RAM":** only a warning. Tick "Never show warnings" and press OK.
- **Many red errors such as "Target of URI doesn't exist" or "Undefined class 'Widget'":** the editor can't find the downloaded packages. Run `flutter pub get`, then in VS Code press Ctrl+Shift+P and choose **Dart: Restart Analysis Server**. If `flutter analyze` says "No issues found", the code is fine.

## Session log (newest first)

- **2026-12-18:** Task 2.2 done: folders from `docs/ARCHITECTURE.md` §3, each with a short README. Anar asked not to be stopped after every step, so do a task's steps in a row and explain at the end. Committing still waits for Anar.
- **2026-12-18:** Read all docs and designs. Added the Dart code style rules, the three-language rules and this handoff. Linked the GitHub repo. Task 2.1 done: app packages, developer tools and strict lints; analyze, test and an Android debug build pass. The first build installed Android SDK Platform 35 and CMake 3.22.1 on drive F. All work is committed, and every commit uses GitHub's private email address.
