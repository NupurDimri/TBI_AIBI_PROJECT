SELECT *FROM crime_scene_report WHERE type = 'murder'
AND city = 'SQL City'AND date = 20180115;   
 
SELECT *FROM person WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC LIMIT 1; 

SELECT *FROM person WHERE address_street_name = 'Franklin Ave'AND 
name LIKE 'Annabel%';

SELECT *FROM interview WHERE person_id IN
 (SELECT id FROM person WHERE address_street_name = 'Northwestern Dr' 
 ORDER BY address_number DESC LIMIT 1)OR person_id IN
  (SELECT id FROM person WHERE address_street_name = 'Franklin Ave'  AND name LIKE 'Annabel%');
  


SELECT *FROM get_fit_now_check_in WHERE membership_id LIKE '48Z%'AND check_in_date = 20180109;

SELECT *FROM get_fit_now_member WHERE id IN 
(SELECT membership_id FROM get_fit_now_check_in WHERE membership_id LIKE '48Z%' AND check_in_date = 20180109);


SELECT *FROM person p JOIN drivers_license d ON p.license_id = d.id WHERE p.id IN
 (SELECT person_id FROM get_fit_now_member  WHERE id IN
  (SELECT membership_id FROM get_fit_now_check_in WHERE membership_id LIKE '48Z%' AND check_in_date = 20180109 ));



SELECT *FROM facebook_event_checkin;

SELECT person.id, person.name, facebook_event_checkin.event_name, facebook_event_checkin.date
 FROM person JOIN facebook_event_checkin ON person.id = facebook_event_checkin.person_id;



SELECT p.name, f.event_name, f.date FROM person AS p
 JOIN facebook_event_checkin AS f ON p.id = f.person_id WHERE p.name = 'Jeremy Bowers';



SELECT * FROM interview WHERE
 person_id = ( SELECT id FROM person WHERE name = 'Jeremy Bowers');



SELECT p.name,d.height,d.hair_color,d.car_make,d.car_model FROM 
person p JOIN drivers_license d  ON p.license_id = d.id WHERE
 d.hair_color = 'red'AND d.height BETWEEN 65 AND 67 AND d.car_make = 'Tesla' AND d.car_model = 'Model S';


SELECT p.name, COUNT(*) AS concert_visits FROM person p JOIN facebook_event_checkin f ON p.id = f.person_id WHERE f.event_name = 'SQL Symphony Concert' AND f.date BETWEEN 20171201 AND 20171231 AND p.name IN ('Red Korb','Regina George','Miranda Priestly' )GROUP BY p.id, p.name HAVING COUNT(*) = 3;


INSERT INTO solution VALUES (1, 'Jeremy Bowers');

SELECT value FROM solution;