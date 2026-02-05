# Social Media Analysis
This  social media analysis provides a comprehensive analysis of the social media data of a company to discover engagement ratio,user segregation and RFM analysis.

## **Table of contents**
- [Dashboard Preview](#dashboard-preview)
- [Problem objectives](#problem-objectives)
- [Dataset](#dataset)
- [Tools & Technologies](#tools--technologies)
- [Methodology](#methology)
- [key findings](#key-findings)
- [Recommendation](#recommendations)
- [Contributions](#contributions)
- [License](#license)

## Dashboard Preview
![Dashboard](outputs/Social%20media.png)

To interact with the Dashboard in tableau public click :[here](https://github.com/Danirex001/SOCIAL-MEDIA-ANALYSIS-)

## Problem objectives 
Social media posts analysis of different individuals.
key questions (first 4  answered with Python, then the rest by PostgreSQL).

1. what is the best time to post ,espercially day of the week.
2. How will you grade the engagement of different users . what can you say the top engagement users are doing well more than others.
3. Do a year-to-year analysis of the posts by engagement and
check users who are getting more engagement than the average yearly engagement in the best engagement year.
4. Segregrate the users based on elbow method of the k-means machine learning

Postgresql:
5.Trend slope 
6.rolling averages 
7.volatility

## Dataset 
- Source : Social media data from kaggle
-Rows : 
        likes,
        shares,
        comments and 7 other columns.

## Tools & Technologies
    Python(pandas,numpy,matplolib,seaborn,scikit-learn)
    SQL (PostgreSQL)
    Tableau
    Git & Github 

## Methology 
1. Data cleaning and preprocessing in Python 
2. Handling missing values and inconsistent format 
3. Feature engineering
4. Data analysis :
The first 4 key questions were answered with Python while the rest was answered with SQL(PostgreSQL), then a dashboard was created for summary ![Dashboard](outputs/Social%20media.png).
5. k-means clustering machine learning. 
6. Aggregations and customer analysis 

## Key findings 
The top engagement day of the week is friday.
The top users engagement is fostered by controversial posts or ragabaits,or engagement farming posts , It seems to be working.
Our top year by engagement was 2022 but the biggest percentage jump was from 2020 to 2021, this was mainly driven by the covid 19 sit-at-home.
Users in our best engagement year are different from the overal best users by engagement .

## Recommendations 
We need to encourage users to post more relatable and spontaneous contents about their work on mondays or their daily jobs while also putting out contents of themselves grooving and relaxing.
Controversial posts open up different spaces to intellectual discuss and new ways of thinking so we have to encourage that aspect and promote spaces or groups on intellectual discuss.
We must find new ways to encourage users to post contents that keep other individuals glued to the app. For example contents like dance videos and sports, and also reduce some restrictions on explicit contents.

## Contributions 
Contributions are welcome.Please open an issue or submit a pull request for improvements or suggestions.

## License 
This project is licensed under the MIT License.