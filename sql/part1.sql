WITH total_carts_created AS
(
    SELECT *
    FROM checkout_carts
),
total_checkout_attempts AS
(
    SELECT tc.user_id, a.action_name, a.action_date
    FROM total_carts_created AS tc
    LEFT JOIN checkout_actions AS a ON a.user_id = tc.user_id
    WHERE a.action_name LIKE '%checkout%'
      AND a.action_date BETWEEN '2022-07-01' AND '2023-01-31'
),
total_successful_attempts AS
(
    SELECT a.user_id, a.action_name, a.action_date
    FROM total_checkout_attempts AS a
    WHERE a.action_name LIKE '%success%'
    GROUP BY a.user_id
),
count_total_carts AS
(
    SELECT action_date, COUNT(*) AS count_total_carts
    FROM total_carts_created
    GROUP BY action_date
),
count_total_checkout_attempts AS
(
    SELECT action_date, COUNT(*) AS count_total_checkout_attempts
    FROM total_checkout_attempts
    GROUP BY action_date
),
count_successful_checkout_attempts AS
(
    SELECT action_date, COUNT(*) AS count_successful_checkout_attempts
    FROM total_successful_attempts
    GROUP BY action_date
)
SELECT
    c.action_date,
    c.count_total_carts,
    IFNULL(a.count_total_checkout_attempts, 0) AS count_total_checkout_attempts,
    IFNULL(s.count_successful_checkout_attempts, 0) AS count_successful_checkout_attempts
FROM count_total_carts c
LEFT JOIN count_total_checkout_attempts a ON a.action_date = c.action_date
LEFT JOIN count_successful_checkout_attempts s ON s.action_date = a.action_date
WHERE c.action_date BETWEEN '2022-07-01' AND '2023-01-31'
ORDER BY c.action_date;