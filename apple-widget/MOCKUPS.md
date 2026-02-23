# MLB LED Scoreboard — Apple Widget Visual Mockups

All mockups use **real MLB data** from the 2025 season and 2026 Spring Training schedule.

---

## Color Reference

```
Background:   ██  rgb(7, 14, 25)     — Deep scoreboard navy
Amber LED:    ██  rgb(255, 235, 59)  — Primary text / indicators
Team bars:         Per-team from colors/teams.json
Glow effect:       Soft bloom behind all lit elements
```

---

## 1. MEDIUM WIDGET — Live Game (329×155pt)

**NYY 4, BOS 3 — Bot 7, Runner on 1st, 1 out**
*Data: 2025 AL Wild Card Game 2*

```
┌─────────────────────────────────────────────────────────────┐
│▓▓░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░│
│▓▓  N Y Y                              10    1    4         │  ← NYY bar: navy bg, white text
│▓▓░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░│
│▓▓  B O S                               6    0    3         │  ← BOS bar: red bg, white text
│▓▓░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░│
│                               H    E    R                   │  ← RHE header (dim amber)
│─────────────────────────────────────────────────────────────│
│                                                             │
│  P: C. Rodón                ▲           ◇                   │
│                            7th       ◇     ◇               │
│  AB: A. Judge                                               │
│                                    ○  ○  ●                  │
│  2-1                              OUT OUT OUT               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
     amber text                  inning    bases    outs
```

**Rendered approximation:**

```
╔═══════════════════════════════════════════════════╗
║▌ NYY                                  10   1   4 ║  ◀ rgb(12,35,64)
║▌ BOS                                   6   0   3 ║  ◀ rgb(200,16,46)
║                                                   ║
║  P: C. Rodón            ▲        ◇               ║
║  AB: A. Judge           7       ◇ ◇              ║
║  2-1                     ▽     ○ ○ ●              ║
╚═══════════════════════════════════════════════════╝
```

---

## 2. MEDIUM WIDGET — Pregame / Spring Training (329×155pt)

**Today's actual game: NYM @ TOR — 6:07 PM ET**
*Data: Feb 23, 2026 Spring Training*

```
╔═══════════════════════════════════════════════════╗
║▌ NYM                                           0 ║  ◀ rgb(0,45,114)
║▌ TOR                                           0 ║  ◀ rgb(0,61,165)
║                                                   ║
║  C. Holmes (R)                         6:07 PM   ║
║  vs.                                              ║
║  J. Berríos (R)                          ESPN     ║
╚═══════════════════════════════════════════════════╝
```

---

## 3. MEDIUM WIDGET — Final (329×155pt)

**SD 3, CHC 0 — Final**
*Data: 2025 NL Wild Card Game 2*

```
╔═══════════════════════════════════════════════════╗
║▌ SD                                    7   0   3 ║  ◀ rgb(62,52,47)
║▌ CHC                                   4   0   0 ║  ◀ rgb(0,47,108)
║                                                   ║
║  W: A. Morejon                          FINAL    ║
║  L: A. Kittredge                                  ║
║  SV: R. Suarez                                    ║
╚═══════════════════════════════════════════════════╝
```

---

## 4. MEDIUM WIDGET — Extra Innings Final (329×155pt)

**PHI 2, MIN 1 — F/10**
*Data: Sep 28, 2025*

```
╔═══════════════════════════════════════════════════╗
║▌ MIN                                   5   0   1 ║  ◀ rgb(12,35,64)
║▌ PHI                                   3   0   2 ║  ◀ rgb(186,12,47)
║                                                   ║
║  W: O. Kerkering                        FINAL    ║
║  L: C. Laweryson                        F/10     ║
║                                                   ║
╚═══════════════════════════════════════════════════╝
```

---

## 5. MEDIUM WIDGET — Home Run Moment (329×155pt)

**LAD 8, CIN 4 — Top 5, HOME RUN!**
*Data: 2025 NL Wild Card*

```
╔═══════════════════════════════════════════════════╗
║▌ LAD                                  13   3   8 ║  ◀ rgb(0,47,108)
║▌ CIN                                  6   1   4 ║  ◀ rgb(186,12,47)
║                                                   ║
║  P: Z. Littell           ▲        ◇              ║
║  ▓▓ HOME RUN! ▓▓        5       ◇ ◇             ║  ◀ flashing amber
║  0-0                             ○ ○ ○            ║
╚═══════════════════════════════════════════════════╝
```

---

## 6. SMALL WIDGET — Live Game (155×155pt)

**CLE 9, TEX 8 — Bot 10**
*Data: Sep 28, 2025*

```
╔═══════════════════════╗
║▌ CLE              9  ║
║▌ TEX              8  ║
║                       ║
║   ▲          ◇       ║
║  10        ◇   ◇    ║
║   ▽                   ║
║          ○  ○  ●     ║
╚═══════════════════════╝
```

---

## 7. SMALL WIDGET — Pregame (155×155pt)

**SEA @ LAD — 8:05 PM**
*Data: Feb 23, 2026 Spring Training*

