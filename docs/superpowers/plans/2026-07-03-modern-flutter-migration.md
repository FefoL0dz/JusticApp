# Modern Flutter Migration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the JusticApp Flutter project run cleanly on Flutter 3.41.9 / Dart 3.11.5, then improve data loading, search, tests, and project hygiene.

**Architecture:** First unblock dependency resolution and null safety, then make the existing UI compile with modern Flutter APIs. After the app runs, replace hardcoded docket rendering with repository-backed data flow, connect search to real docket data, and remove template/demo drift.

**Tech Stack:** Flutter 3.41.9, Dart 3.11.5, Material, JSON asset loading via `rootBundle`, Flutter widget/unit tests.

---

## Current Memory

**Repository root:** `/Users/felipelodes/Desktop/My Projects/JusticApp`

**Current branch/status at audit time:** `master...origin/master`, clean working tree before this plan file.

**Observed toolchain:**
- `flutter --version`: Flutter `3.41.9`, Dart `3.11.5`
- `dart --version`: Dart SDK `3.11.5`

**Known root blocker:**
- `flutter analyze` fails before analysis because `pubspec.yaml` has `sdk: ">=2.7.0 <3.0.0"`.
- Dart 3 requires null safety. Use `sdk: ">=3.0.0 <4.0.0"` for this migration.

**High-risk files:**
- `pubspec.yaml`
- `lib/widgets/side_menu.dart`
- `lib/models/docket_model.dart`
- `lib/repositories/docket_repository.dart`
- `lib/widgets/header_with_seachbox.dart`
- `test/widget_test.dart`
- `assets/sumulas.json`
- `android/` and `ios/` platform folders if regenerated.

**Important current app route:**
- `lib/main.dart`
- `lib/app/binding_effect_docket_app.dart`
- `lib/screens/side_menu_home.dart`
- `lib/widgets/home_page_body.dart`
- `lib/widgets/docket_row.dart`

## Status Board

- [x] Phase 0: Audit project and identify modernization blockers
- [ ] Phase 1: Prepare branch and baseline safety
- [ ] Phase 2: Regenerate or repair modern Flutter platform scaffolding
- [ ] Phase 3: Update package metadata and dependencies
- [ ] Phase 4: Migrate Dart code to null safety
- [ ] Phase 5: Fix modern Flutter API changes
- [ ] Phase 6: Repair repository/data flow
- [ ] Phase 7: Connect real docket data to UI and search
- [ ] Phase 8: Clean demo/template drift
- [ ] Phase 9: Add tests
- [ ] Phase 10: Verify, format, analyze, run
- [ ] Phase 11: Documentation and release hygiene

## File Structure Plan

**Modify:**
- `pubspec.yaml`: project name, SDK constraint, dependencies, assets.
- `lib/main.dart`: keep minimal app entry point.
- `lib/app/binding_effect_docket_app.dart`: modern theme APIs, app title, debug banner.
- `lib/app/constants.dart`: null-safe color shades and constant naming.
- `lib/app/docket_list_samples.dart`: temporary fallback data, rename list to lowerCamelCase.
- `lib/models/docket_model.dart`: null-safe model, robust JSON parsing.
- `lib/repositories/docket_repository.dart`: deterministic async API, no constructor side effects.
- `lib/screens/side_menu_home.dart`: load data once and pass into body/search.
- `lib/widgets/home_page_body.dart`: render list from data instead of hardcoded repeated rows.
- `lib/widgets/docket_row.dart`: modern syntax, remove debug `print`, replace insecure image strategy.
- `lib/widgets/header_with_seachbox.dart`: rename typo later if desired, modern text theme, connect search data.
- `lib/widgets/side_menu.dart`: fix absolute Windows import.
- `test/widget_test.dart`: replace counter template test.

**Create:**
- `test/models/docket_model_test.dart`: parser tests.
- `test/repositories/docket_repository_test.dart`: JSON parsing behavior.
- `test/widgets/home_page_body_test.dart`: basic rendering test.
- Optional `analysis_options.yaml`: modern lints after the app compiles.

**Consider moving/removing after compile is stable:**
- `lib/screens/docket_home.dart`
- `lib/widgets/custom_app_bar.dart`
- `lib/boilerplate_base/widgets/demos/shadow_demo.dart`
- `lib/boilerplate_base/widgets/weird_border.dart`
- `lib/boilerplate_base/widgets/post_with_image.dart`

---

## Phase 1: Prepare Branch And Baseline Safety

### Task 1.1: Create a migration branch

