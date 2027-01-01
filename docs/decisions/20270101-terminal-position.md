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
