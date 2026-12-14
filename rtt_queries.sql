-- ============================================================================
-- NHS 18-WEEK RTT WAITING LIST — SQL BUSINESS INTELLIGENCE QUERIES
-- ============================================================================

-- Query 1: Count unique patients by pathway status ('Waiting' vs 'Completed')
SELECT 
    pathway_status,
    COUNT(DISTINCT patient_id) AS unique_patients
FROM rtt_waiting_list
GROUP BY pathway_status;

-- Query 2: List active 'Waiting' patients and flag 18-week RTT breaches
SELECT 
    patient_id,
    hospital_site,
    specialty,
    weeks_waited,
    CASE 
        WHEN weeks_waited > 18 THEN 'Breach'
        ELSE 'Within Target'
    END AS breach_status
FROM rtt_waiting_list
WHERE pathway_status = 'Waiting'
ORDER BY weeks_waited DESC;

-- Query 3: Count how many 18-week breaches (weeks_waited > 18) occurred in each specialty
SELECT 
    specialty,
    COUNT(DISTINCT patient_id) AS total_breaches
FROM rtt_waiting_list
WHERE pathway_status = 'Waiting'
  AND weeks_waited > 18
GROUP BY specialty
ORDER BY total_breaches DESC;

-- Query 4: Urgent priority patients waiting over 18 weeks (Immediate Escalation List)
SELECT 
    patient_id,
    hospital_site,
    specialty,
    weeks_waited
FROM rtt_waiting_list
WHERE pathway_status = 'Waiting'
  AND priority_level = 'Urgent'
  AND weeks_waited > 18
ORDER BY weeks_waited DESC;
