-- ARRAY_PRODUCT
SELECT array_product('{}'::int[]); -- 1

-- ARRAY_SUM
SELECT array_sum('{}'::int[]); -- 0

-- ARRAY_AVG
SELECT array_avg('{}'::int[]); -- NULL

-- ARRAY_MAX
SELECT array_max('{}'::int[]); -- NULL

-- ARRAY_MIN
SELECT array_min('{}'::int[]); -- NULL

-- ARRAY_COUNT
SELECT array_count('{}'::int[], 13); -- NULL

-- Всегда 0:

-- ARRAY_COUNT_IF
SELECT array_count_if('{}'::int[], 'x > 13');
SELECT array_count_if('{}'::int[], 'x < 13');
SELECT array_count_if('{}'::int[], 'x <= 13');
SELECT array_count_if('{}'::int[], 'x >= 13');
SELECT array_count_if('{}'::int[], 'x = 13');
SELECT array_count_if('{}'::int[], 'x != 13');
SELECT array_count_if('{}'::int[], 'x %13 = 0');
SELECT array_count_if('{}'::int[], 'x == 13');
SELECT array_count_if('{}'::int[], 'x % 13 == 0');
SELECT array_count_if('{}'::int[], '');

-- Всегда t:

-- ARRAY_ALL
SELECT array_all('{}'::int[], 'x > 13');
SELECT array_all('{}'::int[], 'x < 13');
SELECT array_all('{}'::int[], 'x <= 13');
SELECT array_all('{}'::int[], 'x >= 13');
SELECT array_all('{}'::int[], 'x = 13');
SELECT array_all('{}'::int[], 'x != 13');
SELECT array_all('{}'::int[], 'x %13 = 0');
SELECT array_all('{}'::int[], 'x == 13');
SELECT array_all('{}'::int[], 'x % 13 == 0');
SELECT array_all('{}'::int[], '');
-- Всегда f:

-- ARRAY_ANY
SELECT array_any('{}'::int[], 'x > 13');
SELECT array_any('{}'::int[], 'x < 13');
SELECT array_any('{}'::int[], 'x <= 13');
SELECT array_any('{}'::int[], 'x >= 13');
SELECT array_any('{}'::int[], 'x = 13');
SELECT array_any('{}'::int[], 'x != 13');
SELECT array_any('{}'::int[], 'x %13 = 0');
SELECT array_any('{}'::int[], 'x == 13');
SELECT array_any('{}'::int[], 'x % 13 == 0');
SELECT array_any('{}'::int[], '');
-- Всегда t:

-- ARRAY_NONE
SELECT array_none('{}'::int[], 'x > 13');
SELECT array_none('{}'::int[], 'x < 13');
SELECT array_none('{}'::int[], 'x <= 13');
SELECT array_none('{}'::int[], 'x >= 13');
SELECT array_none('{}'::int[], 'x = 13');
SELECT array_none('{}'::int[], 'x != 13');
SELECT array_none('{}'::int[], 'x %13 = 0');
SELECT array_none('{}'::int[], 'x == 13');
SELECT array_none('{}'::int[], 'x % 13 == 0');
SELECT array_none('{}'::int[], '');

-- Пустой массив + ошибка в предикате

SELECT array_count_if('{}'::int[], '% 3 = 0');
SELECT array_all('{}'::int[], '% 3 = 0');
SELECT array_none('{}'::int[], '% 3 = 0');
SELECT array_any('{}'::int[], '% 3 = 0');

SELECT array_count_if('{}'::int[], 'x % 0 = 0');
SELECT array_all('{}'::int[], 'x % 0 = 0');
SELECT array_none('{}'::int[], 'x % 0 = 0');
SELECT array_any('{}'::int[], 'x % 0 = 0');

SELECT array_count_if(ARRAY[NULL], 'x % 0 = 0');
SELECT array_all(ARRAY[NULL], 'x % 0 = 0');
SELECT array_none(ARRAY[NULL], 'x % 0 = 0');
SELECT array_any(ARRAY[NULL], 'x % 0 = 0');

SELECT array_count_if('{}'::int[], '0');
SELECT array_all('{}'::int[], '0');
SELECT array_none('{}'::int[], '0');
SELECT array_any('{}'::int[], '0');


SELECT array_count_if('{}'::int[], 'x % %');
SELECT array_all('{}'::int[], 'x % %');
SELECT array_none('{}'::int[], 'x % %');
SELECT array_any('{}'::int[], 'x % %');

SELECT array_count_if('{}'::int[], 'x % 3z');
SELECT array_all('{}'::int[], 'x % 3z');
SELECT array_none('{}'::int[], 'x % 3z');
SELECT array_any('{}'::int[], 'x % 3z');

SELECT array_count_if('{}'::int[], 'x % 3 = 3a');
SELECT array_all('{}'::int[], 'x % 3 = >');
SELECT array_none('{}'::int[], 'x % 3 = %');
SELECT array_any('{}'::int[], 'x % x = x');


SELECT array_count_if('{}'::int[], 'x % 3 = x');
SELECT array_all('{}'::int[], 'x % 3 = x');
SELECT array_none('{}'::int[], 'x % 3 = x');
SELECT array_any('{}'::int[], 'x % 3 = x');

SELECT array_count_if('{}'::int[], '3 % 3 = x');
SELECT array_all('{}'::int[], '3 % 3 = x');
SELECT array_none('{}'::int[], '3 % 3 = x');
SELECT array_any('{}'::int[], '3 % 3 = x');

SELECT array_count_if(ARRAY['>']::text[], 'x = >');
SELECT array_all(ARRAY['>']::text[], 'x = >');
SELECT array_none(ARRAY['>']::text[], 'x = >');
SELECT array_any(ARRAY['>']::text[], 'x = >');