**Files:** none

- [ ] **Step 1: Confirm current status**

Run:

```bash
git status --short --branch
```

Expected:

```text
## master...origin/master
?? docs/superpowers/plans/2026-07-03-modern-flutter-migration.md
```

- [ ] **Step 2: Create branch**

Run:

```bash
git switch -c codex/modern-flutter-migration
```

Expected:

```text
Switched to a new branch 'codex/modern-flutter-migration'
```

- [ ] **Step 3: Commit only the plan if desired**

Run:

```bash
git add docs/superpowers/plans/2026-07-03-modern-flutter-migration.md
git commit -m "docs: add modern Flutter migration plan"
```

Expected: commit succeeds.

### Task 1.2: Capture failing baseline

**Files:** none

- [ ] **Step 1: Run analyzer**

Run:

```bash
flutter analyze
```

Expected failure:

```text
The lower bound of "sdk: '>=2.7.0 <3.0.0'" must be 2.12.0 or higher to enable null safety.
The current Dart SDK only supports null safety.
```

- [ ] **Step 2: Record the failure in implementation notes**

Add a short note to the PR or commit body:

```text
Baseline: Flutter cannot resolve dependencies because the package is pre-null-safety.
```

---

## Phase 2: Regenerate Or Repair Platform Scaffolding

### Task 2.1: Decide scaffold strategy

**Files:**
- Potentially modify: `android/**`
- Potentially modify: `ios/**`
- Modify: `.metadata`

- [ ] **Step 1: Prefer regeneration because platform folders are old template code**

Current Android state:
- Gradle Android plugin `3.5.0`
- Kotlin `1.3.50`
- `compileSdkVersion 29`
- `jcenter()`
- default application id `com.example.justicApp`

- [ ] **Step 2: Run Flutter repair/regeneration**

Use a real organization identifier. If none is known, use a temporary reverse-domain value and rename before release:

```bash
flutter create --platforms=android,ios --project-name justic_app --org com.justicapp .
```

Expected:
- Flutter rewrites/repairs platform files.
- `pubspec.yaml` may be modified.
- Existing `lib/` code remains, but check diff carefully.

- [ ] **Step 3: Inspect platform diff**

Run:

```bash
git diff -- android ios .metadata pubspec.yaml
```

Expected:
- Android Gradle files become compatible with current Flutter tooling.
- iOS Runner files remain standard unless regenerated by Flutter.

### Task 2.2: If regeneration is too noisy, defer platform changes

**Files:** none

- [ ] **Step 1: If `flutter create` overwrites too much, stop and revert only generated platform changes after review**

Do not run destructive reset. Use path-specific restoration only after confirming no user edits exist in those paths:

```bash
git diff -- android ios .metadata
```

If platform changes are unacceptable, ask the user before reverting those paths.

---

## Phase 3: Update Package Metadata And Dependencies

### Task 3.1: Update `pubspec.yaml`

**Files:**
- Modify: `pubspec.yaml`
- Modify generated: `pubspec.lock`

- [ ] **Step 1: Change package name and SDK constraint**

Set:

```yaml
name: justic_app
description: A Flutter app for browsing and searching Brazilian binding precedents.
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: ">=3.0.0 <4.0.0"
```

- [ ] **Step 2: Update dependencies**

Use:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

- [ ] **Step 3: Keep the existing asset**

Use:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/sumulas.json
```

- [ ] **Step 4: Resolve packages**

Run:

```bash
flutter pub get
```

Expected:
- Package resolution succeeds.
- `pubspec.lock` updates to Dart 3 compatible packages.

---

## Phase 4: Migrate Dart Code To Null Safety

### Task 4.1: Update imports after package rename

**Files:**
- Modify every `lib/**/*.dart`
- Modify `test/**/*.dart`

- [ ] **Step 1: Replace imports**

Replace:

```dart
import 'package:justicApp/
```

With:

```dart
import 'package:justic_app/
```

- [ ] **Step 2: Replace broken Windows file import**

In `lib/widgets/side_menu.dart`, replace:

```dart
import 'file:///C:/Users/felip/Desktop/justicApp/lib/app/constants.dart';
```

With:

```dart
import 'package:justic_app/app/constants.dart';
```

### Task 4.2: Migrate `Docket`

**Files:**
- Modify: `lib/models/docket_model.dart`
- Test: `test/models/docket_model_test.dart`

- [ ] **Step 1: Write failing tests**

Create `test/models/docket_model_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/models/docket_model.dart';

