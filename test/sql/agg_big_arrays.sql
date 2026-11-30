-- ARRAY_PRODUCT

SELECT array_product(array_fill(13, ARRAY[134217727]));  -- переполнение numeric
SELECT array_product(array_fill(1, ARRAY[134217727])); -- Нормальное выполнение -- без переполнения numeric
SELECT array_product(array_fill(13, ARRAY[134217728])); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_SUM

SELECT array_sum(array_fill(13, ARRAY[134217727])); -- Нормальное выполнение
SELECT array_sum(array_fill(13, ARRAY[134217728])); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_AVG

SELECT array_avg(array_fill(13, ARRAY[134217727])); -- Нормальное выполнение
SELECT array_avg(array_fill(13, ARRAY[134217728])); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_MAX

SELECT array_max(array_fill(13, ARRAY[134217727])); -- Нормальное выполнение
SELECT array_max(array_fill(13, ARRAY[134217728])); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_MIN

SELECT array_min(array_fill(13, ARRAY[134217727])); -- Нормальное выполнение
SELECT array_min(array_fill(13, ARRAY[134217728])); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_COUNT

SELECT array_count(array_fill(13, ARRAY[134217727]), 13); -- Нормальное выполнение
SELECT array_count(array_fill(13, ARRAY[134217728]), 13); -- Переполнение. Обрабатывается PostgreSQL

SELECT array_count(array_fill(13, ARRAY[134217727]), 12); -- Нормальное выполнение
SELECT array_count(array_fill(13, ARRAY[134217728]), 12); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_COUNT_IF

SELECT array_count_if(array_fill(13, ARRAY[134217727]), 'x % 13 = 0'); -- Нормальное выполнение
SELECT array_count_if(array_fill(13, ARRAY[134217728]), 'x % 13 = 0'); -- Переполнение. Обрабатывается PostgreSQL

SELECT array_count_if(array_fill(13, ARRAY[134217727]), 'x % 12 = 0'); -- Нормальное выполнение
SELECT array_count_if(array_fill(13, ARRAY[134217728]), 'x % 12 = 0'); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_ALL

SELECT array_all(array_fill(13, ARRAY[134217727]), 'x % 13 = 0'); -- Нормальное выполнение
SELECT array_all(array_fill(13, ARRAY[134217728]), 'x % 13 = 0'); -- Переполнение. Обрабатывается PostgreSQL

SELECT array_all(array_fill(13, ARRAY[134217727]), 'x % 12 = 0'); -- Нормальное выполнение
SELECT array_all(array_fill(13, ARRAY[134217728]), 'x % 12 = 0'); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_ANY

SELECT array_any(array_fill(13, ARRAY[134217727]), 'x % 13 = 0'); -- Нормальное выполнение
SELECT array_any(array_fill(13, ARRAY[134217728]), 'x % 13 = 0'); -- Переполнение. Обрабатывается PostgreSQL

SELECT array_any(array_fill(13, ARRAY[134217727]), 'x % 12 = 0'); -- Нормальное выполнение
SELECT array_any(array_fill(13, ARRAY[134217728]), 'x % 12 = 0'); -- Переполнение. Обрабатывается PostgreSQL

-- ARRAY_NONE

SELECT array_none(array_fill(13, ARRAY[134217727]), 'x % 13 = 0'); -- Нормальное выполнение
SELECT array_none(array_fill(13, ARRAY[134217728]), 'x % 13 = 0'); -- Переполнение. Обрабатывается PostgreSQL

SELECT array_none(array_fill(13, ARRAY[134217727]), 'x % 12 = 0'); -- Нормальное выполнение
SELECT array_none(array_fill(13, ARRAY[134217728]), 'x % 12 = 0'); -- Переполнение. Обрабатывается PostgreSQL