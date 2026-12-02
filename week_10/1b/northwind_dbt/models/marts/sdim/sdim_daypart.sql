SELECT * FROM (
    VALUES
        (1, 'night'),
        (2, 'morning'),
        (3, 'afternoon'),
        (4, 'evening')
) AS t(id, part_of_day)