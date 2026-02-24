# Getting and Cleaning Data Project
# Author: Dean De Cock

# 1. Merges the training and the test sets to create one data set.
# 2. Extracts only the measurements on the mean and standard deviation for each measurement.
# 3. Uses descriptive activity names to name the activities in the data set
# 4. Appropriately labels the data set with descriptive variable names.
# 5. From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.

####################################################################################
#Get the library and raw files
####################################################################################

#load the library

library(dplyr)

#download the file and unzip it

url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
download.file(url,"dataFiles.zip")
unzip(zipfile = "dataFiles.zip")

####################################################################################
#convert the various text files into data tables
####################################################################################

#get labels
features <- read.table("UCI HAR Dataset/features.txt", col.names = c("n","functions"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

#get data
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features$functions)
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features$functions)
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")

# Combine the training and testing sets together into a single data frame
x_dat <- rbind(x_train, x_test)
y_dat <- rbind(y_train, y_test)
subject_dat <- rbind(subject_train, subject_test)
all_dat <- cbind(subject_dat, y_dat, x_dat)


# Select the means and standard deviations only from the data
tidy_dat <- all_dat %>% select(subject, code, contains("mean"), contains("std"))


####################################################################################
#tidy up the data
####################################################################################

#Recode 1-6 activity codes to actual descriptions

tidy_dat$code <- activities[tidy_dat$code, 2]

#Tidy the column names
#I choose not to do camelCase or snake_case, though I prefer them myself
#Change abbreviations to descriptive variable names

names(tidy_dat)[2] = "activity"
names(tidy_dat)<-gsub("^t", "time", names(tidy_dat))
names(tidy_dat)<-gsub("^f", "frequency", names(tidy_dat))
names(tidy_dat) <- gsub("\\.", "", names(tidy_dat))
names(tidy_dat) <- tolower(names(tidy_dat))
names(tidy_dat)<-gsub("acc", "accelerometer", names(tidy_dat))
names(tidy_dat)<-gsub("gyro", "gyroscope", names(tidy_dat))
names(tidy_dat)<-gsub("mag", "magnitude", names(tidy_dat))

####################################################################################
#create the final output file
####################################################################################

Output <- tidy_dat %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean))

write.table(Output, "tidyout.txt", row.name=FALSE)

