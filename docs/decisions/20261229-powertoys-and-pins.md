# PowerToys, pins and the right-click menu

Source: the owner's notes and answers after a reinstall, 2026-12-29. Only the owner's
decisions are here.

## 1. Which PowerToys tools stay on?

**Decision:** PowerRename, Color Picker and File Locksmith stay on, everything
else goes off, Image Resizer too (the owner, 2026-12-29). The owner was not sure
about the File Explorer add-ons. Until that is decided, they stay on.

**Alternatives**
- **PowerRename, Color Picker and File Locksmith (chosen).**
- Also Image Resizer.
- Without File Locksmith.

**Why:** not given. **Undo:** easy, one line in `data/tweaks-personal.psd1`.

## 2. What happens to Windows' own Start pins?

**Decision:** they all go, and only the owner's selection stays (the owner,
2026-12-29).

**Alternatives:** not recorded, to fill in with the owner.

**Why:** not given. **Undo:** easy, answer no to the question about the pins.

## 3. What does the right-click menu show?

**Decision:** Terminal straight in the menu as the last option, no app extensions
submenu and no "Customize". PowerRename and File Locksmith are in the menu too
(the owner, 2026-12-29). "Show more options" is off as well, as it was on the
owner's PC that day.

**Alternatives**
- **Terminal, PowerRename and File Locksmith (chosen).**
- Also Image Resizer.
- Only Terminal: the PowerToys tools then disappear from the menu.

**Why:** not given. **Undo:** easy, remove the right-click lines in
`data/tweaks-personal.psd1`. A PC keeps what it has until you change it in
Settings or run `-Restore`.
