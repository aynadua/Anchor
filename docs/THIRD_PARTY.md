# Third-party material

## Bundled in the app

| What | Where | Licence |
|---|---|---|
| MobileCLIP-S0 image encoder (Apple), ONNX export by Xenova | `app/assets/ai/vision.js` | Apple sample code licence, see `app/assets/ai/MOBILECLIP_LICENSE.txt` |
| ONNX Runtime Web 1.20.1 | `app/assets/ai/ort-*.js` | MIT |
| ZXing (`@zxing/library` 0.21.3) | `app/assets/ai/zxing.min.js` | MIT |
| Inter | `app/assets/fonts/` | SIL Open Font Licence 1.1 |
| Fraunces | embedded in `app/assets/index.html` | SIL Open Font Licence 1.1 |

## Data in the food database (`app/assets/food/db.js`)

| Source | Licence |
|---|---|
| USDA FNDDS survey foods (via `tramzel/fndds` on Hugging Face) | US government work, public domain |
| Indian Food Nutrition 5K (`thebarbellcrew/indian-food-nutrition-5k`) | MIT |
| Katori Indian Food Dataset | CC BY 4.0, attribution required |

Everyday foods, Pakistani packaged foods and dish parts were added by hand from product labels and recipe estimates.

## Photo classifier

The class embeddings in `app/assets/ai/classes.js` were computed from `ethz/food101`, `bharat-raghunathan/indian-foods-dataset` and `rajistics/indian_food_images` (Hugging Face). No images from these datasets are included.

## Looked up at runtime

- Open Food Facts (barcodes): ODbL. Products found are cached on the phone.
- USDA FoodData Central search, using the public `DEMO_KEY`.
- Google Gemini, only with the user's own key.
