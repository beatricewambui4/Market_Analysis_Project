CREATE DATABASE Marketing_Performance_Analytics;
USE Marketing_Performance_Analytics;
SELECT* FROM Marketing_Performance_Analytics_Table;

#KPIS
#Average ROI
SELECT
ROUND(AVG(ROI),2) AS Average_ROI,
MAX(ROI) Lowest_ROI,
MIN(ROI) Highest_ROI
FROM marketing_performance_analytics_table;

#Total spend
SELECT
SUM(Acquisition_Cost) AS Total_Spend
FROM marketing_performance_analytics_table;

#Conversion Rate
SELECT
ROUND(AVG(Conversion_Rate)*100,2) Conversion_Rate
FROM marketing_performance_analytics_table;

#CTR Click-Through Rate
SELECT
SUM(Clicks)/SUM(Impressions)*100 AS CLICK_Through_Rate
FROM marketing_performance_analytics_table;

#CPC Cost Per Click
SELECT
ROUND(SUM(Acquisition_Cost)/SUM(Clicks),2) AS Cost_Per_Click
FROM marketing_performance_analytics_table;

#Estimated Conversions
SELECT
ROUND(SUM(Estimated_Conversion),2) AS Total_Estimated_Conversion
FROM marketing_performance_analytics_table;

#Total Clicks
SELECT
SUM(Clicks) AS Total_Clicks
FROM marketing_performance_analytics_table;

#Total Impressions
SELECT
SUM(Impressions) AS Total_Impressions
FROM marketing_performance_analytics_table;

#Engagement Score
SELECT
AVG(Engagement_Score) AS Average_Engagement_Score
FROM marketing_performance_analytics_table;

#
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Campaign_ID) AS Unique_Campaigns,
    MIN(Acquisition_Cost) AS Min_Acquisition_Cost,
    MAX(Acquisition_Cost) AS Max_Acquisition_Cost,
    AVG(Acquisition_Cost) AS Avg_Acquisition_Cost,
    SUM(Acquisition_Cost) AS Total_Acquisition_Cost
FROM marketing_performance_analytics_table;

SELECT
    Campaign_ID,
    Acquisition_Cost,
    Clicks,
    Impressions,
    Conversion_Rate,
    ROI
FROM marketing_performance_analytics_table
ORDER BY Campaign_ID
LIMIT 10;

#What was the average ROI?
SELECT
ROUND(AVG(ROI),2) AS Average_ROI
FROM marketing_performance_analytics_table;
#Which locations performed best?
SELECT
Location,
ROUND(SUM(ROI),2) AS Total_ROI,
ROUND(SUM(Conversion_Rate),2) AS Total_Conversion_Rate,
ROUND(SUM(Engagement_Score),2) AS Total_Engagement_Score,
ROUND(SUM(Acquisition_Cost),2) AS Total_Acquisition,
ROUND(SUM(Impressions),2) AS Total_Impressions,
ROUND(SUM(Clicks),2) AS Total_Clicks
FROM marketing_performance_analytics_table
GROUP BY Location;

#Which customer segments performed best?
SELECT
Customer_Segment,
ROUND(SUM(ROI),2) AS Total_ROI,
ROUND(SUM(Conversion_Rate),2) AS Total_Conversion_Rate,
ROUND(SUM(Engagement_Score),2) AS Total_Engagement_Score,
ROUND(SUM(Acquisition_Cost),2) AS Total_Acquisition,
ROUND(SUM(Impressions),2) AS Total_Impressions,
ROUND(SUM(Clicks),2) AS Total_Clicks
FROM marketing_performance_analytics_table
GROUP BY Customer_Segment;


#Which channels have the highest ROI?
SELECT
ROUND(SUM(ROI),2) AS Total_ROI,
ROUND(AVG(ROI),2) AS Average_ROI,
Channel_Used
FROM marketing_performance_analytics_table
GROUP BY Channel_Used
ORDER BY Total_ROI DESC;

#Which channel consume the most budget but produce below-average ROI?
SELECT 
Channel_Used,
ROUND(SUM(Acquisition_Cost),2) AS Total_Acquisition_Cost,
ROUND(AVG(Acquisition_Cost),2) AS Average_Aquisition_Cost,
ROUND(SUM(Estimated_Conversion),2) AS Total_Estimated_Conversion,
ROUND(AVG(Estimated_Conversion),2) AS Average_Estimated_Conversion
FROM marketing_performance_analytics_table
GROUP BY Channel_Used
ORDER BY  Total_Acquisition_Cost,Total_Estimated_Conversion DESC;

#Which campaigns consume the most budget but produce below-average ROI?
SELECT 
Campaign_Type,
ROUND(SUM(Acquisition_Cost),2) AS Total_Acquisition_Cost,
ROUND(AVG(Acquisition_Cost),2) AS Average_Aquisition_Cost,
ROUND(SUM(Estimated_Conversion),2) AS Total_Estimated_Conversion,
ROUND(AVG(Estimated_Conversion),2) AS Average_Estimated_Conversion
FROM marketing_performance_analytics_table
GROUP BY Campaign_Type
ORDER BY  Total_Acquisition_Cost,Total_Estimated_Conversion DESC;

#Which audiences have the highest ROI?
SELECT
Target_Audience,
ROUND(SUM(ROI),2) AS Return_On_Investment,
ROUND(AVG(ROI),2) AS Average_ROI,
ROUND(SUM(Acquisition_Cost),2) AS Total_Acquisition_Cost,
ROUND(AVG(Acquisition_Cost),2) AS Average_Acquisition_Cost,
ROUND(SUM(Estimated_Conversion),2) AS Total_Estimated_Conversion,
ROUND(AVG(Estimated_Conversion),2) AS Average_Estimated_Conversion
FROM  marketing_performance_analytics_table
GROUP BY  Target_Audience
ORDER BY Return_On_Investment DESC;

#Which channel + audience combinations perform best?
SELECT
Channel_Used,
Target_Audience,
ROUND(SUM(ROI),2) AS Return_On_Investment,
ROUND(AVG(ROI),2) AS Average_ROI,
ROUND(SUM(Acquisition_Cost),2) AS Total_Acquisition_Cost,
ROUND(AVG(Acquisition_Cost),2) AS Average_Acquisition_Cost,
ROUND(SUM(Estimated_Conversion),2) AS Total_Estimated_Conversion,
ROUND(AVG(Estimated_Conversion),2) AS Average_Estimated_Conversion
FROM marketing_performance_analytics_table
GROUP BY Channel_Used,Target_Audience
ORDER BY Return_On_Investment DESC;

#Which campaigns have high CPC but low ROI?
SELECT
Campaign_Type,
SUM(CPC) AS Total_CPC,
SUM(ROI) AS Total_ROI,
SUM(Engagement_Score) AS Total_Engagement_Score
FROM marketing_performance_analytics_table
GROUP BY Campaign_Type
ORDER BY Total_CPC,Total_ROI DESC;



















