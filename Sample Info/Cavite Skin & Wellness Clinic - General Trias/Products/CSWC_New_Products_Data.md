# DermaApp — Product Entries (Inventory Module)
## Clinic: Cavite Skin & Wellness Clinic (CSWC)

**Notes on assumptions made for consistency:**
- **Clinic:** Cavite Skin & Wellness Clinic (CSWC's first batch of products — previously had 0)
- **Category:** Updated to match the actual system dropdown values (Topical Medications, Cleansers, Moisturizers, Sunscreen, Supplements) for accurate patient-facing browse/search behavior
- **Low Stock Threshold:** 15 units for all products, matching the convention used for DermaCare Clinic – Imus
- **Stock Quantity:** left at 0 — to be populated separately during inventory testing, same as the DermaCare batch
- **Prices:** in PHP, positioned as house-brand/clinic-exclusive dermocosmetic pricing (mid-range, slightly below premium international brands like CeraVe/Cetaphil since these are generic-label lines) — treat as realistic placeholder data for testing, not exact SRP
- These 5 products use **fictional house brand names** (DermaClear, SkinRestore, RadiantDerm, SunGuard, ClearDerm) as shown on the uploaded packaging — distinct from DermaCare Imus's stocked brands (CeraVe, Cetaphil, Neutrogena), which reinforces CSWC as a separate, independently-supplied clinic for thesis testing purposes
- Ingredient lists, warnings, and directions are written to be clinically plausible and consistent with the active ingredients printed on each package

---

## 1. DermaClear Adapalene Gel 0.1% 15g

| Field | Value |
|---|---|
| Clinic | Cavite Skin & Wellness Clinic |
| Product Name | DermaClear Adapalene Gel 0.1% |
| SKU | DCL-ADA-015G |
| Brand | DermaClear |
| Category | Topical Medications |
| Size/Volume | 15 g |
| Unit of Measure | g (grams) |
| Price (₱) | 650.00 |
| Discounted Price (₱) | *(leave blank)* |
| Stock Quantity | 0 |
| Low Stock Threshold | 15 |

**Description:**
A prescription-strength topical retinoid gel containing 0.1% Adapalene, used to treat comedonal and inflammatory acne by normalizing skin cell turnover and preventing clogged pores. Labeled "For Dermatologist Use Only" — dispensed under clinical guidance.

**Ingredients:**
Active: Adapalene 0.1%. Inactive: Carbomer 940, Edetate Disodium, Methylparaben, Poloxamer 182, Propylene Glycol, Purified Water, Sodium Hydroxide.

**Usage Instructions:**
Apply a pea-sized amount to the entire affected area once daily in the evening, after cleansing, on dry skin. Avoid the eye, lip, and mucous membrane areas. Sunscreen use is required the following morning.

**Warnings & Precautions:**
For external use only. Dispensed for use under dermatologist supervision. May cause initial purging, redness, or peeling in the first 2–4 weeks. Not recommended during pregnancy. Increases photosensitivity — daytime sunscreen is mandatory.

**Possible Side Effects:**
Dryness, peeling, redness, mild stinging, and temporary acne flare-up ("purging") during the adjustment period.

**Benefits / Pros:**
Clinically proven to reduce comedonal and inflammatory acne
Helps improve skin texture and post-acne marks over time
Once-daily use fits easily into a nighttime routine

**Drawbacks / Cons:**
Requires several weeks of consistent use before visible results
Can cause noticeable dryness and irritation initially
Strict sun protection required due to increased photosensitivity

---

## 2. SkinRestore Ceramide Barrier Repair Cream 50g

| Field | Value |
|---|---|
| Clinic | Cavite Skin & Wellness Clinic |
| Product Name | SkinRestore Ceramide Barrier Repair Cream |
| SKU | SKR-CER-050G |
| Brand | SkinRestore |
| Category | Moisturizers |
| Size/Volume | 50 g |
| Unit of Measure | g (grams) |
| Price (₱) | 780.00 |
| Discounted Price (₱) | 699.00 |
| Stock Quantity | 0 |
| Low Stock Threshold | 15 |

**Description:**
A restorative barrier cream formulated with ceramides and panthenol, designed to replenish lipids and soothe compromised skin. Positioned for dry and sensitive skin types, including post-procedure or reactive skin needing barrier support.

**Ingredients:**
Water, Glycerin, Ceramide NP, Ceramide AP, Panthenol, Cetearyl Alcohol, Squalane, Shea Butter, Sodium Hyaluronate, Allantoin, Carbomer, Phenoxyethanol, Xanthan Gum.

**Usage Instructions:**
Apply a generous layer to clean skin, morning and night, or as needed for barrier support. Suitable as the final step of a skincare routine, or immediately after in-clinic procedures as advised by the dermatologist.

**Warnings & Precautions:**
For external use only. Avoid contact with eyes. If irritation occurs, discontinue and consult your dermatologist. Suitable for use post-peel or post-procedure only when cleared by clinic staff.

**Possible Side Effects:**
Rare; formulated for sensitive and reactive skin, though individual ingredient sensitivities are possible.

**Benefits / Pros:**
Helps restore and reinforce a compromised skin barrier
Fragrance-free formulation suitable for reactive/post-procedure skin
Rich but non-greasy texture

**Drawbacks / Cons:**
Richer formula may feel heavy for oily skin types
50g size is modest for twice-daily, all-over use
Best paired with dermatologist guidance for post-procedure timing

---

## 3. RadiantDerm Eventone Brightening Cream 30g

| Field | Value |
|---|---|
| Clinic | Cavite Skin & Wellness Clinic |
| Product Name | RadiantDerm Eventone Brightening Cream |
| SKU | RDD-EVT-030G |
| Brand | RadiantDerm |
| Category | Topical Medications |
| Size/Volume | 30 g |
| Unit of Measure | g (grams) |
| Price (₱) | 850.00 |
| Discounted Price (₱) | *(leave blank)* |
| Stock Quantity | 0 |
| Low Stock Threshold | 15 |

**Description:**
A brightening cream formulated with Niacinamide and Alpha-Arbutin to target uneven skin tone, post-inflammatory hyperpigmentation, and melasma-prone areas, helping achieve a more even-looking complexion with regular use.

**Ingredients:**
Water, Niacinamide 5%, Alpha-Arbutin 2%, Glycerin, Butylene Glycol, Sodium Hyaluronate, Tranexamic Acid, Cetearyl Alcohol, Dimethicone, Tocopheryl Acetate, Phenoxyethanol, Disodium EDTA.

**Usage Instructions:**
Apply a thin layer to areas of concern once or twice daily, morning and/or night, after cleansing and toning. Daily sunscreen use is essential to prevent further pigmentation and support brightening results.

**Warnings & Precautions:**
For external use only. Avoid contact with eyes. Sun protection is required during use, as treated areas may be more sensitive to UV exposure. Discontinue if irritation develops.

**Possible Side Effects:**
Mild tingling or dryness upon initial use; rare irritation in sensitive individuals.

**Benefits / Pros:**
Targets uneven skin tone and post-acne dark marks
Combines niacinamide and alpha-arbutin for a multi-pathway brightening approach
Lightweight texture suitable for daily use under makeup

**Drawbacks / Cons:**
Visible results typically take 4–8 weeks of consistent use
Requires strict daily sunscreen use to be effective and safe
Not intended as a substitute for stronger prescription depigmenting agents

---

## 4. SunGuard Daily Defense Sunscreen SPF 50 PA+++ 50ml

| Field | Value |
|---|---|
| Clinic | Cavite Skin & Wellness Clinic |
| Product Name | SunGuard Daily Defense Sunscreen SPF 50 PA+++ |
| SKU | SNG-SPF50-050ML |
| Brand | SunGuard |
| Category | Sunscreen |
| Size/Volume | 50 ml |
| Unit of Measure | ml |
| Price (₱) | 690.00 |
| Discounted Price (₱) | *(leave blank)* |
| Stock Quantity | 0 |
| Low Stock Threshold | 15 |

**Description:**
A broad-spectrum daily sunscreen offering SPF 50 PA+++ protection against both UVA and UVB rays, formulated as a lightweight, non-greasy lotion suitable for daily use under makeup or alone.

**Ingredients:**
Water, Homosalate, Ethylhexyl Salicylate, Butyl Methoxydibenzoylmethane, Octocrylene, Glycerin, Dimethicone, Niacinamide, Tocopheryl Acetate, Carbomer, Phenoxyethanol, Disodium EDTA, Triethanolamine.

**Usage Instructions:**
Apply liberally to face and exposed skin as the last step of the morning skincare routine, at least 15 minutes before sun exposure. Reapply every 2 hours, or immediately after swimming, sweating, or toweling off.

**Warnings & Precautions:**
For external use only. Avoid contact with eyes. Discontinue use if a rash or irritation develops. Not a substitute for protective clothing or shade during prolonged sun exposure.

**Possible Side Effects:**
Rare; may include mild stinging around the eye area or breakouts in acne-prone users sensitive to certain chemical filters.

**Benefits / Pros:**
High SPF 50 PA+++ rating for strong daily UVA/UVB protection
Lightweight, non-greasy finish suitable for daily wear
Contains niacinamide for added skin-soothing benefit

**Drawbacks / Cons:**
Chemical filter formula may not suit users who prefer mineral sunscreens
Requires frequent reapplication to maintain stated protection
50ml size requires restocking with regular daily use

---

## 5. ClearDerm Acne Spot Treatment Gel (Benzoyl Peroxide 2.5%) 15g

| Field | Value |
|---|---|
| Clinic | Cavite Skin & Wellness Clinic |
| Product Name | ClearDerm Acne Spot Treatment Gel |
| SKU | CLD-BPO25-015G |
| Brand | ClearDerm |
| Category | Topical Medications |
| Size/Volume | 15 g |
| Unit of Measure | g (grams) |
| Price (₱) | 320.00 |
| Discounted Price (₱) | *(leave blank)* |
| Stock Quantity | 0 |
| Low Stock Threshold | 15 |

**Description:**
A fast-acting, targeted spot treatment gel with 2.5% Benzoyl Peroxide, formulated to reduce active acne blemishes with lower irritation potential than higher-strength formulations, ideal for localized breakout treatment.

**Ingredients:**
Active: Benzoyl Peroxide 2.5%. Inactive: Water, Glycerin, Carbomer, Propylene Glycol, Disodium EDTA, Sodium Hydroxide, Phenoxyethanol.

**Usage Instructions:**
Apply a small amount directly onto individual blemishes using a clean fingertip or cotton swab, once or twice daily, after cleansing. Avoid applying to broken or irritated skin.

**Warnings & Precautions:**
For external use only. Avoid contact with eyes, lips, and mucous membranes. May bleach hair and colored fabrics on contact. Discontinue use if excessive dryness or irritation occurs.

**Possible Side Effects:**
Localized dryness, peeling, or redness at the application site, especially with early or frequent use.

**Benefits / Pros:**
Fast-acting for targeted, localized acne spots
Lower 2.5% concentration reduces risk of excess irritation compared to 5–10% formulas
Compact 15g size ideal for spot-treatment use

**Drawbacks / Cons:**
Not intended for full-face application
Can still cause localized dryness or peeling with overuse
Bleaching risk with fabrics/hair on contact, same as other benzoyl peroxide products