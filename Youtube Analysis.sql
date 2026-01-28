-- =========================================================
-- PROJECT: YouTube Creator Growth & Efficiency Analysis (2023)
-- DATASET: Global YouTube Statistics 2023 (Kaggle)
-- TOOL: MySQL Workbench
-- =========================================================
--
-- OBJECTIVE:
-- The objective of this project is to analyze YouTube creator
-- growth and content efficiency using SQL. The analysis focuses
-- on understanding how subscriber size relates to content
-- performance.
--
-- DATA OVERVIEW:
-- The dataset contains channel-level information such as
-- subscribers, total views, upload count, category, country,
-- and channel creation year.
-- =========================================================


create database youtube_analysis;
use  youtube_analysis;
CREATE TABLE youtube_channels (
    channel_name VARCHAR(100),
    subscribers BIGINT,
    total_views BIGINT,
    uploads INT,
    category VARCHAR(50),
    country VARCHAR(50),
    created_year INT,
    highest_yearly_earnings DOUBLE,
    lowest_yearly_earnings DOUBLE
);
select * from youtube_channels;
select count(*) from youtube_channels;

 -- --------------------------------------------------------- 
-- top 10 youtube channels by subscribers
-- INSIGHT:
-- Identifies the most popular YouTube channels globally
-- based on subscriber count.
-- ---------------------------------------------------------

 select channel_name,subscribers   
from youtube_channels order by subscribers desc limit 10;


-- Views VS Uploads (average views per video) top 10 (Creator efficiency)

select channel_name,total_views,uploads ,round(total_views/uploads,2) as avg_views_per_video
from youtube_channels where uploads > 0 order by avg_views_per_video desc limit 10;


-- Country Insights(Which country have the most big creator?)
select country,count(*) as total_channel 
from youtube_channels group by country
order by total_channel desc limit 10;


-- Average subscribers by category
select category , round(avg(subscribers)) as avg_subscribers 
from youtube_channels group by category 
order by avg_subscribers desc;


-- Estimating average yearly earnings
select channel_name, round((lowest_yearly_earnings + highest_yearly_earnings)/2,2) as avg_yearly_earnings
from youtube_channels order by avg_yearly_earnings desc limit 10;

-- Creating Growth tiers
select channel_name, subscribers,
    case
	    when subscribers >= 100000000 then 'Superstar'
        when subscribers >= 50000000 then 'Established'
        when subscribers >= 20000000 then 'Growing'
        else 'Emerging'
    end as growth_tiers
from youtube_channels order by subscribers desc limit 20;


-- DISTRIBUTION OF GROWTH TIERS
-- How Many creators in each tier?
select
    case
	    when subscribers >= 100000000 then 'Superstar'
        when subscribers >= 50000000 then 'Established'
        when subscribers >= 20000000 then 'Growing'
        else 'Emerging'
    end as growth_tiers,
    count(*) as total_channel 
from youtube_channels 
group by growth_tiers
order by total_channel desc;


-- Are new channels growing faster?
-- Average subscribers by channel age
select
    case
        when created_year <= 2015 then 'Very Old'
        when created_year <= 2018 then 'Old'
        when created_year <= 2021 then 'Mid'
        else 'New'
	end as channel_age,
    round(avg(subscribers)) as avg_subscribers
from youtube_channels
group by channel_age
order by avg_subscribers desc;


-- most efficient creators are superstars or  not
select channel_name, total_views,uploads, round(total_views/uploads,2) as avg_views_per_video,
    case
		when subscribers >= 100000000 then 'Superstar'
        when subscribers >= 50000000 then 'Established'
        when subscribers >= 20000000 then 'Growing'
        else 'Emerging'
    end as growth_tiers
from youtube_channels
where uploads > 0
order by avg_views_per_video desc limit 20;


-- average efficency by growth tier
-- INSIGHT:
-- Shows that established and growing creators often have
-- higher average views per video than superstars, indicating
-- stronger per-video efficiency.
-- ---------------------------------------------------------
select
    case
		when subscribers >= 100000000 then 'Superstar'
        when subscribers >= 50000000 then 'Established'
        when subscribers >= 20000000 then 'Growing'
        else 'Emerging'
    end as growth_tiers,
    round(avg(total_views/uploads)) as avg_views_per_video
from youtube_channels
where uploads > 0
group by growth_tiers
order by avg_views_per_video desc limit 20;
        
 
-- ========================================================= 
-- KEY INSIGHTS:
-- - Superstar creators dominate total subscribers but often
--   have lower average views per video due to very high upload
--   volumes.
-- - Established and Growing creators tend to achieve higher
--   views per video, indicating stronger content efficiency.
-- - Subscriber count alone does not guarantee high per-video
--   performance.
--
-- CONCLUSION:
-- This analysis shows that mid-sized YouTube creators can be
-- more efficient on a per-video basis than the largest channels.
-- Content quality and audience engagement play a critical role
-- in creator performance.
--
-- =========================================================


