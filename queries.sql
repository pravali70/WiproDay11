-- Example: Find the last occurrence of 'a' in the string 'banana'
DECLARE @inputString NVARCHAR(100) = 'banana';
DECLARE @charToFind CHAR(1) = 'n';

SELECT LEN(@inputString) - CHARINDEX(@charToFind, REVERSE(@inputString)) + 1 AS LastOccurrencePosition;

-- Declare the variable BEFORE using it
DECLARE @charToFind CHAR(1) = 'a';

-- Sample table
CREATE TABLE SampleText (
    Id INT,
    TextValue NVARCHAR(100)
);



-- Sample data
INSERT INTO SampleText VALUES
(1, 'banana'),
(2, 'apple'),
(3, 'grape'),
(4, 'avocado'),
(5, 'pear');

-- Query to find last occurrence of character
SELECT 
    Id,
    TextValue,
    CASE 
        WHEN CHARINDEX(@charToFind, TextValue) > 0 
        THEN LEN(TextValue) - CHARINDEX(@charToFind, REVERSE(TextValue)) + 1
        ELSE 0  -- or NULL if you prefer
    END AS LastOccurrencePosition
FROM SampleText;


-- Split FirstName and LastName
DECLARE @FullName NVARCHAR(100) = 'Venkata Narayana';


SELECT
    LEFT(@FullName, CHARINDEX(' ', @FullName) - 1) AS FirstName,
    RIGHT(@FullName, LEN(@FullName) - CHARINDEX(' ', @FullName)) AS LastName;

	-------------------------------------------------------------------------

DECLARE @word NVARCHAR(100) = 'misissipi';
DECLARE @charToCount CHAR(1) = 'i';

SELECT LEN(@word) - LEN(REPLACE(@word, @charToCount, '')) AS CountOfI;

----------------------------------------------------------------------------

SELECT EOMONTH(GETDATE(), 1) AS LastDayOfNextMonth;
--------------------------------------------------------------------
SELECT DATEADD(DAY, 1, EOMONTH(GETDATE(), -2)) AS FirstDayOfPreviousMonth;

----------------------------------------------------------------------------

WITH DatesInMonth AS (
    SELECT 
        CAST(DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 1) AS DATE) AS DateValue
    UNION ALL
    SELECT DATEADD(DAY, 1, DateValue)
    FROM DatesInMonth
    WHERE MONTH(DateValue) = MONTH(GETDATE())
)
SELECT DateValue AS Friday
FROM DatesInMonth
WHERE DATENAME(WEEKDAY, DateValue) = 'Friday'
OPTION (MAXRECURSION 31);  -- limit to max 31 days to prevent infinite loop


