-- dim_date: 1 row per day, October 2026
DROP TABLE IF EXISTS dw.dim_date CASCADE;

CREATE TABLE dw.dim_date (
    date_key    INT PRIMARY KEY,
    full_date   DATE UNIQUE,
    year        INT,
    month       INT,
    day_name    TEXT,
    is_weekend  BOOLEAN              -- TRUE / FALSE
);

INSERT INTO dw.dim_date
SELECT TO_CHAR(d, 'YYYYMMDD')::INT,
       d::DATE,
       EXTRACT(YEAR FROM d),
       EXTRACT(MONTH FROM d),          -- ดึงเดือน
       TO_CHAR(d, 'FMDay'),
       EXTRACT(ISODOW FROM d) IN (6, 7)   -- เสาร์กับอาทิตย์คือเลขอะไร
FROM generate_series(DATE '2026-10-01', DATE '2026-10-31', INTERVAL '1 day') AS d;   -- ถึงสิ้นเดือน

SELECT * FROM dw.dim_date ORDER BY date_key;