```
╔═══════════════════════╗
║▌ SEA              0  ║
║▌ LAD              0  ║
║                       ║
║     8:05 PM          ║
║                       ║
║                       ║
╚═══════════════════════╝
```

---

## 8. SMALL WIDGET — Final (155×155pt)

**CWS 8, WSH 0 — Final**
*Data: Sep 28, 2025*

```
╔═══════════════════════╗
║▌ CWS              8  ║
║▌ WSH              0  ║
║                       ║
║       FINAL          ║
║                       ║
║                       ║
╚═══════════════════════╝
```

---

## 9. LARGE WIDGET — Multi-Game View (329×345pt)

**Featured: NYY 4, BOS 3 (Live) + 3 additional games**
*Data: Mixed 2025 season*

```
╔═══════════════════════════════════════════════════╗
║▌ NYY                                  10   1   4 ║
║▌ BOS                                   6   0   3 ║
║                                                   ║
║  P: C. Rodón            ▲        ◇               ║
║  AB: A. Judge           7       ◇ ◇              ║
║  2-1                     ▽     ○ ○ ●              ║
║───────────────────────────────────────────────────║
║  ● SD   3   @   ● CHC  0                  FINAL  ║
║  ● LAD  8   @   ● CIN  4                  FINAL  ║
║  ● TOR 13   @   ● TB   4                  FINAL  ║
║                                                   ║
║                                                   ║
║                                                   ║
╚═══════════════════════════════════════════════════╝
       ↑ team color dots        compact game rows
```

---

## 10. LOCK SCREEN — Inline Widget

```
  NYY 4  BOS 3  ▼7
```

---

## 11. LOCK SCREEN — Circular Widget

```
    ╭───────╮
    │NYY  4 │
    │BOS  3 │
    │  ▼7   │
    ╰───────╯
```

---

## 12. DYNAMIC ISLAND — Compact (Pill)

```
 ╭──────────╮                          ╭──────────╮
 │ NYY   4  │     ◄── gap ──►         │  3  BOS  │
 ╰──────────╯                          ╰──────────╯
  navy text  amber                    amber  red text
```

---

## 13. DYNAMIC ISLAND — Expanded

```
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║   NYY   4              ▲    ◇              3    BOS      ║
║                       7th  ◇ ◇                           ║
║                                                           ║
║   2-1    ○ ○ ●              AB: A. Judge                 ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
```

---

## 14. SPRING TRAINING — Full Day View (Large Widget)

**Today, Feb 23, 2026 — 14 games scheduled**

```
╔═══════════════════════════════════════════════════╗
║▌ BOS                                           0 ║
║▌ TB                                            0 ║
║  C. Early vs. D. Rasmussen            6:05 PM    ║
║───────────────────────────────────────────────────║
║  ● MIN  0   @   ● DET  0              6:05 PM   ║
║  ● ATL  0   @   ● BAL  0              6:05 PM   ║
║  ● NYM  0   @   ● TOR  0              6:07 PM   ║
║  ● AZ   0   @   ● CLE  0              8:05 PM   ║
║  ● CHC  0   @   ● KC   0              8:05 PM   ║
║  ● SEA  0   @   ● LAD  0              8:05 PM   ║
║  ● ATH  0   @   ● SF   0              8:05 PM   ║
║  +6 more games                                    ║
╚═══════════════════════════════════════════════════╝
```

---

## Color Mapping — Team Bars (actual hex values rendered)

```
NYY  ████████  #0C2340 navy          text: white     accent: white
BOS  ████████  #BD1030 red           text: white     accent: #0C2340
LAD  ████████  #002F6C blue          text: white     accent: #919D9D
SF   ████████  #FA4616 orange        text: black     accent: #EFD19F
CHC  ████████  #002F6C blue          text: white     accent: #C8102E
STL  ████████  #BA0C2F red           text: white     accent: #0C2340
PHI  ████████  #BA0C2F red           text: white     accent: #002D72
ATL  ████████  #0C2340 navy          text: white     accent: #BA0C2F
CLE  ████████  #0F223E navy          text: white     accent: #E31937
SD   ████████  #3E342F brown         text: #FFC72C   accent: #B7A99A
CIN  ████████  #BA0C2F red           text: white     accent: black
CWS  ████████  #000000 black         text: #8D9093   accent: white
```

---

## LED Glow Effect Detail

The signature LED aesthetic comes from layered shadows behind each element:

```
Standard text:     shadow(amber, radius: 1.5, opacity: 0.6)
                 + shadow(amber, radius: 3.0, opacity: 0.3)

Bases (filled):    shadow(amber, radius: 2.0, opacity: 0.4)
                 + diamond filled with solid amber

Inning arrow:      shadow(amber, radius: 1.5, opacity: 0.4)

Team bar text:     NO glow (text on colored background)

Background:        rgb(7, 14, 25) — uniform dark
```

This creates the distinctive warm "backlit LED" look where text appears to
softly bloom against the dark scoreboard surface, exactly matching the
physical LED matrix panel aesthetic.
