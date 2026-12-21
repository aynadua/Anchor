# How Anchor works

## Shape of the app

Anchor is a small native Android app (`com.anchor.coach`) that opens one full-screen WebView. Everything the user sees is in `app/assets/index.html`: plain HTML, CSS and JavaScript with no framework and no build step. The native side only does what a web page can't: notifications, step counting, Health Connect, Clock alarms, network requests without CORS limits, camera and file permissions.

```
┌────────────────────────── index.html ──────────────────────────┐
│ screens: Today · Train · Progress · Coach · sheets & check-ins │
│ state S → localStorage                                         │
│ budget & burn · meal engine · spike · habits · insights        │
│ reminders planner · offline coach · vision (ONNX) · barcode    │
└───────────────┬────────────────────────────────▲───────────────┘
        Android.* calls                 callbacks (onHttp, onHealth…)
┌───────────────▼────────────────────────────────┴───────────────┐
│ MainActivity + Bridge · Reminders · ReminderReceiver            │
│ BootReceiver · StepTracker · HealthSync                         │
└─────────────────────────────────────────────────────────────────┘
```

## Native classes (`native/smali`)

| Class | Job |
|---|---|
| `MainActivity` | Hosts the WebView, handles back, camera and file-picker permissions, and exposes `Bridge` as `window.Android` |
| `MainActivity$Bridge` | The JavaScript interface (below) |
| `Reminders` | Stores the day's reminder list and schedules each with `AlarmManager` |
| `ReminderReceiver` | Fires a notification, or takes a silent step reading when the reminder is a step sample |
| `BootReceiver` | Re-schedules reminders after the phone restarts |
| `StepTracker` | Reads the hardware step counter (`TYPE_STEP_COUNTER`) and keeps a log of samples |
| `HealthSync` | Reads Health Connect: steps (daily totals and minute-level `StepsRecord`s), sleep and exercise sessions |

### Bridge methods

| Method | What it does |
|---|---|
| `setReminders(json)` | Replace today's reminders. Each has an id, time, text, weekdays and a "skip if done" key |
| `getSteps()`, `getStepLog()` | Step counter total and timestamped samples |
| `hcStatus()`, `hcRead(...)` → `onHealth` | Health Connect availability and data |
| `setAlarm(h, m, label)`, `showAlarms()` | Create an alarm in the Clock app, or open its alarm list |
| `http(id, method, url, body)` → `onHttp(id, status, text)` | Network requests for food lookups and Gemini |
| `requestNotifPermission()`, `requestStepPermission()` | Runtime permissions |
| `share(text)`, `openUrl(url)`, `vibrate(ms)` | Small helpers |

### Permissions

`INTERNET`, `CAMERA`, `POST_NOTIFICATIONS`, `ACTIVITY_RECOGNITION`, `RECEIVE_BOOT_COMPLETED`, `VIBRATE`, `SET_ALARM` and `health.READ_STEPS`.

## State and storage

All data is one object, `S`, saved to `localStorage` after every change:

- `S.profile`: body, goal, pace, job, gym days, meal times, palm width, plate size
- `S.days[YYYY-MM-DD]`: foods, steps, water, walks, sleep, check-in answers, workout, supplements, bare-minimum reason
- `S.saved` (saved meals), `S.supps` (supplements with times), `S.alarms`, `S.adapt` (calibration factor), `S.ux` (tips seen, unlocked habits)

Settings → Export backup writes `S` as text, and Import backup reads it back. There is no cloud copy.

## Budget and burn

**Base budget**

1. Resting burn: Mifflin–St Jeor, minus 5% for insulin resistance.
2. × activity factor for the job: desk 1.2 (includes about 3,000 steps), mixed 1.3 (5,000), on your feet 1.4 (8,000).
3. \+ calories for steps between that baseline and the step goal.
4. \+ the week's planned gym sessions spread over 7 days.
5. × `S.adapt.factor`, the weigh-in calibration.
6. − the pace deficit (Gentle, Steady, Firm). Never below 1,200 kcal for women or 1,500 for men. With an eating-disorder history the deficit is capped at 400, and pregnancy/breastfeeding means no deficit at all.

**Daily adjustments** (`plan(k)`)

- Steps above the goal: + half their calories.
- Steps below the goal: − half the gap, from 8 pm for today, any time for past days. 0 steps counts as no data.
- Extra workouts and treadmill cardio.
- Clamp the activity adjustment to −150…+300.
- Week balance: overspend earlier in the week is spread across the days left, at most 250 a day.
- Cycle: +100 on period and PMS days.

**Step calories**: stride = 0.413 × height; kcal per step = stride (km) × weight × 0.5 (ACSM walking cost).

**Treadmill**: ACSM walking equation below 8 km/h, running equation above, using speed and incline.

**Macros**: protein 1.6 g per kg of reference weight (70–180 g); carbs 35% of base calories; fat the rest (at least 40 g).

**Calibration**: once there are a few weeks of weigh-ins, the trend in weight is compared with the logged deficit and `S.adapt.factor` is nudged so predictions match reality.

## Meal engine

```
text ─► parseMeal ─► splitMeal ─► foldPartMods ─► resolveItem ─► partsInit ─► applyPartMods ─► itemNut
                                                    │
                                     FOODS (built in + MY_FOODS) · FOODDB (db.js) · online
```

