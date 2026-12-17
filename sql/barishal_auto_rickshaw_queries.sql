-- How Registration Can Reduce Auto-Rickshaw Accidents in Barishal
-- SQL queries over the CSV datasets in /data (load each CSV as a table).
-- Each query states its question and the insight I found.

-- Q1. How many drivers had an accident recently? (the baseline)
-- Insight: 26.7% of surveyed drivers had at least one accident in the
-- previous month. That is the number registration has to bring down.
SELECT indicator, value_percent
FROM driver_survey_brac_bigd_2026
WHERE indicator LIKE '%accident%';

-- Q2. How big is the licence gap registration must close?
-- Insight: 95.6% had no licence or permit, 96.4% charge at informal
-- garages. Almost the whole sector is outside the system today.
SELECT indicator, value_percent
FROM driver_survey_brac_bigd_2026
WHERE indicator LIKE '%licence%' OR indicator LIKE '%garage%'
ORDER BY value_percent DESC;

-- Q3. Is the national safety burden getting better?
-- Insight: Battery three-wheelers caused about one-fifth of road deaths
-- in 2023, 2024 and Jan-Aug 2025. It is not improving on its own.
SELECT year, value AS share_of_road_deaths_percent
FROM safety_and_environment
WHERE indicator LIKE 'Share of road accident deaths%'
ORDER BY year;

-- Q4. What does registration cost in the first year?
-- Insight: Tk 13,000 for a 2-passenger and Tk 16,000 for a 4-passenger
-- vehicle (registration + renewal + fitness). Instalments matter.
SELECT vehicle_type,
       registration_fee_bdt + annual_renewal_bdt + fitness_certificate_bdt
           AS first_year_cost_bdt,
       max_speed_kmh, sensitive_area_speed_kmh
FROM registration_fees_2026;

-- Q5. Can a renting driver afford that cost?
-- Insight: In my estimated model a renting driver in the Barishal
-- lower-income scenario keeps about Tk 4,027/month, so a one-time
-- Tk 16,000 fee is roughly four months of net income.
SELECT scenario, monthly_income_bdt, net_monthly_bdt,
       ROUND(16000.0 / net_monthly_bdt, 1) AS months_of_net_income_for_fee
FROM driver_economics_scenarios
ORDER BY net_monthly_bdt;

-- Q6. How many vehicles might Barishal need to register?
-- Insight: National estimates span 3-8 million, so Barishal planning
-- scenarios (8,390-20,974) are only a starting range. Registration
-- itself will produce the first real count.
SELECT source_name, scope, estimate_mid_million
FROM fleet_estimates
ORDER BY estimate_mid_million;

-- Q7. Which safety step gives the most in my scenario model?
-- Insight: Speed enforcement and fitness carry the largest assumed
-- effects; coverage multiplies everything, so low coverage wastes
-- the other steps. Effect sizes are assumptions, labelled estimated.
SELECT intervention, low_scenario, mid_scenario, high_scenario, data_reliability
FROM registration_safety_model
ORDER BY mid_scenario DESC;

-- Q8. Which numbers are measured and which are my estimates?
-- Insight: Every dataset carries data_reliability so a reader can
-- separate survey/official figures from scenario assumptions.
SELECT 'registration_safety_model' AS dataset, data_reliability, COUNT(*) AS rows_count
FROM registration_safety_model
GROUP BY data_reliability;
