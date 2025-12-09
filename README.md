This project  is "Getting and Cleaning Data” course assignment.
The goal is to take the raw dataset, clean it, and create a tidy dataset that will solve certain questions related to the dataset. 

Question 1 - Question 1 wants me to merge the training and test datasets
So the Script written for the first question loads the subject IDs, activity IDs, feature measurements. Then it combines the training and test sets row-wise to form one complete dataset.

Question 2- Extracted mean() and std(). extracted only the columns containing mean() or std() are selected.

Question 3 - The numbers (1-6) has been replaced with characters so that human can read and understand. 
WALKING
WALKING_UPSTAIRS
WALKING_DOWNSTAIRS
SITTING
STANDING
LAYING

Question 4 - Labels the dataset with variable names -  The feature names (from features.txt) are applied to the selected mean/std columns so each column has a clear and meaningful name.

Question 5 - With the help of Using dplyr, the script groups the data by- Subject and Activity - Then calculates the average of each for every combination of subject and activity.
This makes the final tidy dataset. 
The tidy dataset is written as: tidy_dataset.txt
using: write.table(tidy, "tidy_dataset.txt", row.names = FALSE)
