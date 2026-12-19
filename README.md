# Nush: Claude Code handoff package

Everything Claude Code needs to build the app in VS Code, in one folder.

```
claude-code-handoff/
├── README.md            ← this file
├── MASTER_PROMPT.md     ← paste the box into Claude Code as your first message
├── CLAUDE.md            ← Claude Code reads this automatically every session
├── docs/
│   ├── ROADMAP.md       ← features, screens, data model, 8 phases
│   ├── ARCHITECTURE.md  ← professional Flutter structure and rules
│   └── DESIGN.md        ← colors, fonts, spacing, all 29 animations, mapped to Flutter
└── design/screens/      ← HTML reference of the 6 designed screens
```

## How to start

1. Install Flutter and VS Code (Roadmap Phase 0), then run `flutter create --org com.mise --platforms android,ios recipe_app`.
2. Copy `CLAUDE.md`, `docs/` and `design/` from this package into the `recipe_app` folder, next to `pubspec.yaml`.
3. Open `recipe_app` in VS Code and start Claude Code in the terminal (`claude`).
4. Open `MASTER_PROMPT.md`, copy the text inside the box, and paste it as your first message.
5. Read Claude's summary, then type **next** to go step by step.

To see the design while you code, open https://claude.ai/artifact/3fxSCf2mJEFb5w4gNyqUtM and press Play on any screen.
