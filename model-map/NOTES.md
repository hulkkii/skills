# Model map notes

Background and reasons for the choices in [SKILL.md](SKILL.md). Agents do not
need this file to use the map. Add an entry whenever the map changes.

## 2026-12-22: Claude Opus 5.6, and Sol dropped

- Opus 5.6 came out on 2026-12-21. On the Artificial Analysis Index v5.1 it
  scores 59 at medium and 61 at high, using about 30% more output tokens at
  high. UI work therefore starts at medium. Index v5.1 scores are not
  comparable with the v5.0.2 scores below.
  Source: https://artificialanalysis.ai/models/claude-opus-5-6
- Demanding backend work suits both Astra high and Opus medium. Astra is
  listed first because the user's Codex subscription is larger than the
  Claude one.
- When Claude is at its limit, a separate Astra reviews Astra's work. In the
  user's experience a reviewer without the implementer's history often still
  finds things to fix.
- GPT-6.2 Sol is older and weaker than Astra, so no role uses it. The
  council runs with two seats, because a second Astra would share the first
  one's blind spots. Reconsider both when GPT-6.3 Sol is released.

## 2026-12-14: GPT Astra replaces GPT Sol as the main GPT model

- On the Artificial Analysis Index (v5.0.2, score vs subscription cost per
  task), GPT-6.3 Astra medium scored 57.2 at about $0.056 per task. GPT-6.2
  Sol's best point was about 57 at about $0.11. Astra's usage numbers were
  preliminary. The 3x figure means a higher limit: posts on X say Plus, Pro
  and Business plans get 3x more Astra usage than with GPT-6.2 Astra. Not
  checked against OpenAI's own pages.
- Claude Opus 5.5 scored about 59 at about $0.04, so it stays the best value
  at the low end. Astra pulls ahead only at high effort and above.
- Theo (t3.gg), "holy sh*t, they're back", 2026-12-11, early access: on his
  real T3 Code tasks Astra's first pass cost about half of Fable's or Opus's,
  and it finished all tasks in 1 h 27 min against Opus's 2 h 59 min.
- Fallback if Astra exhausts subscription limits: move routine work back to
  Claude Opus medium.

## 2026-12-14: Sol keeps a council seat (replaced 2026-12-22)

The council needs three different model families. Only two providers are
enabled in River, so GPT Sol keeps the third seat next to Opus and Astra.

## 2026-12-14: Graphics as code and 3D row

Theo's video rates Astra far ahead in SVG, icons, illustrations, 3D and game
engine work, such as porting a large game to a new engine in under an hour.
That is one early-access source, not a measured comparison. The row exists so
this work does not fall under the UI row and go to Opus.

## 2026-12-14: Second reviewer for critical review

Theo reports that Astra flags findings that sound plausible but are not true
or not worth acting on, especially when reviewing another model's work. For
critical changes, Opus reviews alongside Astra. review-loop already requires
checking every finding against the code.

## Open

- UI work stays on Opus until Astra has been tried on a real UI task.
- December 2026 fast mode: GPT models had no extra cost for the fast tier.
  The rule ends on 2026-12-31.
