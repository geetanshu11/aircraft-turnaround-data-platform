-- Count aircraft connection candidates by link status.
SELECT link_status,count(*) AS candidate_records FROM {{ ref('int_aircraft_connections') }} GROUP BY link_status
