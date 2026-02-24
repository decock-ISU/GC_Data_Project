# Peer Graded Assignment: Getting and Cleaning Data
### Author: Dean De Cock

This repository contains all the files necessary to complete the final project for the Getting and Cleaning Data course on Coursera (a component of the Johns Hopkins Data Science Specialization)

## Data Set

[UCI: Human Activity REcognition Using Smartphones](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones)

## Files
* `Codebook.md` a code book that describes the variables, the data, and any actions required to clean up the data  

* `run_analysis.R` performs the data preparation and then follows the necessary steps to meet the 5 requirements described in the project’s definition:  

    1. Merges the training and the test sets to create one data set.
    2. Extracts only the measurements on the mean and standard deviation for each measurement.
    3. Uses descriptive activity names to name the activities in the data set
    4. Appropriately labels the data set with descriptive variable names.
    5. From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.  

* `tidyout.txt` is the exported final data containing the required elements.  