void main() {
  group('Docket.fromJson', () {
    test('parses a valid docket', () {
      final docket = Docket.fromJson({
        'sv': 1,
        'description': 'Example description',
        'tags': ['tag one', 'tag two'],
      });

      expect(docket.sv, 1);
      expect(docket.description, 'Example description');
      expect(docket.tags, ['tag one', 'tag two']);
      expect(docket.court, 'STF');
    });

    test('uses safe defaults for missing optional values', () {
      final docket = Docket.fromJson({});

      expect(docket.sv, -1);
      expect(docket.description, '');
      expect(docket.tags, isEmpty);
      expect(docket.court, 'STF');
    });
  });
}
```

- [ ] **Step 2: Run test and verify it fails before migration**

Run:

```bash
flutter test test/models/docket_model_test.dart
```

Expected: fails until package metadata and model migration are complete.

- [ ] **Step 3: Replace model implementation**

Use this shape:

```dart
class Docket {
  const Docket({
    required this.sv,
    required this.description,
    required this.tags,
    this.court = 'STF',
  });

  final int sv;
  final String description;
  final List<String> tags;
  final String court;

  factory Docket.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];

    return Docket(
      sv: json['sv'] is int ? json['sv'] as int : -1,
      description: json['description'] is String ? json['description'] as String : '',
      tags: rawTags is List ? rawTags.whereType<String>().toList() : const <String>[],
      court: json['court'] is String ? json['court'] as String : 'STF',
    );
  }

  @override
  String toString() {
    return 'SV: $sv\nDescription: $description\ncourt: $court\ntags: $tags\n';
  }
}
```

- [ ] **Step 4: Run model test**

Run:

```bash
flutter test test/models/docket_model_test.dart
```

Expected: PASS.

### Task 4.3: Migrate widget constructors

**Files:**
- Modify: `lib/screens/side_menu_home.dart`
- Modify: `lib/widgets/docket_row.dart`
- Modify: `lib/widgets/header_with_seachbox.dart`
- Modify: `lib/boilerplate_base/widgets/demos/shadow_container.dart`
- Modify: `lib/boilerplate_base/widgets/weird_border.dart`

- [ ] **Step 1: Replace nullable key patterns**

Use:

```dart
const WidgetName({super.key});
```

or:

```dart
const WidgetName({Key? key, required this.value}) : super(key: key);
```

- [ ] **Step 2: Replace `@required`**

Replace:

```dart
@required this.size
```

With:

```dart
required this.size
```

- [ ] **Step 3: Make required data non-nullable**

For `DocketRow`, use:

```dart
class DocketRow extends StatelessWidget {
  const DocketRow({super.key, required this.docket});

  final Docket docket;
}
```

---

## Phase 5: Fix Modern Flutter API Changes

### Task 5.1: Update theme code

**Files:**
- Modify: `lib/app/binding_effect_docket_app.dart`

- [ ] **Step 1: Replace removed `cursorColor`**

Use:

```dart
theme: ThemeData(
  scaffoldBackgroundColor: kBackgroundColor,
  colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.grey.shade700,
  ),
  textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
  visualDensity: VisualDensity.adaptivePlatformDensity,
),
```

- [ ] **Step 2: Hide debug banner for a polished default**

Use:

```dart
debugShowCheckedModeBanner: false,
```

### Task 5.2: Update text theme API

**Files:**
- Modify: `lib/widgets/header_with_seachbox.dart`

- [ ] **Step 1: Replace `headline5`**

Replace:

```dart
Theme.of(context).textTheme.headline5
```

With:

```dart
Theme.of(context).textTheme.headlineSmall
```

- [ ] **Step 2: Guard against nullable text style**

Use:

```dart
style: Theme.of(context).textTheme.headlineSmall?.copyWith(
  color: Colors.white,
  fontWeight: FontWeight.bold,
  fontStyle: FontStyle.italic,
),
```

### Task 5.3: Fix color shade nullability

**Files:**
- Modify: `lib/app/constants.dart`

- [ ] **Step 1: Replace nullable color index lookups**

Use:

```dart
final LinearGradient linearGrad = LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: [Colors.red.shade300, Colors.red.shade800],
);

