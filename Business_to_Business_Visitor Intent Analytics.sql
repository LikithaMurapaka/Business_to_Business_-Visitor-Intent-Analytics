CREATE DATABASE Visitor_Intent_Analysis;
USE Visitor_Intent_Analysis;

CREATE TABLE Recent_Visitors (

    VisitorID INT AUTO_INCREMENT PRIMARY KEY,

    DATE VARCHAR(30),

    LinkedInUrl VARCHAR(500),

    FirstName VARCHAR(100),
    LastName VARCHAR(100),

    Title VARCHAR(255),

    CompanyName VARCHAR(255),

    AllTimePageViews INT,

    WorkEmail VARCHAR(255),

    TwitterUrl VARCHAR(500),

    FacebookUrl VARCHAR(500),

    Website VARCHAR(500),

    Industry VARCHAR(150),

    EstimatedEmployeeCount INT,

    EstimateRevenue VARCHAR(100),

    City VARCHAR(100),

    State VARCHAR(100),

    Zipcode VARCHAR(20),

    LastSeenAt VARCHAR(100),

    FirstSeenAt VARCHAR(100),

    NewProfile VARCHAR(50),

    MostRecentReferrer VARCHAR(500),

    RecentPageCount INT,

    RecentPageUrls TEXT,

    Tags TEXT,

    FilterReasons TEXT
);

select * from Recent_Visitors;
#1. Which companies are showing the highest buying intent?
SELECT
    CompanyName,
    SUM(AllTimePageViews) AS TotalViews
FROM Recent_Visitors
GROUP BY CompanyName
ORDER BY TotalViews DESC
LIMIT 10;

#2. Which industries visit the website most?

SELECT
    Industry,
    COUNT(*) AS TotalVisitors
FROM Recent_Visitors
GROUP BY Industry
ORDER BY TotalVisitors DESC;

#3. Who are the highest-intent visitors?
SELECT
    FirstName,
    LastName,
    CompanyName,
    Title,
    AllTimePageViews
FROM Recent_Visitors
ORDER BY AllTimePageViews DESC
LIMIT 20;

#4. Which companies generated the most page views?
SELECT
    CompanyName,
    SUM(AllTimePageViews) AS TotalPageViews
FROM recent_Visitors
GROUP BY CompanyName
ORDER BY TotalPageViews DESC;

#5. Which cities generate the most website traffic?
SELECT
    City,
    COUNT(*) AS TotalVisitors
FROM recent_Visitors
GROUP BY City
ORDER BY TotalVisitors DESC;

#6. Which job titles visit the website most frequently?
SELECT
    Title,
    COUNT(*) AS TotalVisitors
FROM recent_Visitors
GROUP BY Title
ORDER BY TotalVisitors DESC;

#7. Which referral sources bring the most visitors?
SELECT
    MostRecentReferrer,
    COUNT(*) AS TotalVisitors
FROM recent_Visitors
GROUP BY MostRecentReferrer
ORDER BY TotalVisitors DESC;

#9. Which industries contain the largest companies?
SELECT
    Industry,
    AVG(EstimatedEmployeeCount) AS AvgEmployees
FROM recent_Visitors
GROUP BY Industry
ORDER BY AvgEmployees DESC;

#12. Which companies should the sales team contact first?
SELECT
    CompanyName,
    SUM(AllTimePageViews) AS IntentScore
FROM recent_Visitors
GROUP BY CompanyName
ORDER BY IntentScore DESC
LIMIT 20;

#14. Find new visitors vs returning visitors.
SELECT
    NewProfile,
    COUNT(*) AS TotalVisitors
FROM recent_Visitors
GROUP BY NewProfile;

#15. Generate Executive Lead Intelligence Report
SELECT
    FirstName,
    LastName,
    Title,
    CompanyName,
    Industry,
    City,
    State,
    WorkEmail,
    AllTimePageViews,
    RecentPageCount,
    MostRecentReferrer
FROM recent_Visitors
ORDER BY AllTimePageViews DESC;