# X style guide (language-agnostic template)

Used by every agent that drafts posts. It was derived from analysing the owner's own post
history and a set of reference accounts in the niche; adapt the numbers to your account.
Examples are in English, but the rules were written for a non-English account.

## 0. The idea in one line

Write like **an EV owner who lives with solar and a home battery and says what they
think**, not like a journalist summarising the news.

## 1. Do / Don't

### Do
1. **Short first line (≤ 25 characters/words-equivalent) with tension**: a contrast, a
   surprise, a confession or a verdict. It must work alone in the preview.
2. **One idea per post**, one sentence per line, blank line between blocks.
3. **A clear personal opinion early** (line 2-4): "I'm in the X camp", "honestly, fine by me",
   "this bugs me a bit".
4. **Concrete experience, only from confirmed facts.** One vivid detail beats three data points.
5. **Numbers in money or something tangible** (per month, km, "for two cars"), in the
   audience's currency.
6. **Emotion in words**: scary, awful, quietly happy, ironic, honestly surprised.
7. **Mix polite base register with short plain-register sentences**, like a person talking.
8. In the main post, **at least one "!" or "…"** where emotion fits. 0-2 emoji, as a bullet or
   a closing beat, never as filler.
9. **Quote live viral posts** (high impressions, or rising fast, under ~6 h old) *with your
   own stance*: this produced the best posts in our data.
10. **Close with an opinion, punchline or verdict** (section 4).

### Don't
1. ❌ Blog-style bracketed headlines of 40-60 characters. At most one short hook in
   brackets per day, only for real breaking news.
2. ❌ A generic survey question at the end ("What do you think?").
3. ❌ More than 3 bullets, or block headers. Put dense data **in the image**.
4. ❌ Sources in parentheses after every sentence. One mention at most, or in the image,
   or in your own reply.
5. ❌ Report disclaimers ("approximate", "mechanical conversion", "may differ"). If needed,
   one casual "roughly".
6. ❌ Retelling the whole news before giving an opinion: reaction first, minimum data after.
7. ❌ The same template in every post (hook → news → list → "honestly" → "at our house" → question).
8. ❌ Forced "day of the …" posts without a real story behind them.
9. ❌ Hashtags, "continued in replies", "details in the image".
10. ❌ More than one "honestly" or "as a two-EV owner" per day across all posts.

## 2. Blacklist of mechanical phrasing (seen in early drafts)

| Avoid | Better |
|---|---|
| "As for what concerns me as a user: …" | "This one is quietly scary." |
| "As a user of X / from the standpoint of X" | (say it directly) "At our place…" |
| "It has been reported that / they announce that" | "Apparently… / they just announced…" |
| "So, how much does it actually cost?" | "So what does it cost? About +X a month." |
| "The real issue is what comes next." | "What scares me is what comes next." |
| "On the other hand, Y goes the other way." | "And electricity gets cheaper." |
| "This is a summary of …" | (delete it) |
| "I took a look at … / it showed up in my feed" | (delete it; start with the reaction) |
| "How about you? Are you team A or B?" | "I'm team A." |
| "This is only a mechanical conversion" | "roughly" |
| "…may be the case." (as closing) | "I think so." / "Come on." |
| "…says it all." | "That's impressive." |

## 3. Opening patterns

See `../hooks/hook_templates.md` for 20 reusable patterns. In short:
contrast in two beats, irony of the headline, lived scene with "…", first-person stake,
verdict after a long test, the personal number first, rhetorical question → dry punchline,
gentle sarcasm, honest surprise, "explain it simply" format, urgency (only with a real
deadline), and an ultra-short quote reaction ("Exactly.", "Bold move.", "Too expensive…").

## 4. How to close (no question)

End with **what the owner thinks**, in one short sentence:
- **Verdict**: "Bottom line: if you can charge at home, EVs are fine in winter."
- **Nuanced stance**: "Paying is fine. Targeting a specific group isn't."
- **Humorous paradox**: "Don't use heating and they complain; use it and they say consumption is bad."
- **Confession**: "I switched lights off all the time. Feels a bit pointless now."
- **Bet**: "I think this will be normal in three years."

