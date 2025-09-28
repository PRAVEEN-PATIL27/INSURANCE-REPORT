# INSURANCE-REPORT
Insurance Data analysis using customer details like age, gender ,BMI, charges and their region 

This repository provides a detailed analysis of health insurance charges using SQL queries. The project aims to identify and understand the various factors that influence insurance costs, such as smoking habits, BMI, age, and geographical region. [cite_start]The analysis is based on data from an `insurance` table within the `insurance_db` database

Key Findings

Smokers vs. Non-Smokers: The average charges for smokers are significantly higher ($32,050.23) compared to non-smokers ($8,434.27).

BMI Categories: Charges increase with BMI. Individuals categorized as 
        **obese** have the highest average charges ($15,480) , followed by 
        **overweight** ($10,994) , 
        **normal** ($10,379), and 
        **underweight** ($8,852).
The minimum BMI in the dataset is 15.96, and the maximum is 53.13.

Impact of Smoking and Obesity: The combination of smoking and obesity leads to the highest average charges.Smokers who are obese have an average charge of $41,693, which is almost double the charges of smokers who are not obese ($21,369).

Regional Charges: The **southeast** region has the highest average charges for smokers at $34,845
                  The **northeast** has the lowest average charges for smokers at $29,674.

Age-Based Trends: Charges generally increase with age.For example, the average charge for the **10-19** age group is $8,407, while for the **60-69** age group, it rises to $21,248.

Top Charges: The top 10 highest charges in the dataset range from $48,885.10 to $63,770.40, with many of these individuals being smokers.

Queries and Results

The project includes several SQL queries to perform the analysis, such as:

AVGCHARGES by smoker: Calculates the average charges for smokers and non-smokers.
MINBMI and MAXBMI: Finds the minimum and maximum BMI values.
AVGCHARGES by region: Determines the average charges for each of the four regions.
AVGCHARGES` by age group: Groups ages into 10-year intervals and calculates average charges.
Highest paying region for smokers: Identifies which region has the highest average charges for smokers.
Smoking + obesity charges: Compares average charges for obese vs. not obese smokers.
Rank top 5 people: Ranks the top 5 individuals with the highest charges in each region.

For a complete overview of the queries and their results, you can refer to the `INSURANCEPROJECT.sql` and `INSURANCEANALYSIS.pdf` files in this repository.
