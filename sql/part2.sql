SET SESSION sql_mode = (SELECT REPLACE(@@sql_mode, 'ONLY_FULL_GROUP_BY', ''));

SELECT
    user_id,
    action_date,
    action_name,
    error_message,
    device
FROM checkout_actions
WHERE action_date BETWEEN '2022-07-01' AND '2023-01-31'
  AND action_name LIKE '%checkout%'
GROUP BY user_id
ORDER BY action_date;
