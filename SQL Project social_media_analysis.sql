create database social_media_analysis;
use social_media_analysis;
select * from teen_mental_health_dataset;

rename table teen_mental_health_dataset to social_media;

select * from social_media;

# RENAME to column
alter table social_media
rename column ranges to age_range;

# Retrive Teenger data
select * from social_media
where age_range = "Teeneger";

# Retrive adult data
select * from social_media
where age_range = "adult";

select avg(sleep_hours) 
from social_media;

select avg(screen_time_before_sleep) 
from social_media;

select avg(academic_performance) 
from social_media;

select avg(physical_activity) 
from social_media;

select avg(strees_level) 
from social_media;

select avg(anxiety_level) 
from social_media;

# avg additiction_level by gender male pr female
select avg(addiction_level) 
from social_media;

#male
select gender,avg(addiction_level) 
from social_media
where gender="male"
group by gender;

#female
select gender,avg(addiction_level) 
from social_media
where gender="female"
group by gender;

# Avg Acadamic performance by gender
select gender,sum(academic_performance)
from social_media
group by gender;

# TEENEGER avg Daily social media hours 
select distinct age_range,avg(daily_social_media_hours)
from social_media
where age_range="Teeneger"
group by age_range ;

# Adult avg Daily social media hours 
select distinct age_range,avg(daily_social_media_hours)
from social_media
where age_range="adult"
group by age_range ;

# Retrive The Data which social media platform is use  daily many hours 
select platform_usage ,avg(daily_social_media_hours)
from social_media 
where platform_usage = "Instagram"
group by platform_usage;

select platform_usage ,avg(daily_social_media_hours)
from social_media 
where platform_usage = "Watsapp"
group by platform_usage;

select platform_usage ,avg(daily_social_media_hours)
from social_media 
where platform_usage = "Both"
group by platform_usage;

# Retrive avg stress level 
select distinct social_interaction_level ,age_range, avg(stress_level) as avg_stress_level
from social_media 
where social_interaction_level = "high"
group by social_interaction_level,age_range ;

# Giving message for users 
select daily_social_media_hours ,
case 
when daily_social_media_hours >= 8 Then "Dangerous"
when daily_social_media_hours > 6 then "Not good for Teengeer"
else " not good for Both "
end as Message
from social_media;

# Retrive the academic performance of instagram platform 
select platform_usage ,avg(academic_performance )
from social_media
where platform_usage = "Instagram";

# Retrive the academic performance of watsapp platform 
select platform_usage ,avg(academic_performance )
from social_media
where platform_usage = "watsapp";

# Retrive female addiction level 
select gender,avg(addiction_level) as female_addiction_level
from social_media
where gender= "female";

# Retrive male addiction level 
select gender,avg(addiction_level) as female_addiction_level
from social_media
where gender= "male";

#_________________________________________________________________________________________________________________________________________________________________#