final LinearGradient linearGrad2 = LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: [Colors.blue.shade200, Colors.blue.shade800],
);
```

---

## Phase 6: Repair Repository And Data Flow

### Task 6.1: Add valid JSON fixture asset

**Files:**
- Modify: `assets/sumulas.json`

- [ ] **Step 1: Replace empty file with valid JSON array**

Use:

```json
[
  {
    "sv": 1,
    "court": "STF",
    "description": "Ofende a garantia constitucional do ato jurídico perfeito a decisão que, sem ponderar as circunstâncias do caso concreto, desconsidera a validez e a eficácia de acordo constante de termo de adesão instituído pela Lei Complementar nº 110/2001.",
    "tags": ["Art. 5º, XXXVI CF", "contribuição social", "ato jurídico perfeito", "FGTS", "lei complementar"]
  },
  {
    "sv": 2,
    "court": "STF",
    "description": "É inconstitucional a lei ou ato normativo estadual ou distrital que disponha sobre sistemas de consórcios e sorteios, inclusive bingos e loterias.",
    "tags": ["competência privativa", "consórcios", "sorteios", "jogos de azar", "art. 22, XX CF"]
  },
  {
    "sv": 3,
    "court": "STF",
    "description": "Nos processos perante o Tribunal de Contas da União asseguram-se o contraditório e a ampla defesa quando da decisão puder resultar anulação ou revogação de ato administrativo que beneficie o interessado.",
    "tags": ["processo administrativo", "ampla defesa", "contraditório", "TCU", "devido processo legal"]
  }
]
```

### Task 6.2: Refactor repository to deterministic async methods

**Files:**
- Modify: `lib/repositories/docket_repository.dart`
- Test: `test/repositories/docket_repository_test.dart`

- [ ] **Step 1: Write parser tests**

Create `test/repositories/docket_repository_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/repositories/docket_repository.dart';

void main() {
  group('DocketRepository.parseDockets', () {
    test('parses a JSON array of dockets', () {
      final dockets = DocketRepository.parseDockets('''
      [
        {"sv": 1, "description": "First", "tags": ["a"]},
        {"sv": 2, "description": "Second", "tags": ["b"]}
      ]
      ''');

      expect(dockets, hasLength(2));
      expect(dockets.first.sv, 1);
      expect(dockets.last.description, 'Second');
    });

    test('returns an empty list for an empty JSON array', () {
      final dockets = DocketRepository.parseDockets('[]');

      expect(dockets, isEmpty);
    });
  });
}
```

- [ ] **Step 2: Replace repository implementation**

Use:

```dart
import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:justic_app/models/docket_model.dart';

class DocketRepository {
  const DocketRepository({this.assetPath = 'assets/sumulas.json'});

  final String assetPath;

  Future<List<Docket>> fetchDockets() async {
    final body = await rootBundle.loadString(assetPath);
    return parseDockets(body);
  }

  static List<Docket> parseDockets(String body) {
    final decoded = jsonDecode(body);
    if (decoded is! List) {
      throw const FormatException('Expected a JSON array of dockets.');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Docket.fromJson)
        .toList(growable: false);
  }
}
```

- [ ] **Step 3: Run repository tests**

Run:

```bash
flutter test test/repositories/docket_repository_test.dart
```

Expected: PASS.

---

## Phase 7: Connect Real Docket Data To UI And Search

### Task 7.1: Make home body data-driven

**Files:**
- Modify: `lib/widgets/home_page_body.dart`
- Test: `test/widgets/home_page_body_test.dart`

- [ ] **Step 1: Write widget test**

Create `test/widgets/home_page_body_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/models/docket_model.dart';
import 'package:justic_app/widgets/home_page_body.dart';

