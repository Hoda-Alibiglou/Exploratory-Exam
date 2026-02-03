png("plot2.png", width=480, height=480)  # open PNG device ##Plot2

    # Plot without the default x-axis
plot(
x$Datetime,
x$Global_active_power,
      type="l",
         xlab="",
        ylab="Global Active Power (kilowatts)",
             xaxt="n"    # suppress default x-axis
         )
 
     # Add x-axis with weekday labels
    # Get positions for axis ticks (start of each day)
ticks <- seq(from = min(x$Datetime), to = max(x$Datetime), by = "days")
     
         # Add axis: labels are abbreviated weekdays
axis(1, at = ticks, labels = weekdays(ticks, abbreviate = TRUE))
    
dev.off()  # close PNG device