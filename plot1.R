data <- read.table("household_power_consumption.txt",
                   header = TRUE, sep = ";",
                   na.strings = "?")

sub <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))

sub$Datetime <- as.POSIXct(paste(sub$Date, sub$Time),
                           format = "%d/%m/%Y %H:%M:%S")

png("plot1.png", width = 480, height = 480)

hist(sub$Global_active_power, col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

dev.off()