void main() {
  testWidgets('renders provided dockets', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: HomePageBody(
            dockets: [
              Docket(sv: 10, description: 'Ten description', tags: ['ten']),
              Docket(sv: 20, description: 'Twenty description', tags: ['twenty']),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Súmula: 10'), findsOneWidget);
    expect(find.text('Súmula: 20'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Replace hardcoded body list**

Use this shape:

```dart
class HomePageBody extends StatelessWidget {
  const HomePageBody({super.key, required this.dockets});

  final List<Docket> dockets;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ListView.builder(
      itemCount: dockets.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWithSearchBox(size: size, dockets: dockets),
              const SizedBox(height: kDefaultPadding),
            ],
          );
        }

        return DocketRow(docket: dockets[index - 1]);
      },
    );
  }
}
```

### Task 7.2: Load dockets in screen with `FutureBuilder`

**Files:**
- Modify: `lib/screens/side_menu_home.dart`

- [ ] **Step 1: Add repository field**

Use:

```dart
class _SideMenuHomeScreenState extends State<SideMenuHomeScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey<ScaffoldState>();
  final DocketRepository _repository = const DocketRepository();
  late final Future<List<Docket>> _docketsFuture;

  @override
  void initState() {
    super.initState();
    _docketsFuture = _repository.fetchDockets();
  }
}
```

- [ ] **Step 2: Replace unused icon fetch state with body future**

Use:

```dart
body: FutureBuilder<List<Docket>>(
  future: _docketsFuture,
  builder: (context, snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(child: CircularProgressIndicator());
    }

    if (snapshot.hasError) {
      return Center(child: Text('Erro ao carregar súmulas.'));
    }

    final dockets = snapshot.data ?? const <Docket>[];
    return HomePageBody(dockets: dockets);
  },
),
```

### Task 7.3: Make search use real dockets

**Files:**
- Modify: `lib/boilerplate_base/widgets/demos/Search_Demo_App.dart`
- Modify: `lib/widgets/header_with_seachbox.dart`

- [ ] **Step 1: Pass data into header**

Use:

```dart
const HeaderWithSearchBox({
  super.key,
  required this.size,
  required this.dockets,
});

final Size size;
final List<Docket> dockets;
```

- [ ] **Step 2: Open search with docket data**

Use:

```dart
showSearch<Docket?>(
  context: context,
  delegate: DocketSearchDelegate(dockets),
);
```

- [ ] **Step 3: Replace static `DataSearch` with `DocketSearchDelegate`**

Use:

```dart
class DocketSearchDelegate extends SearchDelegate<Docket?> {
  DocketSearchDelegate(this.dockets);

  final List<Docket> dockets;

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: AnimatedIcon(
        icon: AnimatedIcons.menu_arrow,
        progress: transitionAnimation,
      ),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildMatches();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildMatches();
  }

  Widget _buildMatches() {
    final normalizedQuery = query.trim().toLowerCase();
    final matches = normalizedQuery.isEmpty
        ? dockets
        : dockets.where((docket) {
            final searchable = [
              docket.sv.toString(),
              docket.description,
              ...docket.tags,
            ].join(' ').toLowerCase();
            return searchable.contains(normalizedQuery);
          }).toList(growable: false);

    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final docket = matches[index];
        return ListTile(
          leading: const Icon(Icons.description_outlined),
          title: Text('Súmula ${docket.sv}'),
          subtitle: Text(
            docket.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => close(context, docket),
        );
      },
    );
  }
}
```

---

## Phase 8: Clean Demo And Template Drift

### Task 8.1: Remove or quarantine unused demo entry points

**Files:**
- Delete or move: `lib/boilerplate_base/widgets/demos/shadow_demo.dart`
- Delete or move: `lib/boilerplate_base/widgets/weird_border.dart`
- Delete or move: `lib/boilerplate_base/widgets/post_with_image.dart`
- Delete or move: `lib/screens/docket_home.dart`
- Delete or move: `lib/widgets/custom_app_bar.dart`

- [ ] **Step 1: Confirm unused files**

Run:

```bash
rg -n "shadow_demo|WeirdBorder|PostWithImage|DocketHome|CustomAppBar|docket_home|custom_app_bar" lib test
```

Expected: only the file definitions themselves appear.

- [ ] **Step 2: Remove unused files if confirmed**

Run:

```bash
git rm lib/screens/docket_home.dart lib/widgets/custom_app_bar.dart
```

For boilerplate demos, either remove them or move them outside `lib/` if the user wants to keep visual experiments:

```bash
mkdir -p dev_demos
git mv lib/boilerplate_base/widgets/demos/shadow_demo.dart dev_demos/shadow_demo.dart
git mv lib/boilerplate_base/widgets/weird_border.dart dev_demos/weird_border.dart
git mv lib/boilerplate_base/widgets/post_with_image.dart dev_demos/post_with_image.dart
```

### Task 8.2: Remove debug/template artifacts

**Files:**
- Modify: `lib/widgets/docket_row.dart`
- Modify: `README.md`
- Modify: Android/iOS app metadata if needed

- [ ] **Step 1: Replace `print` in tap handler**

Use an empty handler or a navigation placeholder:

```dart
onTap: () {
  // Detail screen will be added in a future task.
},
```

- [ ] **Step 2: Replace HTTP image**

Short-term safest option:

```dart
child: CircleAvatar(
  radius: 35,
  backgroundColor: Colors.white24,
  child: Text(
    docket.sv.toString(),
    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
),
```

---

## Phase 9: Add And Repair Tests

### Task 9.1: Replace template widget test

**Files:**
- Modify: `test/widget_test.dart`

- [ ] **Step 1: Replace counter test**

Use:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/app/binding_effect_docket_app.dart';

void main() {
  testWidgets('app renders the home title', (tester) async {
    await tester.pumpWidget(const BindingEffectDocketApp());
    await tester.pump();

    expect(find.text('Súmulas Vinculantes!'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run tests**

Run:

```bash
flutter test
```

Expected: all tests pass.

### Task 9.2: Add lints after compile is green

**Files:**
- Create: `analysis_options.yaml`

- [ ] **Step 1: Add Flutter lints**

Use:

```yaml
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    prefer_const_constructors: true
    sort_child_properties_last: false
```

- [ ] **Step 2: Run analyzer**

Run:

```bash
flutter analyze
```

Expected: either PASS or a finite list of cleanup warnings to fix in this phase.

---

## Phase 10: Verify, Format, Analyze, Run

### Task 10.1: Format source

**Files:** all Dart files touched

- [ ] **Step 1: Format**

Run:

```bash
dart format lib test
```

Expected: files formatted.

### Task 10.2: Run full static checks

**Files:** none

- [ ] **Step 1: Analyze**

Run:

```bash
flutter analyze
```

Expected:

```text
No issues found!
```

- [ ] **Step 2: Test**

Run:

```bash
flutter test
```

Expected: all tests pass.

### Task 10.3: Run app

**Files:** none

- [ ] **Step 1: List devices**

Run:

```bash
flutter devices
```

Expected: at least one iOS simulator, Android emulator, macOS, Chrome, or connected device appears.

- [ ] **Step 2: Run on an available target**

For Chrome:

```bash
flutter run -d chrome
```

For iOS simulator:

```bash
flutter run -d ios
```

Expected:
- App starts.
- Home title appears.
- Docket cards render from `assets/sumulas.json`.
- Search opens and filters real docket content.

---

## Phase 11: Documentation And Release Hygiene

### Task 11.1: Update README

**Files:**
- Modify: `README.md`

- [ ] **Step 1: Replace template README**

Use:

```markdown
# JusticApp

Flutter app for browsing and searching Brazilian binding precedents.

## Requirements

- Flutter 3.41.9 or newer
- Dart 3.11.5 or newer

## Setup

```bash
flutter pub get
flutter test
flutter run
```

## Data

The app loads docket data from `assets/sumulas.json`.
```

### Task 11.2: Commit modernization in logical chunks

**Files:** all touched files

- [ ] **Step 1: Commit package/platform migration**

Run:

```bash
git add pubspec.yaml pubspec.lock android ios .metadata
git commit -m "chore: migrate project scaffolding to modern Flutter"
```

- [ ] **Step 2: Commit null-safety migration**

Run:

```bash
git add lib test
git commit -m "chore: migrate Dart code to null safety"
```

- [ ] **Step 3: Commit data flow**

Run:

```bash
git add assets lib test
git commit -m "feat: load and search docket data from asset"
```

- [ ] **Step 4: Commit docs and cleanup**

Run:

```bash
git add README.md analysis_options.yaml
git commit -m "docs: document modern JusticApp setup"
```

---

## Risks And Decisions

**Package rename risk:** Changing `justicApp` to `justic_app` is technically correct for Dart package naming, but it touches every package import. Do it once early.

**Platform regeneration risk:** `flutter create .` can rewrite Android/iOS scaffolding. Review diffs carefully, especially bundle IDs, app labels, icons, and signing files.

**Data source risk:** The sample legal text should eventually be replaced with authoritative data. The migration should only ensure the JSON asset is valid and the parser is robust.

**Search scope decision:** Phase 7 implements simple local search over `sv`, `description`, and `tags`. Do not introduce a database, remote API, or state-management library until the basic app runs.

**UI scope decision:** Keep the existing red-gradient visual language for this migration. Improve responsiveness only where needed to prevent runtime/layout failures.

## Self-Review

**Spec coverage:**
- Modern Flutter run path: Phases 2, 3, 4, 5, 10.
- Bugfixes: Phases 4, 5, 6, 7, 9.
- Enhancements: Phases 7, 8, 11.
- Suggestions/project hygiene: Phases 8, 9, 11.
- Status/memory: Status Board and Current Memory sections.

**Placeholder scan:** No `TBD`, no unspecified error handling, no vague test task without concrete commands or test code.

**Type consistency:** Plan standardizes package name to `justic_app`, model class remains `Docket`, repository remains `DocketRepository`, home body takes `List<Docket> dockets`, and search delegate returns `Docket?`.
