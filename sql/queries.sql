-- 1) Prescriptions by department
SELECT p.department,
       COUNT(pr.prescription_id) AS total_prescriptions
FROM prescriptions pr
JOIN providers p ON pr.provider_id = p.provider_id
GROUP BY p.department
ORDER BY total_prescriptions DESC;

-- 2) Average cost + out-of-pocket by department
SELECT p.department,
       ROUND(AVG(t.cost), 2) AS avg_cost,
       ROUND(AVG(t.cost - t.insurance_paid), 2) AS avg_out_of_pocket
FROM prescriptions pr
JOIN providers p ON pr.provider_id = p.provider_id
JOIN transactions t ON pr.prescription_id = t.prescription_id
GROUP BY p.department
ORDER BY avg_cost DESC;

-- 3) Data quality audit: prescriptions missing transactions
SELECT pr.prescription_id, pr.medication, pr.fill_date
FROM prescriptions pr
LEFT JOIN transactions t ON pr.prescription_id = t.prescription_id
WHERE t.transaction_id IS NULL;

-- 4) Patients with multiple prescriptions
SELECT pr.patient_id,
       COUNT(*) AS rx_count
FROM prescriptions pr
GROUP BY pr.patient_id
HAVING rx_count >= 2
ORDER BY rx_count DESC;

-- 5) Monthly spend summary
SELECT substr(pr.fill_date, 1, 7) AS month,
       ROUND(SUM(t.cost), 2) AS total_cost,
       ROUND(SUM(t.insurance_paid), 2) AS total_insurance_paid,
       ROUND(SUM(t.cost - t.insurance_paid), 2) AS total_out_of_pocket
FROM prescriptions pr
JOIN transactions t ON pr.prescription_id = t.prescription_id
GROUP BY month
ORDER BY month;
