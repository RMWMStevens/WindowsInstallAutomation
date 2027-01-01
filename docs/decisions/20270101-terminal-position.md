# Where Terminal opens

Source: the owner's request and try-out, 2027-01-01. Only the owner's decisions
are here.

## 1. Where does a new Terminal window open?

**Decision:** with its top left corner at 20% of the screen's width and 20% of
its height, and in the middle on a small screen (the owner, 2027-01-01).

**Alternatives**
- **20% and 20% (chosen):** a bit to the top left of the middle. On the owner's
  3840 x 2160 screen that is 768, 432.
- 888, 446 on the same screen: liked, but a bit too far to the right.
- Let Windows pick: the window then has to be dragged into place every time.

**Why:** the owner tried it and found it much better. **Undo:** remove its block
in `data/tweaks-personal.psd1`, then remove the position in Terminal's own
settings, under Startup.

## 2. When is a screen small?

**Decision:** under 1536 x 864 after Windows' scaling (the owner, 2027-01-01).

**Alternatives**
- **1536 x 864 (chosen):** a 1920 x 1080 laptop at 125% gets the same place as a
  big screen. A window of the default size fits there with little room to spare
  (estimated, not tested).
- 1920 x 1080: more room to spare, but that laptop would open in the middle.

**Why:** the same place everywhere, as long as the window stays on the screen.
**Undo:** change the two numbers in the script.
