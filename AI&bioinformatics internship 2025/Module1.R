dir.create('raw_data')
dir.create('clean_data')
dir.create('scripts')
dir.create('results')

raw_data = read.csv(file.choose())
View(raw_data)
str(raw_data)
raw_data$gender <- as.factor(raw_data$gender)
raw_data$diagnosis <- factor(raw_data$diagnosis , levels = c('Normal','Cancer'))
raw_data$smoker <- as.factor(raw_data$smoker)
raw_data$smoker_state <-ifelse(raw_data$smoker=='Yes', 1,0)
str(raw_data)

write.csv(raw_data, file = "clean_data/patient_info_clean.csv", row.names = FALSE)
clean



