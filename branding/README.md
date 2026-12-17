# STGR visual identity

STGR Browser uses a restrained dark palette: **dark crimson, near-black, and dark gold**.

| Role | Token | Hex |
| --- | --- | --- |
| Main background | `background` | `#101012` |
| Main surfaces | `surface` | `#191719` |
| Elevated surfaces | `surfaceElevated` | `#211D1E` |
| Brand crimson | `crimson` | `#7A2028` |
| Crimson hover | `crimsonHover` | `#922B35` |
| Brand gold | `gold` | `#A78332` |
| Main text | `text` | `#E8E1D6` |
| Muted text | `textMuted` | `#A9A19A` |
| Borders | `border` | `#393033` |

The canonical machine-readable palette is [theme.json](theme.json).

## Usage rules

- Use near-black for the application canvas and dark charcoal for panels.
- Use crimson for selected tabs, primary buttons, and important active states.
- Use gold sparingly for icons, focus indicators, separators, and premium accents.
- Keep body text warm off-white; do not use gold for long text.
- Avoid large gold-filled surfaces and bright red backgrounds.
- Maintain clear focus indicators and verify contrast for every text/control state.

The theme belongs to the native browser chrome. It must not force pages rendered by Servo into dark mode.
