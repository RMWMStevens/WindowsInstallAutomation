# Animations

Source: a chat about the slide between virtual desktops, 2026-12-30. Only the
owner's decisions are here.

## 1. Does the personal part turn animations inside windows on?

**Decision:** yes (the owner, 2026-12-30).

**Alternatives:**

- On (chosen).
- Off in Windows, with a setting in Firefox that plays animations anyway: the
  slide between virtual desktops is gone, but each browser needs its own setting.
- A small program of our own that turns them off only while Ctrl+Win is held:
  one more program that always runs.

**Why:** with animations off, browsers ask websites for less motion, so the
owner's own website does not show its animations. It has to work in every
browser. The slide between desktops comes with it. **Undo:** remove its
block in `data/tweaks-personal.psd1`, or the next run turns them on again. Then
`-Restore`, or untick Performance Options > Visual Effects > "Animate controls
and elements inside windows".