If a question is unavoidable (at most 1 post in 3), make it **binary, provocative and
already answered by the owner**: "I'd buy. Used EV at a discount, yes or no?"

## 5. Data and charts without sounding like a report

- **One star number** in the first two lines; at most two supporting numbers; the rest in the image.
- **Translate it to life**: per month, "per bath", "for two cars for a month".
- **Image style**: big title (≤ 12 characters), A vs B or before/after in two columns,
  verdict big at the bottom, source in small print. It must be readable as a thumbnail.
  Bar charts only if the chart *is* the story (a spike, a jump).
- **Home-automation and energy posts tell a story** (what happened, what surprised you, what
  you changed), not a log. No text tables.
- **Long analyses**: one post (≤ 450 characters) with the story and the image, plus one reply
  of your own with the details. Never two 1,000-character blocks.

## 6. Recommended length

| Type | Length | Note |
|---|---|---|
| Main (quote of a viral post or an opinionated original) | 140-350 | 280-450 often had the best median on our data |
| Quote reaction | 10-80 | Only on posts with high impressions or rising; without a viral behind it, it doesn't work |
| Owner moment / photo | 60-160 | One scene, one emotion, one number |
| Data analysis (HA, energy, API) | ≤ 450 + image | Extra detail in your own reply |
| Radar X reply | 20-80, 1-2 lines | Reaction + one personal data point. No question back, no links |

## 7. Batch format: 1 main + 2 more, all publishable

Each slot brings **3 different posts, all ready to publish**, on different topics/angles that
don't compete, at fixed times with **at least 45 minutes between any two posts** (replies and
other automated posts included).

- **1/3 MAIN**: strongest; ideally a quote of a live viral post/trend with an owner's stance.
- **2/3 REACTION**: an ultra-short quote of another viral post; else an owner's moment.
- **3/3 PERSONAL**: a real moment from home or a personal number. No news.

### Batch template

```
=== BATCH <SLOT_TIME> · <DATE> (3 posts, all for publishing) ===
[1/3 MAIN]      <time> · quote of <URL, impressions, age> · image: <path or none>
<text>
[2/3 REACTION]  <time> · quote of <URL>
<text>
[3/3 PERSONAL]  <time> · image: <path or none>
<text>
Checks: no long [headline] · no generic question · ≥1 "!" or "…" in the main · ≤1 "honestly" a day
        · ≤3 bullets · different topics
```

## 8. Before / after (illustrative)

**Before**
```
[Fuel subsidy shrinks next week: how much more will drivers pay? We calculated]
From 12/3 the subsidy shrinks step by step. The reference price rises from 170 to
- 172 (12/3) - 174 (12/10) - 175 (12/17) (ministry).
So what does a 5-unit rise really mean? The real issue is what comes next.
When prices return to normal, will it change your next car?
```

**After**
```
The fuel subsidy shrinks next week.
172 on the 3rd, 175 by the 17th.

At 20 km/L and 1,000 km a month that's roughly +250 a month.
Honestly, for one month it's noise.

What worries me is what comes next: the plan is +5 every month into spring.

Both our cars are EVs charged at home, so it doesn't hit us directly.
"170 is normal" was only ever a feeling the subsidy created.
```
Why it's better: a normal first sentence, two numbers instead of a list, no sources in
parentheses, no question, and it closes with an opinion.

## 9. Quick checklist before delivering

- [ ] First line short and makes you want to read on?
- [ ] An owner's opinion within the first four lines?
- [ ] At least one emotion (word, "!", "…", emoji)?
- [ ] Closes with a verdict, punchline or confession, not a survey?
- [ ] At most 3 bullets and one source?
- [ ] All money in the reference currency?
- [ ] Any personal fact the owner hasn't confirmed? → remove it.
- [ ] The 3 posts of the batch have different topics and are 45 minutes apart?

## 10. Illustrated posts

In each batch, one post (usually the personal or the funny one, not the one that already has
a data chart) gets a light-hearted comic-style illustration: black-and-white panel with
screentones and soft colour accents, exaggerated expressions, onomatopoeia, no logos, brands,
real people or location clues, and no invented numbers in the image. Generate it with an
image tool and let the owner attach it manually.
