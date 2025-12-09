getwd()
setwd("C:/Users/uncanny/Desktop/R_Personalwork/Practisenn/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset")

## Arranging the Rows and columns in both the datasets

x_train <- read.table("./train/X_train.txt")
y_train <- read.table("./train/y_train.txt")
subject_train <- read.table("./train/subject_train.txt")

y_test <- read.table("./test/y_test.txt")
subject_test <- read.table("./test/subject_test.txt")
x_test <- read.table("./test/X_test.txt")

activity_label <- read.table(activity_labels.txt)

features <- read.table("features.txt")

## Question 1 
x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
subject_all <- rbind(subject_train, subject_test)
colnames(x_all) <- features$V2
colnames(y_all) <- "Activity"
colnames(subject_all) <- "Subject"
data_all <- cbind(x_all, y_all, subject_all)

### Question 2 - Here we are finding out the mean and std from the features dataset 
### that at which column it is and storing the column position in mean_std_index, then we are extracting that 
### using those positions, we extract the actual columns from x_all that correspond to mean and std and 
### storing the value in x_mean_std, then changing the column names of 
### x_mean_std, according to the features$v2 column wherever the std and mean is. 

mean_std_index <- grep("mean\\(\\) | std\\(\\)", features$V2)
x_mean_std <- x_all[, mean_std_index]
colnames(x_mean_std) <- features$V2[mean_std_index]

### Question3 
data_subset$Activity <- factor(data_subset$Activity,
                               levels = activity_labels$V1,
                               labels = activity_labels$V2)


## Question 4

names(data_subset) <- gsub("^t", "Time", names(data_subset))
names(data_subset) <- gsub("^f", "Frequency", names(data_subset))
names(data_subset) <- gsub("Acc", "Accelerometer", names(data_subset))
names(data_subset) <- gsub("Gyro", "Gyroscope", names(data_subset))
names(data_subset) <- gsub("Mag", "Magnitude", names(data_subset))
names(data_subset) <- gsub("BodyBody", "Body", names(data_subset))

## Question 5

library(dplyr)

tidy <- data_subset %>%
  group_by(Subject, Activity) %>%
  summarise_all(mean)

write.table(tidy, "tidy_dataset.txt", row.names = FALSE)

