-- IF min_trust_score IS NULL THEN min_trust_score = 80  // giá trị mặc định 
-- ELSE IF min_trust_score < 0 THEN min_trust_score = 0  // không cho âm 
-- SQL :

SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;

