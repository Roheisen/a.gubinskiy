-- Genres applicable to games.
SELECT genre_id, name
FROM genre
WHERE applies_to IN ('game','both')
ORDER BY name;

-- Three medium queries (ordinary joins and grouping)
