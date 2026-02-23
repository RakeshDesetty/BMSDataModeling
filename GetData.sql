-- ============================================================
-- GetData.sql – Query all shows for a given theatre on a date
-- ============================================================
-- Usage: Replace the theatre_id and date values to fetch
--        shows for any theatre on any date.
-- ============================================================

SELECT
    t.name       AS theatre_name,
    s.screen_name,
    m.title      AS movie_title,
    m.language,
    ms.show_date,
    ms.start_time,
    ms.end_time
FROM theatre t
JOIN screen s      ON t.theatre_id = s.theatre_id
JOIN movie_show ms ON s.screen_id  = ms.screen_id
JOIN movie m       ON ms.movie_id  = m.movie_id
WHERE t.theatre_id = 1                -- ← change to desired theatre_id
  AND ms.show_date = '2026-02-25'     -- ← change to desired date (YYYY-MM-DD)
ORDER BY ms.start_time ASC, s.screen_name ASC;
