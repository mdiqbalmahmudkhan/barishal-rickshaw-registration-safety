![How Registration Can Reduce Auto-Rickshaw Accidents in Barishal](assets/banner.png)

# How Registration Can Reduce Auto-Rickshaw Accidents in Barishal

### Registration, fitness checks, driver ID, speed control and safer routes

[LinkedIn — Md. Iqbal Mahmud Khan](https://www.linkedin.com/in/md-iqbal-mahmud-khan-586b5a275/) · [GitHub — mdiqbalmahmudkhan](https://github.com/mdiqbalmahmudkhan)

---

I live in Barishal, and like everyone here I use easybikes almost every day. They are cheap and they are everywhere. But I kept asking myself a simple question: if almost no driver has a licence, and nobody checks the brakes, why are we surprised by accidents?

In June–July 2026, BRAC and BIGD surveyed 450 battery-rickshaw drivers in Dhaka and Barishal (150 of them in Barishal). **95.6% had no licence or permit. 26.7% had at least one accident in the previous month.** Nationally, battery three-wheelers were involved in about **21% of road deaths in 2024** (CPD, citing BRTA).

In October 2026 the government issued the E-Rickshaw Movement Rules: registration, fitness check, QR plate, a 25 km/h speed cap, fixed routes and licensed charging. This project looks at how that registration system can actually reduce accidents in Barishal — step by step, with the numbers I could find, and with my assumptions written clearly where I had to estimate.

---

## Dashboard Walkthrough

### 1. The accident problem is also a registration problem

![The accident problem in Barishal](assets/dashboard_1_accident_problem.png)

*Key insight: when 95.6% of drivers have no licence and 96.4% charge at informal garages, the city cannot check vehicles, drivers or batteries. Registration is the first safety tool, not just paperwork.*

### 2. How registration reduces accidents, step by step

![How registration reduces accidents step by step](assets/dashboard_2_registration_to_safety.png)

*Key insight: each step removes one risk — fitness removes unsafe vehicles, driver ID removes anonymous driving, the QR plate makes owners traceable, and the speed cap makes crashes less severe. First-year cost is Tk 13,000 (2-passenger) to Tk 16,000 (4-passenger).*

### 3. A practical Barishal model

![A practical Barishal registration model](assets/dashboard_3_barishal_model.png)

*Key insight: in my mid scenario (80% registration coverage, small effect from each safety step), accident-involved drivers fall from 267 to about 200 per 1,000 per month. This is an estimated scenario, not a promise — the Excel model lets you change every assumption.*

---

## Why I Chose This Topic

Barishal City Corporation had **419,484 people in 58.05 km²** at the BBS Census 2022, about 7,226 people per km². Short trips dominate here, and easybikes fill the gap left by limited formal public transport. Banning them would hurt poor drivers and passengers; the survey found **62.9% of drivers cannot support their family for even one week without earnings**. So the real question is not "ban or allow". It is: how do we register them in a way that makes the road safer and still lets drivers earn?

## The Core Question

> How can rickshaw registration — fitness, driver ID and training, QR plate, speed limit and route control — reduce auto-rickshaw accidents in Barishal?

## Key Findings

| Finding | Number | Source |
|---------|--------|--------|
| Drivers with no licence or permit | 95.6% | BRAC-BIGD survey 2026 (n=450, Barishal n=150) |
| Drivers with an accident in the previous month | 26.7% | BRAC-BIGD survey 2026 |
| Battery three-wheelers' share of road deaths, 2024 | 21.01% | CPD citing BRTA |
| Drivers renting their vehicle | 78.2% | BRAC-BIGD survey 2026 |
| Average rent | Tk 10,323/month (38.6% of income) | BRAC-BIGD survey 2026 |
| Charging at informal garages | 96.4% | BRAC-BIGD survey 2026 |
| Registration fee | Tk 8,000 / Tk 10,000 | 2026 E-Rickshaw Rules |
| Annual renewal + fitness | Tk 4,000–5,000 + Tk 1,000 | 2026 E-Rickshaw Rules |
| Speed cap | 25 km/h, 15 near schools/hospitals | 2026 E-Rickshaw Rules |
| Barishal vehicles to register (scenario) | about 8,390–20,974 | My calculation, estimated |
| Mid-scenario accident reduction | 267 → about 200 per 1,000/month | My model, estimated |

## How Registration Reduces Accidents

1. **Register the vehicle and owner.** First, the city finally knows how many vehicles are on the road. Today national estimates range from 3 to 8 million — nobody actually knows. You cannot manage what you have not counted.
2. **Fitness check before the plate.** Brakes, lights and tyres are checked against the BUET standard. A vehicle that fails gets a repair window instead of carrying passengers with weak brakes.
3. **Driver ID and short training.** A named, trained driver behaves differently from an anonymous one. Training can be short, practical and in Bangla: speed, overtaking, passenger safety, battery care.
4. **QR plate and zone route.** Police or city staff can scan and verify the vehicle in seconds. After a crash, the owner and driver are traceable. Zone routes keep slow rickshaws off highways and main bus routes, where speed difference causes the worst crashes.
5. **Speed cap enforcement.** 25 km/h in the city and 15 km/h near schools and hospitals. Lower speed means more reaction time and less severe injuries.
6. **Licensed charging.** 96.4% of surveyed drivers charge at garages. Licensing those garages, with battery-condition checks, reduces fire and electric risks and slowly fixes the lead-battery problem.

## My Suggested Order for Barishal City Corporation

1. Count first: ward-wise registration camps, fee in instalments so poor drivers are not pushed out.
2. Fitness check and QR plate on the same day; failed vehicles get time to repair, not an instant ban.
3. Driver ID with short safety training, linked to the vehicle they drive.
4. Paint and sign the rickshaw routes; keep highways and bus routes clear.
5. Licence the charging garages and check battery condition at renewal.
6. Publish monthly numbers: registered vehicles, fitness failures, accidents. Then we will know if registration is working.

## Project Structure

### Part 1 — The Accident Problem
- **Question:** How unsafe is the current unregistered system?
- **What I analyzed:** BRAC-BIGD survey indicators and CPD/BRTA road-death shares 2023–2025.
- **What the data showed:** Near-total informality (95.6% no licence), one in four drivers in an accident within a month, and about one-fifth of national road deaths.
- **Dataset:** `data/03_driver_survey_brac_bigd_2026.csv`, `data/05_safety_and_environment.csv`

### Part 2 — Registration to Safety
- **Question:** Which part of registration removes which accident risk?
- **What I analyzed:** The 2026 rules (fees, fitness, QR plate, speed, routes, charging) against each risk in Part 1.
- **What the data showed:** Every rule maps to a real risk; the weak point is cost for renting drivers, so instalments and repair windows matter.
- **Dataset:** `data/06_policy_timeline.csv`, `data/07_registration_fees_2026.csv`, `data/08_registration_safety_model.csv`

### Part 3 — Barishal Scenarios
- **Question:** How big is the registration task in Barishal, and what could change?
- **What I analyzed:** Census population, fleet scenarios (20/35/50 vehicles per 1,000 residents) and an accident-reduction model with editable assumptions.
- **What the data showed:** Roughly 8,390–20,974 vehicles to register; mid scenario cuts accident-involved drivers from 267 to about 200 per 1,000 per month (estimated).
- **Dataset:** `data/01_barishal_city_profile.csv`, `data/02_fleet_estimates.csv`, `data/04_driver_economics_scenarios.csv`

## Datasets

| File | Contents | Reliability |
|------|----------|-------------|
| `data/01_barishal_city_profile.csv` | Census population, area, density | Actual |
| `data/02_fleet_estimates.csv` | National estimates + Barishal scenarios | Estimated |
| `data/03_driver_survey_brac_bigd_2026.csv` | Survey indicators, n=450 | Actual (survey) |
| `data/04_driver_economics_scenarios.csv` | Driver income/cost scenarios | Estimated |
| `data/05_safety_and_environment.csv` | Road deaths, lead battery, electricity | Actual/Estimated per row |
| `data/06_policy_timeline.csv` | Bans, court orders, 2026 rules | Actual |
| `data/07_registration_fees_2026.csv` | Fees, validity, speed caps | Actual |
| `data/08_registration_safety_model.csv` | Registration-to-safety assumptions | Estimated (baseline actual) |

Every dataset has `data_reliability`, `source`, `source_url` and `access_date` columns.

## Tools Used

| Tool | Purpose |
|------|---------|
| Advanced Excel | Dashboard workbook and accident-reduction model with editable assumptions |
| SQL | Safety and registration questions over the datasets |
| Power BI | Dashboard design (KPI cards and insight panels) |
| SPSS | Survey indicator analysis and ranking |

## SQL Queries

Eight queries are in [`sql/barishal_auto_rickshaw_queries.sql`](sql/barishal_auto_rickshaw_queries.sql), each with its question and insight: accident rate baseline, licence gap, road-death trend, first-year registration cost, cost burden for renting drivers, fleet uncertainty, scenario comparison, and a data-reliability audit.

## PDF Reports

| Report | Contents |
|--------|----------|
| [`reports/Part_1_Registration_and_Accident_Safety.pdf`](reports/Part_1_Registration_and_Accident_Safety.pdf) | The problem, how registration helps, Barishal plan |
| [`reports/Part_2_SQL_and_Scenario_Model.pdf`](reports/Part_2_SQL_and_Scenario_Model.pdf) | SQL questions, scenario model, recommendations |

## Excel Workbook

[`barishal-auto-rickshaw-analysis.xlsx`](barishal-auto-rickshaw-analysis.xlsx) — Cover, Dashboard, an Accident_Model sheet with yellow assumption cells (change coverage and effect sizes; results update by formula), data sheets for every CSV, and Sources_Methods. Recalculation checked: 0 formula errors.

## Data Sources

All sources accessed 17 December 2026.

1. Bangladesh Bureau of Statistics, Population and Housing Census 2022 (Barishal City Corporation, via CityPopulation) — http://citypopulation.de/en/bangladesh/barisal/admin/0650__barishal/
2. BRAC & BRAC Institute of Governance and Development (BIGD), battery-rickshaw driver survey, Jun–Jul 2026 — https://www.brac.net/stay-informed/news/brac-bigd-study-calls-for-livelihoods-and-safety-considerations-in-managing-battery-powered-rickshaw-sector/
3. The Daily Star, *96% e-rickshaw drivers lack licences, permits*, 25 Nov 2026 — https://www.thedailystar.net/news/bangladesh/news/96-e-rickshaw-drivers-lack-licences-permits-4332551
4. Prothom Alo, driver income and rent report — https://en.prothomalo.com/bangladesh/8za4d69h1q
5. The Daily Star, *Battery-powered rickshaw registration now mandatory in city corporations*, 29 Oct 2026 — https://www.thedailystar.net/news/transport/news/battery-powered-rickshaw-registration-now-mandatory-city-corporations-highways-major-bus-routes-4310816
6. Dhaka Tribune, fleet estimates report — https://www.dhakatribune.com/bangladesh/dhaka/418699/battery-rickshaws-can-the-govt-finally-keep-them
7. Centre for Policy Dialogue (CPD), electric three-wheeler study, Dec 2025, via Financial Express — https://thefinancialexpress.com.bd/trade/unregulated-electric-3-wheelers-pose-growing-road-safety-risk-speakers
8. UNCTAD & Pure Earth Bangladesh, Apr 2024 — https://unctad.org/system/files/non-official-document/ditc-ted-05042024-SMEP-India-press.pdf

## Data Reliability Note

Actual rows are census counts, survey percentages, official fees/rules or reported official statistics. Estimated rows are published estimates, my scenarios or model assumptions, and they say so in the data. Bangladesh-level figures are labelled Bangladesh; I have not presented them as Barishal measurements. There is still no official Barishal fleet count or Barishal accident series published, which is exactly why registration data matters. The accident-reduction effect sizes are assumptions for planning, not measured results.

## How to Use

1. Open the Excel workbook, read the Dashboard, then change the yellow cells in Accident_Model.
2. Load the CSV files into a SQL database and run the queries.
3. Read Part 1 PDF for the story and Part 2 for the model.
4. When Barishal City Corporation publishes registration and accident counts, replace my scenarios with those numbers.

## License

Shared for education and portfolio purposes. Source data belongs to its original publishers (BBS, BRAC-BIGD, CPD, UNCTAD and the news outlets above); please cite them when reusing figures.

## Author

**Md. Iqbal Mahmud Khan**
Data Analyst | SQL • Power BI • SPSS • Advanced Excel
B.Sc. Statistics, Govt. BM College

LinkedIn: [linkedin.com/in/md-iqbal-mahmud-khan-586b5a275](https://www.linkedin.com/in/md-iqbal-mahmud-khan-586b5a275/) | GitHub: [github.com/mdiqbalmahmudkhan](https://github.com/mdiqbalmahmudkhan) | Location: Barishal, Bangladesh

---

*Registration will not fix everything. But a city cannot make a vehicle safe if it does not even know the vehicle exists.*
