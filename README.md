# Anchor

One app with one goal: getting you fit. It's built especially for people with **slow metabolism** due to insulin resistance. It does not just count calories, it actually helps you build a lifestyle tailored for your body. 

**Why I made it:** the good calorie apps are locked behind subscriptions, and no fitness app does everything. You end up with one app for food, one for steps, one for the gym, one for sleep and one for habits, and none of them talk to each other. That gets overwhelming fast.

Anchor puts all of it in one place, and the pieces are connected. A long walk raises today's calorie budget. A walk after a meal lowers that meal's sugar spike. A late dinner shows up as a bigger spike, and short sleep before rough days shows up in your insights. Your weigh-ins recalibrate the whole thing. Every part feeds the same picture of your day.

It's free, everything runs on the phone, there's no account or server, and it works without an AI key. It also understands Pakistani food and hostel/mess meals, which most apps don't.

![Today, meal check, Train and Progress screens](docs/screenshots/overview.png)

> **Not medical advice.** Anchor is a personal project, not a medical device. Its numbers are estimates. If you have PCOS, diabetes or any other condition, talk to your doctor before changing how you eat or exercise.

## Features

**Food logging that understands how people here actually eat**
- Type a meal the way you'd say it: *"mess biryani with 1 cup raita, c3 chai"*. It understands spoons, cups, katori, grams, half plate, "less oil", "no sugar", "3 more boti".
- Everyday dishes are made of parts (boti, spoons of rice, aloo, oil, sugar). Tap + or − on any part and calories and macros update together.
- About 11,900 foods offline, plus barcode lookups (Open Food Facts) and USDA search.
- On-device food photo recognition (MobileCLIP running in ONNX Runtime Web).
- Plate measuring: put your hand next to the plate in a photo, and "half plate, mound" becomes grams.

**A budget that reacts to your day**
- Daily calories from your body, job, step goal and pace, adjusted for extra or missed steps, workouts, the rest of the week and your cycle.
- Calibrates itself against your weigh-ins over time.
- A separate "burned" estimate so the deficit is visible.
- Safety limits: never below 1,200 kcal (women) / 1,500 (men), a smaller deficit with an eating-disorder history, and no deficit while pregnant or breastfeeding.

**Blood sugar habits**
- A "sugar spike" estimate per meal (glycemic load, lowered by fibre, protein, veg first and a walk soon after), showing which food causes it and what would help.
- Post-meal walks detected automatically from Health Connect step records.
- A habit checklist that ticks itself, with a forgiving streak and a "bare minimum" mode for rough days.

**Gym, sleep, reminders**
- 95 exercises, workouts that fit your gym's equipment, and a check for too much or too little training.
- Fixed wake/bed times, real alarms in the Clock app, and a consistency chart.
- Reminders that skip what's already done, shift to your real meal times, and stop at bedtime.

**Insights**: "Fix first" and "Going well" cards from your own logs, plus a weekly food report.

## Screens

| Today | Log a meal | Train | Progress |
|---|---|---|---|
| <img src="docs/screenshots/today.png" width="200"> | <img src="docs/screenshots/meal-check.png" width="200"> | <img src="docs/screenshots/train.png" width="200"> | <img src="docs/screenshots/progress.png" width="200"> |

### On a real phone

Taken from daily use on an Android phone.

| What it has learned | Asking the coach | Photo or barcode | Checking a drink |
|---|---|---|---|
| <img src="docs/screenshots/coach-insights.jpg" width="200"> | <img src="docs/screenshots/ask-coach.jpg" width="200"> | <img src="docs/screenshots/photo-scan.jpg" width="200"> | <img src="docs/screenshots/drink-check.jpg" width="200"> |
| "Fix first" and "Going well", ranked from 11 logged days | Answers use the day's own numbers: sugar, carbs and fibre so far | Point the camera at a plate or a package | Calories, macros and the sugar spike, raised for eating late |

## How it's built

A small native Android shell (`com.anchor.coach`) hosts a single WebView. The interface and all the logic are plain HTML, CSS and JavaScript, with no framework. The native side handles what a web page can't: notifications, the step counter, Health Connect, Clock alarms, network requests and camera access.

```
app/
  assets/index.html   screens, logic and styles
  assets/food/db.js   offline food database (~11,900 foods)
  assets/ai/          on-device image model (ONNX Runtime Web) and barcode reader
native/smali/         Android shell: WebView bridge, reminders, steps, Health Connect
scripts/              build and signing
docs/                 architecture, screenshots, licences
```

The formulas behind the budget, step calories, sugar spike and walk detection are in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Building

Requires Python 3, Java 11+ and your own signing key.

```bash
pip install -r requirements.txt
./scripts/get_tools.sh
ANCHOR_KEYSTORE=/path/to/key.p12 ANCHOR_KEYSTORE_PASS='...' python3 scripts/build.py
```

This produces `build/Anchor.apk` (APK Signature Scheme v2). Targets Android 14, runs on Android 8.0 and newer.

## How it grew

Anchor has been through 19 versions. Each one installs over the last and keeps the user's data.

| Version | What changed |
|---|---|
| v1 | Calorie budget, food log, steps, workouts, check-ins and a Gemini coach |
| v2 | Today card rewritten as Budget − Eaten = Left, with a separate burned estimate and an explainer |
| v3 | Self-ticking daily habits, a forgiving streak and a goal card with an estimated date |
| v4 | Month calendar, and step calories from height and weight (ACSM walking cost) |
| v5 | Reminders that skip finished habits, bare-minimum days with reasons, treadmill logging |
| v6 | Cardio habit, fixed sleep schedule and real alarms in the Clock app |
| v7 | New theme: burgundy, navy and sage, with a Fraunces serif |
| v8 | Wake-up walk and three meal walks detected from steps; one-question check-ins |
| v9 | Onboarding for new users, and notifications capped per day and ranked by importance |
| v10 | Design pass: simpler ring, clearer wording, about 150 sentences rewritten |
| v11 | Skip, swap or add exercises, with progress tracking |
| v12 | On-device food photo model (MobileCLIP), barcode scanning and an offline coach |
| v13 | Describe-a-meal parser, sugar spike estimate, and "Fix first" / "Going well" patterns |
| v14 | Online food search, hand measuring, meal times and walk timing after meals |
| v15 | Food database grown from about 300 to 11,900 foods; walks from Health Connect; 95 exercises |
| v16 | Plate size from a photo with a hand; portions in spoons, ladles, katori and cups |
| v17 | Everyday Pakistani and hostel foods, fruit portions, and recalculated mess dishes |
| v18 | Dishes made of parts with + and −, and one-tap suggestions for the day's targets |
| v19 | Saved meals, supplement reminders, an evening protein check and a weekly food report |
| v19.1 | Low-step days lower the burn estimate and trim that day's budget |

## Privacy

All data stays on the phone in WebView storage. Settings → Export backup gives you a text copy (do this now and then, since uninstalling deletes everything). The only network calls are food lookups (USDA, Open Food Facts) and Gemini, which is used only if you add your own key.

## Credits

Food data from USDA FNDDS, Indian Food Nutrition 5K and the Katori Indian Food Dataset (CC BY 4.0). Image model: Apple's MobileCLIP-S0. Full list and licences in [docs/THIRD_PARTY.md](docs/THIRD_PARTY.md).
