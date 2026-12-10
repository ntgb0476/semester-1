-- W1
SELECT
  members.membership,
  COUNT(*) AS "Number OF trips ",SUM(cost)
FROM
 trips
JOIN members
  ON members.member_id = trips.member_id
GROUP BY
  membership
ORDER BY
  COUNT(*) DESC;
-- W2
SELECT
  first_name,
  last_name,
  COUNT(*)
FROM
  members
JOIN trips
  ON trips.member_id = members.member_id
GROUP BY
  trips.member_id
HAVING
  COUNT(*) > 10
ORDER BY
  COUNT(*) DESC,
  last_name;
-- W3
SELECT
  trip_id,
  last_name,
  stations.name,
  duration_mins
FROM
  trips
JOIN members
  ON members.member_id = trips.member_id
JOIN stations
  ON trips.start_station = stations.station_id
WHERE
  duration_mins > 60
ORDER BY
  duration_mins DESC;
-- W4
SELECT
  stations.name,
  COUNT(*)
FROM
  trips
JOIN stations
  ON stations.station_id = trips.start_station
WHERE
  start_time LIKE '2026-11-%'
GROUP BY
  trips.start_station
HAVING
  COUNT(*) > 5
ORDER BY
  COUNT(*) DESC,
  stations.name;
-- W5
SELECT
  last_name,
  round(
    SUM(cost),
    2
  )
FROM
  trips
JOIN members
  ON members.member_id = trips.member_id
JOIN bikes
  ON trips.bike_id = bikes.bike_id
WHERE
  bikes.bike_type = 'electric'
GROUP BY
  members.member_id
HAVING
  SUM(cost) > 50
ORDER BY
  SUM(cost) DESC;