- **Splitting**: commas, "and", "with" break the text into items. Modifiers ("less oil", "no sugar", "3 more boti", "no aloo") attach to the dish they follow.
- **Amounts** (`gramsFor`): g, ml, tsp, tbsp, spoon, serving spoon (30 ml), ladle (90 ml), cup, katori, bowl and plate (scaled by the measured plate and bowl size), piece, slice, palm, fist, and fractions like "half plate".
- **Matching** (`resolveItem`): scores names and aliases across the built-in list, the user's everyday foods (with a bonus), and the 11,900-food database. Default portions come from each food's serving.
- **Parts**: everyday dishes in `PARTS` are lists of units in `PU` (boti 18 g, rice spoon 20 g, aloo wedge 35 g, oil tsp, sugar tsp, chutney, sauce, milk…). A dish's nutrition is the sum of its parts, so changing any part changes calories and every macro together.
- **Oil**: explicit oil grams scale with the portion. "Less oil" halves added oil, except for dishes already marked dry or strained.
- **Nutrition** (`itemNut`): calories, protein, carbs, fat, fibre, sugar and glycemic load.
- **Sources and nudges**: `mealSources` shows which parts bring each macro; `mealNudges` suggests one-tap changes based on what is left of today's targets.

### Sugar spike (`mealSpike`)

Glycemic load of the meal (`glOf`: each carb's glycemic index × its carbs), then multiplied by:

- fibre of 8 g or more: × 0.9
- protein of 25 g or more: × 0.9
- fat of 20 g or more: × 0.95
- veg first: × 0.8
- late meals: +10% after 8 pm, +15% after 10 pm
- walks (`walkEffect`): 15 minutes that start 0–30 minutes after eating take off 30%, up to 35% in total. Starting 30–60 minutes after counts 60%, 60–90 minutes 30%, later nothing.

Under 15 is Low, under 28 Medium, otherwise High. The sheet also names the food responsible for most of it and fixes with their effect.

### Plate measuring

From a top-down photo, the user taps across their knuckles and across the plate rim. The known palm width gives a scale, which gives the plate diameter. A share of the plate (¼ to full) and a shape (flat, mound, heap; or a bowl fill) give a volume, and each food's density gives grams.

## Food photos and barcodes

- **Model**: MobileCLIP-S0 image encoder, converted to ONNX, with large weights stored as float16 to halve the size (`vision.js`: a model skeleton plus the weights, rebuilt into an ONNX model in memory).
- **Runtime**: ONNX Runtime Web (WebAssembly) inside the WebView.
- **Classifier** (`classes.js`): one text embedding per dish class, plus a small bank of real photo embeddings per class. A photo's score is its similarity to the class text plus a bonus for close matches in the bank. Confirmed photos are added to a personal bank, so it learns the user's own plates.
- **Not food**: a set of negative prompts rejects photos that aren't food.
- **Barcodes**: ZXing reads the camera stream; the code is looked up in Open Food Facts, then cached.

Optional Gemini (user's own key) can break a photo into parts with grams, using the hand and plate size as scale. Its parts are re-priced from the food database so numbers stay consistent.

## Walk detection

Health Connect `StepsRecord`s (minute-level) are read from 30 minutes before to 2½ hours after each logged meal time. Runs of steady stepping are merged into walks. A meal walk needs about 900 steps; the wake-up walk needs 400 steps within 16 minutes of the alarm. If Health Connect has nothing, samples from the phone's step counter (taken by silent reminders) are used.

## Habits and streaks

Habits unlock over the first two weeks (the `LADDER`), and most tick themselves: meals logged, in budget, protein, fibre, veg first, three meal walks, steps, water, sleep on schedule, wake-up walk, workout, cardio, supplements. A day counts towards the streak at 60%. One missed day is forgiven. Bare-minimum mode swaps in four small habits, records a reason, and feeds the pattern finder.

## Reminders

`syncReminders` runs whenever the app opens or something is logged:

1. Build every candidate: check-ins, meal walks (30 and 75 minutes after each meal), wake-up walk, water, supplements at their set times plus a 90-minute follow-up, workout, cardio, wind-down, protein at 7 pm when 15 g or more short.
2. Drop anything already done.
3. `smartRem` ranks by priority. Habits done every day this week lose follow-ups; habits often missed move up.
4. Keep the top 8 in week one, then 12, and nothing after bedtime.
5. Send to `Android.setReminders`. Meal reminders move to the user's real average meal times.

## Insights and the offline coach

- **Fix first / Going well**: ranks issues by estimated calorie or habit impact, e.g. the meal most often over, the food that causes most high spikes, low breakfast protein, late dinners, short sleep before bare-minimum days.
- **Your food this week**: share of calories by source, top carb and protein sources, and one or two concrete levers.
- **Coach**: matches the question to an intent (calories left, what to eat, why the weight is stuck, protein, cravings, gym, sleep…) and answers from the user's own data. Gemini, if a key is set, handles anything else.

## Build

`scripts/build.py` assembles `native/smali` into `classes.dex` with smali 2.5.2, zips it with everything in `app/` (`resources.arsc` stored and 4-byte aligned, everything else deflated), and signs the result with APK Signature Scheme v2 using the PKCS#12 key.
